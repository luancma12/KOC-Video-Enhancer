import 'dart:io';
import 'dart:math' as math;

import 'package:open_video_enhancer/src/engine/color_restoration.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_plan.dart';
import 'package:open_video_enhancer/src/engine/hardware_encoder.dart';
import 'package:open_video_enhancer/src/engine/learned_upscale.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/motion_degrain.dart';
import 'package:open_video_enhancer/src/engine/sound_cleanup.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:path/path.dart' as p;

/// The filters that steady a shaky picture.
enum Stabilizer {
  /// Two passes with libvidstab: the first measures the camera motion of the
  /// whole clip, the second smooths the camera path it found.
  vidStab,

  /// A single pass with `deshake`, which only sees the frames before the
  /// current one and is easily misled by grain and noise.
  deshake;

  /// The best stabilizer that an ffmpeg with [filters] offers.
  static Stabilizer available(Set<String> filters) =>
      filters.containsAll(const {'vidstabdetect', 'vidstabtransform'})
      ? vidStab
      : deshake;
}

/// The size and frame rate of the enhanced movie.
class OutputGeometry {
  const OutputGeometry({
    required this.crop,
    required this.width,
    required this.height,
    required this.frameRateNumerator,
    required this.frameRateDenominator,
    required this.deinterlace,
    required this.decimateCycle,
  });

  /// The part of the source frame that is kept, null when all of it is.
  final CropRect? crop;
  final int width;
  final int height;
  final int frameRateNumerator;
  final int frameRateDenominator;
  final bool deinterlace;
  final int? decimateCycle;

  double get frameRate => frameRateNumerator / frameRateDenominator;
}

/// Translates [EnhanceSettings] into ffmpeg arguments.
///
/// The video pipeline runs in this order: restore the original frame cadence,
/// remove compression blocks, crop, stabilize, deflicker, remove dust,
/// balance white, denoise, correct color, scale, sharpen, apply the look of
/// a filter and finally add grain. Stabilizing comes before every filter that compares neighboring
/// frames, so that those filters see the same spot at the same place.
///
/// Motion compensated noise removal runs in VapourSynth. A first ffmpeg run
/// then writes everything up to the noise removal to a lossless file, which
/// `vspipe` reads and pipes into a second ffmpeg run that does the rest.
/// White balance moves behind the noise removal in that case.
///
/// Learned upscaling replaces the ordinary enlargement. The cleaned picture,
/// with everything up to the color and the clarity, leaves ffmpeg as raw
/// frames, which are cut into chunks of pictures. Real-ESRGAN enlarges every
/// chunk four times, a short ffmpeg run reduces the result to the output
/// size and mixes it with the ordinary enlargement, and a last ffmpeg run
/// sharpens, applies the look, adds grain and encodes the frames. The network
/// sees no sharpening, no look and no added grain, which it would otherwise
/// draw as detail.
class FfmpegCommandBuilder {
  FfmpegCommandBuilder({
    required this.analysis,
    required this.settings,
    this.range = const TimeRange(),
    this.stabilizer = Stabilizer.deshake,
    this.vspipe,
    this.upscaler,
    this.hardwareEncoders = const {},
    String? temporaryDirectory,
  }) : temporaryDirectory = temporaryDirectory ?? Directory.systemTemp.path;

  final VideoAnalysis analysis;
  final EnhanceSettings settings;
  final TimeRange range;
  final Stabilizer stabilizer;

  /// The wrapper that runs `vspipe` when motion compensated noise removal is
  /// available, null when it is not. Without it [DenoiseQuality.motion]
  /// falls back to [DenoiseQuality.best].
  final String? vspipe;

  /// Real-ESRGAN when learned upscaling is available, null when it is not.
  /// Without it the ordinary enlargement is used.
  final RealEsrgan? upscaler;

  /// The family of encoders that encodes [VideoCodec.h264Hardware] and
  /// [VideoCodec.hevcHardware] on this computer. A hardware codec without
  /// one is encoded in software instead.
  final Map<VideoCodec, HardwareEncoder> hardwareEncoders;

  /// The codec the movie is encoded with: [EnhanceSettings.codec], or its
  /// software encoder when no hardware encoder for it was found.
  VideoCodec get encodedCodec => switch (settings.codec) {
    .h264Hardware when !hardwareEncoders.containsKey(VideoCodec.h264Hardware) =>
      VideoCodec.h264,
    .hevcHardware when !hardwareEncoders.containsKey(VideoCodec.hevcHardware) =>
      VideoCodec.hevc,
    final codec => codec,
  };

  /// Where steps of a plan leave files for the steps after them.
  final String temporaryDirectory;

  static const analyzingLabel = 'Analyzing camera motion';
  static const measuringColorsLabel = 'Measuring the colors';
  static const preparingLabel = 'Preparing the frames';
  static const enhancingLabel = 'Enhancing';
  static const previewLabel = 'Rendering the preview';
  static const upscalingLabel = 'Upscaling';

  /// The longest stretch of movie before and after a previewed spot that the
  /// two pass stabilizer looks at, which keeps a still preview quick.
  static const stabilizerContext = Duration(milliseconds: 1250);

  static var _serial = 0;

  /// The bytes per pixel that the lossless frames in front of the motion
  /// compensated noise removal take at most, measured on grainy film and
  /// noisy tape. Raw frames take 1.5.
  static const intermediateBytesPerPixel = 0.6;

  /// Space that is kept free on top of the lossless frames.
  static const spaceReserve = 256 * 1024 * 1024;

  static const _workingFormat = 'yuv420p';
  static const _copyableAudioCodecs = {'aac', 'alac', 'mp3', 'ac3'};

  VideoInfo get _info => analysis.info;

  late final OutputGeometry geometry = _computeGeometry();

  /// The sound filters for these settings and the measured sound.
  late final SoundCleanup soundCleanup = SoundCleanup(
    settings: settings,
    info: _info,
    sound: analysis.sound,
    speed: speedFactor,
  );

  /// The length of the part of the movie that is enhanced.
  Duration get sourceDuration => range.lengthWithin(_info.duration);

  /// The length of the exported movie, which differs from [sourceDuration]
  /// when the film plays at the frame rate it was shot at.
  Duration get outputDuration => sourceDuration * speedFactor;

  /// The frame rate the film was shot at when it plays at another frame
  /// rate than the one it is stored with, null when it does not.
  int? get recordedFrameRate => switch (settings.recordedAt.framesPerSecond) {
    final rate?
        when rate * geometry.frameRateDenominator !=
            geometry.frameRateNumerator =>
      rate,
    _ => null,
  };

  /// How many times longer the exported movie plays than the part of the
  /// source it is made from.
  double get speedFactor => switch (recordedFrameRate) {
    final rate? => geometry.frameRate / rate,
    null => 1,
  };

  /// Gives the finished frames the timing of the frame rate the film was
  /// shot at. Every frame is kept, only shown for longer or shorter.
  String get _retime => switch (recordedFrameRate) {
    final rate? => ',settb=1/$rate,setpts=N,fps=$rate',
    null => '',
  };

  /// Whether the plans of this builder measure the camera motion in a pass
  /// of their own.
  bool get analyzesMotion =>
      settings.stabilize > 0 && stabilizer == Stabilizer.vidStab;

  /// Whether the plans of this builder measure the colors of every shot in
  /// a pass of their own.
  bool get restoresColors => settings.restoreColors > 0;

  /// Whether the noise is removed with motion compensation in VapourSynth.
  bool get degrainsWithMotion =>
      vspipe != null &&
      settings.denoise > 0 &&
      settings.denoiseQuality == DenoiseQuality.motion;

  /// The noise removal that is used for the chosen one, which differs when
  /// motion compensation is chosen but not available.
  DenoiseQuality get denoiseMethod =>
      settings.denoiseQuality == .motion && vspipe == null
      ? .best
      : settings.denoiseQuality;

  MotionDegrain get _degrain => MotionDegrain(settings.denoise);

  /// Whether the output height enlarges the picture, which learned
  /// upscaling needs to do anything.
  bool get enlarges => geometry.height > _picture.height;

  /// Whether Real-ESRGAN draws part of the enlargement.
  bool get upscalesLearned =>
      upscaler != null && settings.learnedUpscale > 0 && enlarges;

  /// The number of frames of the exported movie.
  int get outputFrames =>
      (sourceDuration.inMicroseconds / 1e6 * geometry.frameRate).round();

  /// The frames per second that learned upscaling is assumed to reach.
  double get learnedUpscaleFramesPerSecond =>
      RealEsrgan.framesPerSecond(_picture.width, _picture.height);

  /// How long learned upscaling takes for the exported movie.
  Duration get learnedUpscaleEstimate =>
      Duration(seconds: (outputFrames / learnedUpscaleFramesPerSecond).round());

  /// The space that the chunks of learned upscaling take at most.
  int get upscaleBytes =>
      RealEsrgan.chunkSpace(_picture.width, _picture.height) + spaceReserve;

  /// The part of the source frame that is kept.
  CropRect get _picture => geometry.crop ?? _frame;

  /// The whole frame once it is turned.
  CropRect get _frame => settings.rotation.turnsSideways
      ? CropRect(width: _info.height, height: _info.width, x: 0, y: 0)
      : _info.fullFrame;

  /// The shape of the pixels of the turned frame: the stored one, or the one
  /// that gives the whole frame the shape that is asked for.
  double get _pixelAspect {
    if (settings.displayAspect.ratio case final ratio?) {
      return ratio * _frame.height / _frame.width;
    }
    final stored = _info.sampleAspectRatio;
    return settings.rotation.turnsSideways ? 1 / stored : stored;
  }

  /// [rect] of the stored frame where it is once the frame is turned and
  /// mirrored.
  CropRect _turned(CropRect rect) {
    final width = _info.width;
    final height = _info.height;
    final turned = switch (settings.rotation) {
      .none => rect,
      .clockwise => CropRect(
        x: height - rect.bottom,
        y: rect.x,
        width: rect.height,
        height: rect.width,
      ),
      .upsideDown => CropRect(
        x: width - rect.right,
        y: height - rect.bottom,
        width: rect.width,
        height: rect.height,
      ),
      .counterclockwise => CropRect(
        x: rect.y,
        y: width - rect.right,
        width: rect.height,
        height: rect.width,
      ),
    };
    return settings.mirror
        ? CropRect(
            x: _frame.width - turned.right,
            y: turned.y,
            width: turned.width,
            height: turned.height,
          )
        : turned;
  }

  /// Turns and mirrors the picture as asked.
  List<String> get _turnFilters => [
    ...switch (settings.rotation) {
      .none => const <String>[],
      .clockwise => const ['transpose=clock'],
      .upsideDown =>
        settings.mirror ? const ['vflip'] : const ['hflip', 'vflip'],
      .counterclockwise => const ['transpose=cclock'],
    },
    if (settings.mirror && settings.rotation != .upsideDown) 'hflip',
  ];

  /// How strongly the look of the filter is applied, from 0 to 1.
  double get _lookStrength => _unit(settings.lookStrength).clamp(0, 1);

  /// Whether the picture gets the look of a filter, which [Look.custom] only
  /// does once a `.cube` file is chosen.
  bool get appliesLook =>
      _lookStrength > 0 &&
      settings.look != Look.none &&
      (settings.look != Look.custom || settings.customLut.isNotEmpty);

  /// Where the plans of this builder write the 3D LUT of a built-in look.
  /// Every builder makes one plan, so every plan writes a file of its own.
  late final String _lookFile = p.join(
    temporaryDirectory,
    'look_${pid}_${++_serial}.cube',
  );

  /// The 3D LUT of a built-in look at its strength, null when no built-in
  /// look is applied. ffmpeg reads the `.cube` file of [Look.custom] itself,
  /// however large it is.
  CubeLut? lookLut() {
    if (!appliesLook || settings.look == Look.custom) {
      return null;
    }
    return CubeLut.ofGrade(settings.look.grade).withStrength(_lookStrength);
  }

  /// The space the lossless frames of [length] of movie take at most.
  int intermediateBytes(Duration length) {
    final picture = _picture;
    final frames = length.inMicroseconds / 1e6 * geometry.frameRate;
    return (frames * picture.width * picture.height * intermediateBytesPerPixel)
            .round() +
        spaceReserve;
  }

  /// The complete video filter graph, from the decoded frame to the encoder.
  /// [motionFile] is where the first pass of the two pass stabilizer wrote
  /// the camera motion, and [colorScript] is where the pass that measures
  /// the colors wrote the corrections.
  String videoFilterGraph([String? motionFile, String? colorScript]) =>
      '${_timingChain()},'
      '${_enhanceChain(_finishingFilters(_outputFormat), (motion: motionFile, colors: colorScript))}';

  /// Escapes [value] for use as an option value inside a filter graph, which
  /// is parsed twice: once as the graph and once as the options of a filter.
  static String filterValue(String value) => value
      .replaceAllMapped(RegExp(r"[\\':]"), (match) => '\\${match[0]}')
      .replaceAllMapped(RegExp(r"[\\'\[\],;]"), (match) => '\\${match[0]}');

  FfmpegPlan exportPlan(String outputPath) {
    final input = _inputArguments(
      start: range.start,
      length: range.isEmpty ? null : sourceDuration,
    );
    return _plan(
      input: input,
      analyzedLength: sourceDuration,
      sound: (input: input, length: sourceDuration),
      label: enhancingLabel,
      duration: outputDuration,
      arguments: (passes, values) =>
          _exportArguments(input, outputPath, passes, values),
      degrained: (
        prepare: (passes, intermediate) => _prepareArguments(
          input: input,
          graph: '[0:v:0]${_preparedChain(passes)}',
          intermediate: intermediate,
        ),
        finish: (intermediate, values) => [
          ..._globalArguments,
          ..._degrainedInputs(intermediate),
          '-vn',
          ...input,
          '-filter_complex',
          '${_degrainedGraph(_finishingFilters(_outputFormat))}$_retime[vout]',
          '-map',
          '[vout]',
          ..._videoEncoderArguments,
          ..._audioArguments(
            values,
            alwaysEncode: false,
            input: _originalInput,
          ),
          ..._keptStreams(_originalInput, outputPath),
          '-map_metadata',
          '$_originalInput',
          '-movflags',
          '+faststart',
          '-progress',
          'pipe:1',
          '-nostats',
          outputPath,
        ],
      ),
      upscaled: (
        clean: (passes) => _cleanArguments(
          input,
          '[0:v:0]${_timingChain()},${_enhanceChain(_cleanedFilters, passes)}',
        ),
        cleanDegrained: (intermediate) =>
            _cleanDegrainedArguments(intermediate),
        finish: (values) => [
          ..._globalArguments,
          ..._upscaledInput,
          '-vn',
          ...input,
          '-filter_complex',
          '[0:v]${[_renumber, _outputColors, ..._detailFilters(_outputFormat)].join(',')}$_retime[vout]',
          '-map',
          '[vout]',
          ..._videoEncoderArguments,
          ..._audioArguments(values, alwaysEncode: false, input: 1),
          ..._keptStreams(1, outputPath),
          '-map_metadata',
          '1',
          '-movflags',
          '+faststart',
          '-progress',
          'pipe:1',
          '-nostats',
          outputPath,
        ],
      ),
    );
  }

  List<String> _exportArguments(
    List<String> input,
    String outputPath,
    _Passes passes,
    PlanValues values,
  ) {
    return [
      ..._globalArguments,
      ...input,
      '-filter_complex',
      '[0:v:0]${videoFilterGraph(passes.motion, passes.colors)}$_retime[vout]',
      '-map',
      '[vout]',
      ..._videoEncoderArguments,
      ..._audioArguments(values, alwaysEncode: false),
      ..._keptStreams(0, outputPath),
      '-map_metadata',
      '0',
      '-movflags',
      '+faststart',
      '-progress',
      'pipe:1',
      '-nostats',
      outputPath,
    ];
  }

  /// Renders the frame at [position] twice, untouched and enhanced, at the
  /// same size so that the two pictures can be laid over each other.
  ///
  /// With learned upscaling the cleaned frame is written first and then
  /// enlarged by Real-ESRGAN and finished in two more steps.
  FfmpegPlan previewFramePlan({
    required Duration position,
    required String beforePath,
    required String afterPath,
  }) {
    final upscaler = this.upscaler;
    if (upscaler == null || !upscalesLearned) {
      return _previewFramePlan(
        position: position,
        beforePath: beforePath,
        afterPath: afterPath,
        finishing: _finishingFilters(_workingFormat),
      );
    }
    final serial = ++_serial;
    String temporary(String name) =>
        p.join(temporaryDirectory, '${name}_${pid}_$serial');
    final cleaned = '${temporary('cleaned')}.pgmyuv';
    final picture = '${temporary('cleaned')}.png';
    final upscaled = '${temporary('upscaled')}.png';
    final plan = _previewFramePlan(
      position: position,
      beforePath: beforePath,
      afterPath: cleaned,
      finishing: _cleanedFilters,
    );
    final upscale = upscaler.command(picture, upscaled);
    return FfmpegPlan(
      [
        ...plan.steps,
        FfmpegStep(
          label: upscalingLabel,
          duration: plan.total,
          weight: 0.1,
          arguments: [
            ..._globalArguments,
            '-i',
            cleaned,
            '-vf',
            _toRgb,
            '-compression_level',
            '1',
            picture,
          ],
        ),
        FfmpegStep(
          label: upscalingLabel,
          duration: plan.total,
          weight: 0.5,
          executable: upscale.executable,
          arguments: upscale.arguments,
        ),
        FfmpegStep(
          label: previewLabel,
          duration: plan.total,
          weight: 0.1,
          arguments: [
            ..._globalArguments,
            '-i',
            upscaled,
            '-i',
            cleaned,
            '-filter_complex',
            '${_mixGraph()},${_detailFilters(_workingFormat).join(',')}[after]',
            ..._pictureOutput('after', afterPath),
          ],
        ),
      ],
      temporaryFiles: [...plan.temporaryFiles, cleaned, picture, upscaled],
      preparedFiles: plan.preparedFiles,
      space: plan.space,
    );
  }

  FfmpegPlan _previewFramePlan({
    required Duration position,
    required String beforePath,
    required String afterPath,
    required List<String> finishing,
  }) {
    const filterLeadIn = Duration(milliseconds: 500);
    const leadOut = Duration(milliseconds: 300);
    final context = _previewContext;
    final leadIn = context > filterLeadIn ? context : filterLeadIn;
    final start = position > leadIn ? position - leadIn : Duration.zero;
    final shown = position - start + leadOut;
    final length = shown + context;
    final input = _inputArguments(start: start, length: length);
    final filtered = position - filterLeadIn - start;
    final window = context > Duration.zero
        ? (from: filtered > Duration.zero ? filtered : Duration.zero, to: shown)
        : null;
    if (degrainsWithMotion) {
      return _degrainedPreviewFramePlan(
        start: start,
        shown: shown,
        context: context,
        filtered: filtered,
        beforePath: beforePath,
        afterPath: afterPath,
        finishing: finishing,
      );
    }
    return _plan(
      input: input,
      analyzedLength: length,
      label: previewLabel,
      duration: length,
      arguments: (passes, values) => [
        ..._globalArguments,
        ...input,
        '-an',
        '-filter_complex',
        '[0:v:0]${_timingChain()},split[pv_b][pv_a];'
            '[pv_b]${[if (window != null) 'trim=end=${_seconds(window.to)}', _beforeChain()].join(',')}[before];'
            '[pv_a]${_enhanceChain(finishing, passes, window == null ? null : 'trim=start=${_seconds(window.from)}:end=${_seconds(window.to)}')}[after]',
        ..._pictureOutput('before', beforePath),
        ..._pictureOutput('after', afterPath),
      ],
    );
  }

  /// Writes the last frame of the filter graph output [label] to [path].
  List<String> _pictureOutput(String label, String path) => [
    '-map',
    '[$label]',
    '-update',
    '1',
    '-compression_level',
    '1',
    path,
  ];

  /// The frame preview with motion compensated noise removal. Frames are
  /// counted instead of timed, so that the untouched frame of the first run
  /// and the enhanced frame of the second run are the same frame. The
  /// lossless frames reach past the shown frame by as many frames as the
  /// noise removal looks ahead.
  FfmpegPlan _degrainedPreviewFramePlan({
    required Duration start,
    required Duration shown,
    required Duration context,
    required Duration filtered,
    required String beforePath,
    required String afterPath,
    required List<String> finishing,
  }) {
    final rate = geometry.frameRate;
    final shownFrame = (shown.inMicroseconds / 1e6 * rate - 1e-6).ceil();
    final firstFrame = filtered > Duration.zero
        ? (filtered.inMicroseconds / 1e6 * rate + 1e-6).floor()
        : 0;
    final lastFrame = shownFrame + _degrain.lookAhead;
    final ahead = Duration(microseconds: ((lastFrame + 1) / rate * 1e6).ceil());
    final length = shown + context > ahead ? shown + context : ahead;
    final input = _inputArguments(start: start, length: length);
    return _plan(
      input: input,
      analyzedLength: length,
      label: previewLabel,
      duration: length,
      degrained: (
        prepare: (passes, intermediate) => _prepareArguments(
          input: input,
          graph:
              '[0:v:0]${_timingChain()},split[pv_b][pv_a];'
              '[pv_b]trim=end_frame=$shownFrame,${_beforeChain()}[before];'
              '[pv_a]${_preparationFilters(passes, 'trim=start_frame=$firstFrame:end_frame=$lastFrame').join(',')}',
          intermediate: intermediate,
          extraOutputs: _pictureOutput('before', beforePath),
        ),
        finish: (intermediate, values) => [
          ..._globalArguments,
          ..._degrainedInputs(intermediate),
          '-filter_complex',
          '${_degrainedGraph(finishing, endFrame: shownFrame - firstFrame)}[after]',
          ..._pictureOutput('after', afterPath),
        ],
      ),
    );
  }

  /// Renders a short clip with the untouched picture in the left half and the
  /// enhanced picture in the right half, including the enhanced sound.
  ///
  /// A [disposable] clip is encoded as fast as possible at a high bit rate,
  /// which suits a clip that is played once and then deleted.
  ///
  /// With learned upscaling the frames that only lead the stabilizer in are
  /// dropped before they reach Real-ESRGAN, and the untouched picture and
  /// the sound are read once more for the last run.
  FfmpegPlan previewClipPlan({
    required Duration position,
    required Duration length,
    required String outputPath,
    bool disposable = true,
  }) {
    final context = _previewContext;
    final leadIn = position > context ? context : position;
    final input = _inputArguments(
      start: position - leadIn,
      length: length + leadIn,
    );
    final sound = _inputArguments(start: position, length: length);
    final skipped = math.max(
      0,
      (leadIn.inMicroseconds / 1e6 * geometry.frameRate - 1e-6).ceil(),
    );
    final skip = skipped > 0 ? 'trim=start_frame=$skipped' : null;
    return _plan(
      input: input,
      analyzedLength: length + leadIn,
      sound: (input: sound, length: length),
      label: previewLabel,
      duration: length * speedFactor,
      arguments: (passes, values) => _previewClipArguments(
        input: input,
        leadIn: leadIn,
        outputPath: outputPath,
        disposable: disposable,
        passes: passes,
        values: values,
      ),
      degrained: (
        prepare: (passes, intermediate) => _prepareArguments(
          input: input,
          graph: '[0:v:0]${_preparedChain(passes)}',
          intermediate: intermediate,
        ),
        finish: (intermediate, values) => _previewClipArguments(
          input: input,
          leadIn: leadIn,
          outputPath: outputPath,
          disposable: disposable,
          values: values,
          intermediate: intermediate,
        ),
      ),
      upscaled: (
        clean: (passes) => _cleanArguments(
          input,
          '[0:v:0]${_timingChain()},${_enhanceChain(_cleanedFilters, passes, skip)}',
        ),
        cleanDegrained: (intermediate) =>
            _cleanDegrainedArguments(intermediate, startFrame: skipped),
        finish: (values) => _upscaledClipArguments(
          input: input,
          sound: sound,
          skip: skip,
          outputPath: outputPath,
          disposable: disposable,
          values: values,
        ),
      ),
    );
  }

  /// The arguments of the clip that reads the upscaled frames from its
  /// standard input, next to the untouched [input] and the [sound].
  List<String> _upscaledClipArguments({
    required List<String> input,
    required List<String> sound,
    required String? skip,
    required String outputPath,
    required bool disposable,
    required PlanValues values,
  }) {
    final cap = geometry.height > 1080 ? ',scale=-2:1080:flags=bicubic' : '';
    final before = [_timingChain(), ?skip, _renumber, _beforeChain()];
    final after = [_renumber, _outputColors, ..._detailFilters(_workingFormat)];
    return [
      ..._globalArguments,
      ..._upscaledInput,
      ...input,
      '-vn',
      ...sound,
      '-filter_complex',
      '[1:v:0]${before.join(',')}$cap[pv_l];'
          '[0:v]${after.join(',')}$cap[pv_r];'
          '[pv_l][pv_r]hstack=inputs=2:shortest=1$_retime[vout]',
      '-map',
      '[vout]',
      ..._clipEncoderArguments(disposable),
      ..._audioArguments(values, alwaysEncode: true, input: 2),
      '-movflags',
      '+faststart',
      '-progress',
      'pipe:1',
      '-nostats',
      outputPath,
    ];
  }

  List<String> _clipEncoderArguments(bool disposable) => [
    '-c:v',
    'libx264',
    '-preset',
    disposable ? 'ultrafast' : 'medium',
    '-crf',
    disposable ? '14' : '20',
    '-pix_fmt',
    _workingFormat,
  ];

  /// Writes the cleaned frames that [graph] makes from [input] as raw
  /// pictures to the standard output, for learned upscaling.
  List<String> _cleanArguments(List<String> input, String graph) => [
    ..._globalArguments,
    ...input,
    '-an',
    '-filter_complex',
    '$graph[cleaned]',
    '-map',
    '[cleaned]',
    ..._rawOutput(_workingFormat),
  ];

  /// Writes the cleaned frames that come out of `vspipe` as raw pictures to
  /// the standard output, without the first [startFrame] frames.
  List<String> _cleanDegrainedArguments(
    String intermediate, {
    int startFrame = 0,
  }) => [
    ..._globalArguments,
    ..._degrainedInputs(intermediate),
    '-filter_complex',
    '${_degrainedGraph(_cleanedFilters, startFrame: startFrame)}[cleaned]',
    '-map',
    '[cleaned]',
    ..._rawOutput(_workingFormat),
  ];

  /// Writes every frame once, without the frames that a constant frame rate
  /// would repeat, as raw pictures to the standard output.
  static List<String> _rawOutput(String pixelFormat) => [
    '-fps_mode',
    'passthrough',
    '-f',
    'rawvideo',
    '-pix_fmt',
    pixelFormat,
    '-',
  ];

  String get _frameRateText =>
      '${geometry.frameRateNumerator}/${geometry.frameRateDenominator}';

  /// The upscaled frames at the output size from the standard input.
  List<String> get _upscaledInput => [
    '-f',
    'rawvideo',
    '-pix_fmt',
    _workingFormat,
    '-video_size',
    '${geometry.width}x${geometry.height}',
    '-framerate',
    _frameRateText,
    '-i',
    'pipe:0',
  ];

  /// The raw cleaned frames of a chunk at the size of the picture.
  List<String> _rawInput(String path) => [
    '-f',
    'rawvideo',
    '-pix_fmt',
    _workingFormat,
    '-video_size',
    '${_picture.width}x${_picture.height}',
    '-framerate',
    _frameRateText,
    '-i',
    path,
  ];

  /// The pictures in [directory], numbered from 0, as an input.
  List<String> _pictureInput(String directory) => [
    '-framerate',
    _frameRateText,
    '-start_number',
    '0',
    '-i',
    p.join(directory, _pictureNames),
  ];

  static const _pictureNames = '%08d.png';

  /// Reduces the RGB picture that Real-ESRGAN drew, the first input, to the
  /// output size and mixes it with the ordinary enlargement of the cleaned
  /// picture, the second input, by the amount of learned upscaling. The
  /// ordinary enlargement never passes through RGB, which would clip the
  /// strongest colors of a tape, and `mix` rounds where `blend` would cut
  /// off and darken the picture by half a level.
  String _mixGraph() {
    String enlarge(String input, String colors) =>
        '[$input]scale=${geometry.width}:${geometry.height}'
        ':flags=lanczos+accurate_rnd+full_chroma_int$colors'
        ':out_color_matrix=$_outputMatrix:out_range=tv,'
        'format=$_workingFormat';
    final network = enlarge('0:v', '');
    final amount = _unit(settings.learnedUpscale);
    final mixed = amount >= 1
        ? network
        : '$network[ul_n];'
              '${enlarge('1:v', ':in_color_matrix=$_inputMatrix:in_range=tv')}[ul_o];'
              '[ul_n][ul_o]mix=inputs=2'
              ':weights=${_number(amount)} ${_number(1 - amount)}';
    return '$mixed,$_outputColors';
  }

  /// Turns the raw frames of every chunk into pictures, upscales them with
  /// Real-ESRGAN and hands them on mixed and at the output size.
  ChunkedFrames _chunked(
    RealEsrgan upscaler,
    List<ExternalCommand> source,
    String directory,
  ) {
    final picture = _picture;
    return ChunkedFrames(
      source: source,
      frameBytes: picture.width * picture.height * 3 ~/ 2,
      chunkFrames: RealEsrgan.chunkFrames(picture.width, picture.height),
      frameRate: geometry.frameRate,
      directory: directory,
      directories: const ['cleaned', 'upscaled'],
      commands: (chunk) => [
        ChunkCommand(
          ExternalCommand.ffmpeg([
            ..._globalArguments,
            ..._rawInput(chunk.framesFile),
            '-vf',
            _toRgb,
            '-compression_level',
            '1',
            '-fps_mode',
            'passthrough',
            '-start_number',
            '0',
            '-nostats',
            p.join(chunk.path('cleaned'), _pictureNames),
          ]),
        ),
        ChunkCommand(
          upscaler.command(chunk.path('cleaned'), chunk.path('upscaled')),
          output: chunk.path('upscaled'),
          consumes: [chunk.path('cleaned')],
        ),
        ChunkCommand(
          ExternalCommand.ffmpeg([
            ..._globalArguments,
            ..._pictureInput(chunk.path('upscaled')),
            ..._rawInput(chunk.framesFile),
            '-filter_complex',
            '${_mixGraph()}[mixed]',
            '-map',
            '[mixed]',
            '-nostats',
            ..._rawOutput(_workingFormat),
          ]),
        ),
      ],
    );
  }

  /// The arguments of the clip, either in one run from [input] or, with an
  /// [intermediate], from the frames that `vspipe` delivers next to the
  /// untouched [input].
  List<String> _previewClipArguments({
    required List<String> input,
    required Duration leadIn,
    required String outputPath,
    required bool disposable,
    required PlanValues values,
    _Passes passes = _noPasses,
    String? intermediate,
  }) {
    final cap = geometry.height > 1080 ? ',scale=-2:1080:flags=bicubic' : '';
    final original = intermediate == null ? 0 : _originalInput;
    return [
      ..._globalArguments,
      if (intermediate != null) ..._degrainedInputs(intermediate),
      ...input,
      '-filter_complex',
      if (intermediate == null)
        '[0:v:0]${_timingChain()},split[pv_b][pv_a];'
            '[pv_b]${_beforeChain()}$cap[pv_l];'
            '[pv_a]${_enhanceChain(_finishingFilters(_workingFormat), passes)}$cap[pv_r];'
            '[pv_l][pv_r]hstack=inputs=2$_retime[vout]'
      else
        '[$original:v:0]${_timingChain()},$_renumber,${_beforeChain()}$cap[pv_l];'
            '${_degrainedGraph(_finishingFilters(_workingFormat))}$cap[pv_r];'
            '[pv_l][pv_r]hstack=inputs=2$_retime[vout]',
      '-map',
      '[vout]',
      ..._clipEncoderArguments(disposable),
      ..._audioArguments(values, alwaysEncode: true, input: original),
      if (leadIn > Duration.zero) ...['-ss', _seconds(leadIn * speedFactor)],
      '-movflags',
      '+faststart',
      '-progress',
      'pipe:1',
      '-nostats',
      outputPath,
    ];
  }

  List<String> get _globalArguments => const ['-hide_banner', '-y', '-nostdin'];

  /// How much movie around a previewed spot the stabilizer needs to find the
  /// camera path there.
  Duration get _previewContext {
    if (!analyzesMotion) {
      return Duration.zero;
    }
    final smoothing = Duration(microseconds: (_smoothingSeconds * 1e6).round());
    return smoothing < stabilizerContext ? smoothing : stabilizerContext;
  }

  /// Makes a plan whose last step has the [arguments] made from the motion
  /// file and the values of the steps before it.
  ///
  /// A pass that measures the camera motion comes first when the stabilizer
  /// needs one. It reads the same [input] and restores the same cadence and
  /// crop, so that it sees exactly the frames the last step sees. When the
  /// plan writes [sound], passes that sample the noise and measure the
  /// loudness of the cleaned sound of that part come next.
  ///
  /// With motion compensated noise removal the last step is replaced by the
  /// two steps of [degrained]: one that writes the lossless frames in front
  /// of the noise removal and one that reads them from `vspipe`.
  ///
  /// With learned upscaling the run that would finish the picture writes
  /// the cleaned frames of [upscaled] instead, which are upscaled in chunks
  /// and handed to the last step of [upscaled].
  FfmpegPlan _plan({
    required List<String> input,
    required Duration analyzedLength,
    required String label,
    required Duration duration,
    List<String> Function(_Passes passes, PlanValues values)? arguments,
    ({List<String> input, Duration length})? sound,
    _DegrainedArguments? degrained,
    _UpscaledArguments? upscaled,
  }) {
    final serial = ++_serial;
    String temporary(String name) =>
        p.join(temporaryDirectory, '${name}_${pid}_$serial');
    final motionFile = analyzesMotion ? '${temporary('motion')}.trf' : null;
    final (colorSamples, colorScript) = restoresColors
        ? ('${temporary('colors')}.yuv', '${temporary('colors')}.cmd')
        : (null, null);
    final passes = (motion: motionFile, colors: colorScript);
    final cleanup = soundCleanup;
    final vspipe = this.vspipe;
    final degrain = _degrain;
    final (intermediate, script) = degrained != null && degrainsWithMotion
        ? ('${temporary('frames')}.mkv', '${temporary('degrain')}.vpy')
        : (null, null);
    final upscaler = this.upscaler;
    final chunks = upscaled != null && upscaler != null && upscalesLearned
        ? temporary('upscale')
        : null;
    FfmpegStep upscaledStep(List<ExternalCommand> source) =>
        FfmpegStep.dependent(
          label: label,
          duration: duration,
          weight: 8,
          arguments: upscaled!.finish,
          chunks: _chunked(upscaler!, source, chunks!),
        );
    final spaceNeeded = [
      if (intermediate != null) intermediateBytes(analyzedLength),
      if (chunks != null) upscaleBytes,
    ].fold(0, (sum, bytes) => sum + bytes);
    return FfmpegPlan(
      [
        if (colorSamples != null && colorScript != null)
          _colorStep(input, analyzedLength, colorSamples, colorScript),
        if (motionFile != null)
          FfmpegStep(
            label: analyzingLabel,
            duration: analyzedLength,
            weight: 0.1,
            arguments: [
              ..._globalArguments,
              ...input,
              '-an',
              '-filter_complex',
              '[0:v:0]${[_timingChain(), if (geometry.crop case final crop?) 'crop=$crop', _motionDetectFilter(motionFile)].join(',')}',
              '-f',
              'null',
              '-progress',
              'pipe:1',
              '-nostats',
              '-',
            ],
          ),
        if (sound != null && cleanup.samplesProfile) cleanup.profileStep(),
        if (sound != null && cleanup.measuresLoudness)
          cleanup.loudnessStep(sound.input, sound.length),
        if (degrained != null &&
            vspipe != null &&
            intermediate != null &&
            script != null) ...[
          FfmpegStep(
            label: preparingLabel,
            duration: analyzedLength,
            weight: 0.4,
            arguments: degrained.prepare(passes, intermediate),
          ),
          if (upscaled != null && chunks != null)
            upscaledStep([
              degrain.command(
                vspipe: vspipe,
                script: script,
                source: intermediate,
                frameRateNumerator: geometry.frameRateNumerator,
                frameRateDenominator: geometry.frameRateDenominator,
              ),
              ExternalCommand.ffmpeg(upscaled.cleanDegrained(intermediate)),
            ])
          else
            FfmpegStep.dependent(
              label: label,
              duration: duration,
              arguments: (values) => degrained.finish(intermediate, values),
              producer: degrain.command(
                vspipe: vspipe,
                script: script,
                source: intermediate,
                frameRateNumerator: geometry.frameRateNumerator,
                frameRateDenominator: geometry.frameRateDenominator,
              ),
            ),
        ] else if (upscaled != null && chunks != null)
          upscaledStep([ExternalCommand.ffmpeg(upscaled.clean(passes))])
        else if (arguments != null)
          FfmpegStep.dependent(
            label: label,
            duration: duration,
            arguments: (values) => arguments(passes, values),
          ),
      ],
      temporaryFiles: [
        ?motionFile,
        ?colorSamples,
        ?colorScript,
        ?intermediate,
        ?chunks,
      ],
      preparedFiles: {
        ?script: MotionDegrain.script,
        if (lookLut() case final lut?) _lookFile: lut.toCube(),
      },
      space: spaceNeeded == 0
          ? null
          : SpaceNeed(directory: temporaryDirectory, bytes: spaceNeeded),
    );
  }

  /// Measures the colors of every shot of [input] in small sample frames
  /// and turns them into the corrections in [script].
  FfmpegStep _colorStep(
    List<String> input,
    Duration length,
    String samples,
    String script,
  ) => FfmpegStep(
    label: measuringColorsLabel,
    duration: length,
    weight: 0.05,
    arguments: [
      ..._globalArguments,
      ...input,
      '-an',
      '-filter_complex',
      '[0:v:0]${[_timingChain(), if (geometry.crop case final crop?) 'crop=$crop', ColorRestoration.measureFilters].join(',')}',
      '-f',
      'rawvideo',
      '-progress',
      'pipe:1',
      '-nostats',
      samples,
    ],
    capture: (log) async {
      await ColorRestoration.writeCommands(
        samples: samples,
        script: script,
        cuts: ColorRestoration.parseCuts(log),
        amount: _unit(settings.restoreColors),
      );
      return const {};
    },
  );

  /// The input index of the movie itself in the run that reads the frames
  /// from `vspipe`, after the pipe and the lossless frames.
  int get _originalInput => settings.keepTexture > 0 ? 2 : 1;

  /// Numbers the frames from 0 at the output frame rate, which lines up the
  /// frames that come out of `vspipe` with those read from files.
  String get _renumber =>
      'settb=${geometry.frameRateDenominator}/${geometry.frameRateNumerator},'
      'setpts=N';

  /// Writes the frames that [graph] makes from [input] losslessly to
  /// [intermediate], for the motion compensated noise removal.
  List<String> _prepareArguments({
    required List<String> input,
    required String graph,
    required String intermediate,
    List<String> extraOutputs = const [],
  }) => [
    ..._globalArguments,
    ...input,
    '-an',
    '-filter_complex',
    '$graph,format=$_workingFormat[prepared]',
    ...extraOutputs,
    '-map',
    '[prepared]',
    '-c:v',
    'ffv1',
    '-level',
    '3',
    '-slices',
    '16',
    '-slicecrc',
    '0',
    '-progress',
    'pipe:1',
    '-nostats',
    intermediate,
  ];

  /// The frames from `vspipe` as the first input, and the lossless frames
  /// in front of the noise removal as the second when texture is kept.
  List<String> _degrainedInputs(String intermediate) => [
    '-f',
    'yuv4mpegpipe',
    '-i',
    'pipe:0',
    if (settings.keepTexture > 0) ...['-i', intermediate],
  ];

  /// The filters behind the motion compensated noise removal, starting at
  /// the inputs of [_degrainedInputs] and ending with [finishing]. Only the
  /// frames from [startFrame] up to [endFrame] are kept.
  String _degrainedGraph(
    List<String> finishing, {
    int startFrame = 0,
    int? endFrame,
  }) {
    final start = [
      _renumber,
      if (startFrame > 0 || endFrame != null)
        'trim=${[if (startFrame > 0) 'start_frame=$startFrame', if (endFrame != null) 'end_frame=$endFrame'].join(':')}',
    ].join(',');
    final spatial = _degrain.spatialStrength;
    final chroma = _unit(settings.chromaDenoise);
    final cleaned = [
      start,
      if (spatial > 0) 'hqdn3d=${_number(spatial)}:${_number(spatial)}:0:0',
      if (chroma > 0) _chromaDenoiseFilter(chroma),
    ].join(',');
    final keep = _unit(settings.keepTexture);
    final denoised = keep > 0
        ? '[1:v]$start[tx_o];[0:v]$cleaned[tx_d];'
              '[tx_o][tx_d]blend=all_mode=normal:all_opacity=${_number(keep)}'
        : '[0:v]$cleaned';
    final rest = [
      if (settings.autoWhiteBalance > 0)
        _whiteBalanceGraph(_unit(settings.autoWhiteBalance)),
      ...finishing,
    ];
    return '$denoised,${rest.join(',')}';
  }

  List<String> _inputArguments({Duration? start, Duration? length}) => [
    if (start != null && start > Duration.zero) ...['-ss', _seconds(start)],
    if (length != null) ...['-t', _seconds(length)],
    '-i',
    _info.path,
  ];

  String get _outputFormat =>
      settings.codec == VideoCodec.proRes ? 'yuv422p10le' : _workingFormat;

  List<String> get _videoEncoderArguments {
    final crf = (30 - settings.quality * 0.18).round();
    final preset = switch (settings.speed) {
      .fast => 'veryfast',
      .balanced => 'medium',
      .slow => 'slow',
    };
    return [
      ...switch (encodedCodec) {
        .h264 => [
          '-c:v',
          'libx264',
          '-preset',
          preset,
          '-crf',
          '$crf',
          '-tune',
          'film',
          '-profile:v',
          'high',
        ],
        .hevc => [
          '-c:v',
          'libx265',
          '-preset',
          preset,
          '-crf',
          '${crf + 3}',
          '-tag:v',
          'hvc1',
          '-x265-params',
          'log-level=error',
        ],
        .h264Hardware ||
        .hevcHardware => hardwareEncoders[encodedCodec]!.arguments(
          encodedCodec,
          quality: settings.quality,
          crf: crf,
          speed: settings.speed,
        ),
        .proRes => ['-c:v', 'prores_ks', '-profile:v', '3', '-vendor', 'apl0'],
      },
      if (_outputMatrix == 'bt709') ...[
        '-colorspace',
        'bt709',
        '-color_primaries',
        'bt709',
        '-color_trc',
        'bt709',
      ],
    ];
  }

  List<String> _audioArguments(
    PlanValues values, {
    required bool alwaysEncode,
    int input = 0,
  }) {
    if (!_info.hasAudio) {
      return const ['-an'];
    }
    final filters = soundCleanup.chain(values);
    final canCopy =
        !alwaysEncode &&
        !soundCleanup.isActive &&
        _copyableAudioCodecs.contains(_info.audioCodec);
    return [
      '-map',
      '$input:a:0',
      if (filters != null) ...['-filter:a:0', filters],
      if (canCopy) ...[
        '-c:a:0',
        'copy',
      ] else ...[
        '-c:a:0',
        'aac',
        '-b:a:0',
        '192k',
        '-ar:a:0',
        '48000',
      ],
    ];
  }

  static const _textSubtitleCodecs = {
    'subrip',
    'ass',
    'ssa',
    'mov_text',
    'webvtt',
    'text',
  };

  /// The audio tracks after the first, the subtitles and the chapters of
  /// [input], kept in an export to [outputPath] as far as its container can
  /// hold them. The other audio tracks are copied, or encoded as AAC when
  /// the container can not hold their codec, and text subtitles are
  /// converted to the text format of the container. Subtitles that are
  /// pictures only fit into some containers and are left out of the others.
  List<String> _keptStreams(int input, String outputPath) {
    final container = p.extension(outputPath).toLowerCase();
    final copyableAudio = switch (container) {
      '.mkv' => null,
      '.mp4' ||
      '.m4v' => const {'aac', 'alac', 'mp3', 'ac3', 'eac3', 'opus', 'flac'},
      '.mov' => const {'aac', 'alac', 'mp3', 'ac3', 'eac3'},
      _ => const <String>{},
    };
    String? subtitleCodec(String codec) => switch (container) {
      '.mkv' => codec == 'mov_text' ? 'subrip' : 'copy',
      '.mp4' || '.m4v' when codec == 'dvd_subtitle' => 'copy',
      '.mp4' ||
      '.m4v' ||
      '.mov' when _textSubtitleCodecs.contains(codec) => 'mov_text',
      _ => null,
    };
    final keepsAudio = switch (container) {
      '.mkv' || '.mp4' || '.m4v' || '.mov' => _info.hasAudio,
      _ => false,
    };
    final arguments = <String>[];
    if (keepsAudio) {
      for (final (index, codec) in _info.extraAudioCodecs.indexed) {
        final track = index + 1;
        final copies =
            copyableAudio == null ||
            copyableAudio.contains(codec) ||
            (container == '.mov' && codec.startsWith('pcm_'));
        arguments.addAll([
          '-map',
          '$input:a:$track',
          if (copies) ...[
            '-c:a:$track',
            'copy',
          ] else ...[
            '-c:a:$track',
            'aac',
            '-b:a:$track',
            '192k',
          ],
        ]);
      }
    }
    var kept = 0;
    for (final (index, codec) in _info.subtitleCodecs.indexed) {
      if (subtitleCodec(codec) case final encoder?) {
        arguments.addAll(['-map', '$input:s:$index', '-c:s:$kept', encoder]);
        kept++;
      }
    }
    if (container == '.mkv') {
      arguments.addAll(['-map', '$input:t?', '-c:t', 'copy']);
    }
    arguments.addAll(['-map_chapters', '$input']);
    return arguments;
  }

  OutputGeometry _computeGeometry() {
    final detected = switch (analysis.crop) {
      final crop? when settings.autoCrop => _turned(crop),
      _ => null,
    };
    final base = detected ?? _frame;
    final left = _even(base.width * settings.trimLeft / 100);
    final top = _even(base.height * settings.trimTop / 100);
    final right = _even(base.width * settings.trimRight / 100);
    final bottom = _even(base.height * settings.trimBottom / 100);
    final picture = CropRect(
      x: base.x + left,
      y: base.y + top,
      width: math.max(16, _even((base.width - left - right).toDouble())),
      height: math.max(16, _even((base.height - top - bottom).toDouble())),
    );

    final deinterlace = switch (settings.deinterlace) {
      .auto => analysis.interlaced,
      .on => true,
      .off => false,
    };
    final cycle = settings.removeDuplicateFrames
        ? analysis.duplicateCycle
        : null;
    var numerator = _info.frameRateNumerator * (deinterlace ? 2 : 1);
    var denominator = _info.frameRateDenominator;
    if (cycle != null) {
      numerator *= cycle - 1;
      denominator *= cycle;
    }
    final divisor = numerator.gcd(denominator);

    final height = settings.outputHeight.pixels ?? picture.height;
    final width = _even(
      picture.width * _pixelAspect * height / picture.height,
      round: true,
    );
    return OutputGeometry(
      crop: picture == _frame ? null : picture,
      width: width,
      height: height,
      frameRateNumerator: numerator ~/ divisor,
      frameRateDenominator: denominator ~/ divisor,
      deinterlace: deinterlace,
      decimateCycle: cycle,
    );
  }

  String get _inputMatrix {
    final tagged = _info.colorSpace;
    if (tagged != null) {
      return switch (tagged) {
        'bt709' => 'bt709',
        'smpte170m' || 'bt470bg' => 'bt601',
        _ => tagged,
      };
    }
    return _info.height < 720 ? 'bt601' : 'bt709';
  }

  String get _outputMatrix => geometry.height >= 720 ? 'bt709' : _inputMatrix;

  /// Brings back the cadence the movie was recorded with. Shared by the
  /// untouched and the enhanced branch of a preview so that they stay in
  /// step.
  String _timingChain() => [
    if (geometry.deinterlace) 'bwdif=mode=send_field:parity=auto:deint=all',
    if (geometry.decimateCycle case final cycle?) 'decimate=cycle=$cycle',
    ..._turnFilters,
    'format=$_workingFormat',
  ].join(',');

  String _beforeChain() => [
    if (geometry.crop case final crop?) 'crop=$crop',
    'scale=${geometry.width}:${geometry.height}:flags=bicubic',
    'setsar=1',
    'format=$_workingFormat',
  ].join(',');

  /// The enhancing filters, ending with [finishing]. A [window] filter keeps
  /// only the frames inside it once the picture is stabilized, which spares
  /// the slow filters after the stabilizer the frames it only needed to find
  /// the camera path.
  String _enhanceChain(
    List<String> finishing, [
    _Passes passes = _noPasses,
    String? window,
  ]) => [
    ..._preparationFilters(passes, window),
    if (settings.autoWhiteBalance > 0)
      _whiteBalanceGraph(_unit(settings.autoWhiteBalance)),
    ?_denoiseGraph(),
    ...finishing,
  ].join(',');

  /// The filters in front of the white balance and the noise removal, which
  /// are written to the lossless frames when the noise is removed with
  /// motion compensation.
  List<String> _preparationFilters([
    _Passes passes = _noPasses,
    String? window,
  ]) {
    final picture = _picture;
    return [
      if (settings.deblock > 0) _deblockFilter(_unit(settings.deblock)),
      if (geometry.crop case final crop?) 'crop=$crop',
      if (passes.colors case final script? when restoresColors)
        ColorRestoration.filters(filterValue(script)),
      if (settings.stabilize > 0)
        _stabilizeFilter(_unit(settings.stabilize), picture, passes.motion),
      ?window,
      if (settings.deflicker) 'deflicker=size=5:mode=am',
      if (settings.dustRemoval > 0)
        _dustRemovalGraph(_unit(settings.dustRemoval)),
    ];
  }

  /// The cadence and the filters in front of the noise removal.
  String _preparedChain(_Passes passes) =>
      [_timingChain(), ..._preparationFilters(passes)].join(',');

  /// The filters behind the noise removal: color, scale, sharpen and grain.
  List<String> _finishingFilters(String pixelFormat) {
    final picture = _picture;
    final needsScale =
        picture.width != geometry.width ||
        picture.height != geometry.height ||
        _inputMatrix != _outputMatrix;
    return [
      ..._pictureFilters(),
      if (needsScale)
        'scale=${geometry.width}:${geometry.height}'
            ':flags=lanczos+accurate_rnd+full_chroma_int'
            '${_inputMatrix == _outputMatrix ? '' : ':in_color_matrix=$_inputMatrix:out_color_matrix=$_outputMatrix'}',
      ..._detailFilters(pixelFormat),
    ];
  }

  /// Color and clarity, which work on the picture before it is enlarged.
  List<String> _pictureFilters() => [
    ..._colorFilters(),
    if (settings.clarity > 0)
      _clarityFilter(_unit(settings.clarity), _picture.height),
  ];

  /// Sharpening, the look and grain, which work on the enlarged picture.
  List<String> _detailFilters(String pixelFormat) => [
    if (settings.sharpen > 0)
      'cas=strength=${_number(0.9 * _unit(settings.sharpen))}:planes=1',
    ..._lookFilters(),
    if (_grainAmount > 0) _grainGraph(_grainAmount),
    'setsar=1',
    'format=$pixelFormat',
  ];

  /// The grain that is added, by hand and by the look.
  double get _grainAmount => math.min(
    1,
    _unit(settings.grain) +
        (appliesLook ? settings.look.grain * _lookStrength : 0),
  );

  /// Applies the 3D LUT of the look and the weave of a film gate in RGB,
  /// followed by the vignette.
  List<String> _lookFilters() {
    if (!appliesLook) {
      return const [];
    }
    final look = settings.look;
    const flags = 'flags=accurate_rnd+full_chroma_int';
    return [
      'scale=in_color_matrix=$_outputMatrix:in_range=tv:$flags,'
          'format=gbrp16le',
      if (look == Look.custom)
        _customLutGraph()
      else
        'lut3d=file=${filterValue(_lookFile)}:interp=tetrahedral',
      if (look.weave) _weaveFilter(_lookStrength),
      'scale=out_color_matrix=$_outputMatrix:out_range=tv:$flags,'
          'format=$_workingFormat',
      if (look.vignette > 0)
        'vignette=angle=${_number(look.vignette * _lookStrength)}',
    ];
  }

  /// Applies the `.cube` file of the user, mixed with the picture by the
  /// strength.
  String _customLutGraph() {
    final lut =
        'lut3d=file=${filterValue(settings.customLut)}:interp=tetrahedral';
    if (_lookStrength >= 1) {
      return lut;
    }
    return 'split[lk_o][lk_s];[lk_s]$lut[lk_l];'
        '[lk_l][lk_o]blend=all_mode=normal'
        ':all_opacity=${_number(_lookStrength)}';
  }

  /// Moves the picture by a few pixels from frame to frame, like film that
  /// sits loosely in the gate of a projector. A slow drift and two quicker
  /// wobbles at unrelated rates never repeat visibly, and the picture is
  /// enlarged just enough to hide the edges. It runs in RGB, where the crop
  /// can move by single pixels.
  String _weaveFilter(double amount) {
    final margin = math.max(1, (geometry.height * 0.003 * amount).round());
    return 'crop=w=iw-${2 * margin}:h=ih-${2 * margin}'
        ':x=$margin*(1+0.5*sin(n*0.31)+0.3*sin(n*1.7+1)+0.2*sin(n*2.9))'
        ':y=$margin*(1+0.5*sin(n*0.23+2)+0.3*sin(n*1.3)+0.2*sin(n*3.1+1)),'
        'scale=${geometry.width}:${geometry.height}:flags=bicubic';
  }

  /// The filters that finish the cleaned picture in front of learned
  /// upscaling.
  List<String> get _cleanedFilters => [
    ..._pictureFilters(),
    'format=$_workingFormat',
  ];

  /// Turns the cleaned picture into the RGB that Real-ESRGAN reads.
  String get _toRgb =>
      'scale=in_color_matrix=$_inputMatrix:in_range=tv,format=rgb24';

  /// Tags frames that arrive without color information with the colors of
  /// the output, so that the encoder does not convert them.
  String get _outputColors => _outputMatrix == 'bt709'
      ? 'setparams=range=tv:color_primaries=bt709:color_trc=bt709'
            ':colorspace=bt709'
      : 'setparams=range=tv';

  String _deblockFilter(double amount) {
    final edge = _number(0.04 + 0.2 * amount);
    final detail = _number(0.02 + 0.1 * amount);
    return 'deblock=filter=${amount > 0.5 ? 'strong' : 'weak'}:block=8'
        ':alpha=$edge:beta=$detail:gamma=$detail:delta=$detail';
  }

  /// How many seconds of camera path on each side of a frame the two pass
  /// stabilizer averages.
  double get _smoothingSeconds => 5 * _unit(settings.stabilize);

  /// How far the picture is enlarged to hide the moving edges. A fixed zoom
  /// keeps a preview identical to the export, unlike a zoom that is fitted to
  /// whatever stretch of movie is being processed.
  double get _zoomPercent => 1 + 10 * _unit(settings.stabilize);

  String _motionDetectFilter(String motionFile) =>
      'vidstabdetect=shakiness=5:accuracy=5:stepsize=12:mincontrast=0.2'
      ':result=${filterValue(motionFile)}';

  String _stabilizeFilter(
    double amount,
    CropRect picture,
    String? motionFile,
  ) => switch (stabilizer) {
    .vidStab => _vidStabTransformFilter(
      motionFile ?? 'transforms.trf',
      picture,
    ),
    .deshake => _deshakeFilter(amount, picture),
  };

  /// Smooths the camera path over a time window that grows with the amount,
  /// so that the same amount steadies 20 and 25 frames per second material
  /// alike.
  ///
  /// With "Zoom in" the picture never moves further than the zoom hides, so
  /// that a pan the smoothing lags behind cannot expose the edges.
  String _vidStabTransformFilter(String motionFile, CropRect picture) {
    final smoothing = math.max(
      1,
      (_smoothingSeconds * geometry.frameRate).round(),
    );
    final edges = switch (settings.stabilizeEdges) {
      .zoom =>
        'optzoom=0:zoom=${_number(_zoomPercent)}'
            ':maxshift=${_hiddenShift(picture)}:crop=keep',
      .fill => 'optzoom=0:crop=keep',
      .black => 'optzoom=0:crop=black',
    };
    return 'vidstabtransform=input=${filterValue(motionFile)}'
        ':smoothing=$smoothing:$edges:interpol=bicubic';
  }

  int _hiddenShift(CropRect picture) {
    final hidden = (1 - 1 / (1 + _zoomPercent / 100)) / 2;
    final shortSide = math.min(picture.width, picture.height);
    return math.max(1, (shortSide * hidden * 0.85).floor());
  }

  /// `deshake` follows at most [reach] pixels of motion from one frame to
  /// the next. A small reach measured best on old footage, because a large
  /// one mostly adds false matches in grain and noise.
  String _deshakeFilter(double amount, CropRect picture) {
    final reach = amount > 0.75 ? 32 : 16;
    final edge = settings.stabilizeEdges == .black ? 'blank' : 'mirror';
    final deshake = 'deshake=rx=$reach:ry=$reach:edge=$edge';
    if (settings.stabilizeEdges != .zoom) {
      return deshake;
    }
    final margin = _zoomPercent / 200;
    final left = _even(picture.width * margin, round: true);
    final top = _even(picture.height * margin, round: true);
    return '$deshake,'
        'crop=${picture.width - 2 * left}:${picture.height - 2 * top}:$left:$top,'
        'scale=${picture.width}:${picture.height}:flags=lanczos';
  }

  /// Replaces pixels that differ strongly from both the previous and the next
  /// frame, which is what dust and scratches on single film frames look like.
  ///
  /// `tmedian` stamps the median of three frames with the time of the first
  /// one. Repeating the first and the last frame moves every median back onto
  /// its middle frame and keeps the number of frames unchanged.
  String _dustRemovalGraph(double amount) {
    final threshold = (48 - 36 * amount).round();
    return 'split[du_c][du_s];'
        '[du_s]tpad=start=1:start_mode=clone:stop=1:stop_mode=clone,'
        'tmedian=radius=1[du_m];'
        '[du_c][du_m]maskedthreshold=threshold=$threshold';
  }

  String? _denoiseGraph() {
    final amount = _unit(settings.denoise);
    final chroma = _unit(settings.chromaDenoise);
    final filters = <String>[
      if (amount > 0)
        ...switch (denoiseMethod) {
          .fast => [
            'hqdn3d=${_number(8 * amount)}:${_number(6 * amount)}'
                ':${_number(12 * amount)}:${_number(9 * amount)}',
          ],
          .balanced => [
            _temporalDenoiseFilter(amount),
            'hqdn3d=${_number(4 * amount)}:${_number(3 * amount)}'
                ':${_number(2 * amount)}:${_number(2 * amount)}',
          ],
          .best || .motion => [
            _temporalDenoiseFilter(amount),
            'nlmeans=s=${_number(1.5 + 3 * amount)}:p=5:r=7',
          ],
        },
      if (chroma > 0) _chromaDenoiseFilter(chroma),
    ];
    if (filters.isEmpty) {
      return null;
    }
    final keep = _unit(settings.keepTexture);
    if (keep == 0 || amount == 0) {
      return filters.join(',');
    }
    return 'split[tx_o][tx_s];[tx_s]${filters.join(',')}[tx_d];'
        '[tx_o][tx_d]blend=all_mode=normal:all_opacity=${_number(keep)}';
  }

  /// Averages each pixel with the same pixel in neighboring frames for as
  /// long as it stays within a threshold. The thresholds stay low enough to
  /// leave moving subjects alone, which is where stronger temporal smoothing
  /// starts to leave ghosts.
  String _temporalDenoiseFilter(double amount) {
    final low = _number(0.1 * amount);
    final high = _number(0.2 * amount);
    return 'atadenoise=0a=$low:0b=$high:1a=$low:1b=$high:2a=$low:2b=$high:s=9';
  }

  String _chromaDenoiseFilter(double amount) {
    final width = 3 + 2 * (6 * amount).round();
    final height = 3 + 2 * (3 * amount).round();
    return 'chromanr=thres=${_number(10 + 50 * amount)}'
        ':sizew=$width:sizeh=$height:stepw=${width > 9 ? 2 : 1}:steph=1';
  }

  /// Raises local contrast with a wide and shallow unsharp mask. This makes a
  /// soft picture read as clearer without drawing halos around fine edges.
  String _clarityFilter(double amount, int pictureHeight) {
    final size = ((pictureHeight / 60).round() * 2 + 1).clamp(5, 13);
    return 'unsharp=lx=$size:ly=$size:la=${_number(0.8 * amount)}:ca=0';
  }

  /// Pulls the average color of each frame toward neutral gray. It runs
  /// before the denoiser because correcting a strong color cast amplifies the
  /// noise of the weakest color channel.
  String _whiteBalanceGraph(double amount) =>
      'split[wb_o][wb_s];[wb_s]grayworld,format=$_workingFormat[wb_g];'
      '[wb_g][wb_o]blend=all_mode=normal:all_opacity=${_number(amount)}';

  List<String> _colorFilters() {
    final levels = _unit(settings.autoLevels);
    final warmth = _unit(settings.warmth);
    final hasManualAdjustment =
        settings.brightness != 0 ||
        settings.contrast != 0 ||
        settings.saturation != 0 ||
        settings.midtones != 0;
    final smoothing = math.max(1, (geometry.frameRate * 2).round());
    final temperature = warmth > 0
        ? 6500 - 2500 * warmth
        : 6500 - 5500 * warmth;
    final filters = <String>[
      if (levels > 0)
        'normalize=blackpt=black:whitept=white:smoothing=$smoothing'
            ':independence=0:strength=${_number(levels)}',
      if (warmth != 0)
        'colortemperature=temperature=${temperature.round()}:pl=1',
      if (levels > 0 || warmth != 0) 'format=$_workingFormat',
      if (hasManualAdjustment)
        'eq=brightness=${_number(0.25 * _unit(settings.brightness))}'
            ':contrast=${_number(1 + 0.5 * _unit(settings.contrast))}'
            ':saturation=${_number(1 + _unit(settings.saturation))}'
            ':gamma=${_number(math.pow(2, _unit(settings.midtones)).toDouble())}',
    ];
    return filters;
  }

  /// Lays soft, clumpy luminance noise over the picture. Compared to plain
  /// per-pixel noise this reads as film grain and it scales with the output
  /// size, so that grain looks the same at every resolution.
  String _grainGraph(double amount) {
    final sigma = math.max(0.5, 0.8 * geometry.height / 1080);
    final rate =
        '${geometry.frameRateNumerator}/${geometry.frameRateDenominator}';
    return 'format=$_workingFormat[gr_m];'
        'color=c=black:s=${geometry.width}x${geometry.height}:r=$rate,'
        'format=$_workingFormat,lutyuv=y=128:u=128:v=128,'
        'noise=c0s=${(70 * amount).round()}:c0f=t+u,'
        'gblur=sigma=${_number(sigma)}:planes=1[gr_g];'
        '[gr_m][gr_g]blend=c0_mode=overlay:c1_mode=normal:c2_mode=normal'
        ':shortest=1';
  }

  static double _unit(int value) => value.clamp(-100, 100) / 100;

  static int _even(double value, {bool round = false}) =>
      round ? (value / 2).round() * 2 : (value / 2).floor() * 2;

  static String _number(double value) {
    final text = value.toStringAsFixed(3);
    return text.contains('.') ? text.replaceFirst(RegExp(r'\.?0+$'), '') : text;
  }

  static String _seconds(Duration duration) =>
      (duration.inMicroseconds / 1e6).toStringAsFixed(3);
}

/// Files that the measuring passes of a plan write for the steps after
/// them: the camera motion and the color corrections.
typedef _Passes = ({String? motion, String? colors});

const _Passes _noPasses = (motion: null, colors: null);

/// How a plan with learned upscaling makes the arguments of the run that
/// writes the cleaned frames, from the movie or, with motion compensated
/// noise removal, from `vspipe`, and of the last step that reads the
/// upscaled frames.
typedef _UpscaledArguments = ({
  List<String> Function(_Passes passes) clean,
  List<String> Function(String intermediate) cleanDegrained,
  List<String> Function(PlanValues values) finish,
});

/// How a plan with motion compensated noise removal makes the arguments of
/// its two last steps from the temporary file of lossless frames.
typedef _DegrainedArguments = ({
  List<String> Function(_Passes passes, String intermediate) prepare,
  List<String> Function(String intermediate, PlanValues values) finish,
});
