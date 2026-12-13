import 'package:open_video_enhancer/src/engine/color_restoration.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_plan.dart';
import 'package:open_video_enhancer/src/engine/hardware_encoder.dart';
import 'package:open_video_enhancer/src/engine/learned_upscale.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/motion_degrain.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

const _tape = VideoAnalysis(
  info: VideoInfo(
    path: 'tape.mov',
    duration: Duration(minutes: 10),
    width: 852,
    height: 480,
    frameRateNumerator: 30,
    frameRateDenominator: 1,
    colorSpace: 'bt709',
    audioCodec: 'aac',
  ),
  crop: CropRect(width: 474, height: 356, x: 0, y: 0),
  duplicateCycle: 6,
);

const _film = VideoAnalysis(
  info: VideoInfo(
    path: 'film.mp4',
    duration: Duration(minutes: 5),
    width: 1440,
    height: 1080,
    frameRateNumerator: 20,
    frameRateDenominator: 1,
  ),
);

const _film25 = VideoAnalysis(
  info: VideoInfo(
    path: 'scan.mp4',
    duration: Duration(minutes: 3),
    width: 1440,
    height: 1080,
    frameRateNumerator: 25,
    frameRateDenominator: 1,
    audioCodec: 'aac',
    audioSampleRate: 48000,
  ),
);

FfmpegCommandBuilder _builder(
  VideoAnalysis analysis,
  EnhanceSettings settings, {
  TimeRange range = const TimeRange(),
}) {
  return FfmpegCommandBuilder(
    analysis: analysis,
    settings: settings,
    range: range,
  );
}

String _valueAfter(List<String> arguments, String option) =>
    arguments[arguments.indexOf(option) + 1];

void main() {
  group('geometry', () {
    test('crops to the picture, trims it and restores the cadence', () {
      final geometry = _builder(
        _tape,
        const EnhanceSettings(
          trimBottom: 2.5,
          outputHeight: OutputHeight.h1080,
        ),
      ).geometry;
      expect(
        geometry.crop,
        const CropRect(width: 474, height: 348, x: 0, y: 0),
      );
      expect((geometry.width, geometry.height), (1472, 1080));
      expect(geometry.frameRate, 25);
      expect(geometry.decimateCycle, 6);
    });

    test('turns the frame, the detected borders and the trims', () {
      const phone = VideoAnalysis(
        info: VideoInfo(
          path: 'phone.mp4',
          duration: Duration(minutes: 1),
          width: 640,
          height: 480,
          frameRateNumerator: 25,
          frameRateDenominator: 1,
        ),
        crop: CropRect(width: 600, height: 480, x: 40, y: 0),
      );
      FfmpegCommandBuilder turned(Rotation rotation, {bool mirror = false}) =>
          _builder(
            phone,
            EnhanceSettings(rotation: rotation, mirror: mirror, trimTop: 10),
          );

      final clockwise = turned(Rotation.clockwise);
      // The border on the left of the stored frame is at the top once it is
      // turned clockwise, and the trim at the top cuts into the turned
      // picture.
      expect(
        clockwise.geometry.crop,
        const CropRect(width: 480, height: 540, x: 0, y: 100),
      );
      expect((clockwise.geometry.width, clockwise.geometry.height), (480, 540));
      expect(clockwise.videoFilterGraph(), startsWith('transpose=clock,'));
      expect(
        turned(Rotation.counterclockwise).geometry.crop,
        const CropRect(width: 480, height: 540, x: 0, y: 60),
      );
      expect(
        turned(Rotation.upsideDown).geometry.crop,
        const CropRect(width: 600, height: 432, x: 0, y: 48),
      );
      final mirrored = turned(Rotation.none, mirror: true);
      expect(mirrored.geometry.crop!.x, 0);
      expect(mirrored.videoFilterGraph(), startsWith('hflip,'));
      expect(
        turned(Rotation.upsideDown, mirror: true).videoFilterGraph(),
        startsWith('vflip,'),
      );
      expect(
        _builder(phone, const EnhanceSettings()).videoFilterGraph(),
        startsWith('format=yuv420p'),
      );
    });

    test('shows the whole frame in the shape that is asked for', () {
      const dv = VideoAnalysis(
        info: VideoInfo(
          path: 'dv.avi',
          duration: Duration(minutes: 1),
          width: 720,
          height: 576,
          frameRateNumerator: 25,
          frameRateDenominator: 1,
          sampleAspectRatio: 16 / 15,
        ),
      );
      int width(DisplayAspect aspect) => _builder(
        dv,
        EnhanceSettings(displayAspect: aspect, autoCrop: false),
      ).geometry.width;
      expect(width(DisplayAspect.original), 768);
      expect(width(DisplayAspect.ratio4x3), 768);
      expect(width(DisplayAspect.ratio16x9), 1024);
    });

    test('plays a film at the frame rate it was shot at', () {
      final builder = _builder(
        _film25,
        const EnhanceSettings(recordedAt: FilmSpeed.fps18),
        range: const TimeRange(end: Duration(seconds: 18)),
      );
      expect(builder.recordedFrameRate, 18);
      expect(builder.sourceDuration, const Duration(seconds: 18));
      expect(builder.outputDuration, const Duration(seconds: 25));
      final plan = builder.exportPlan('out.mp4');
      final arguments = plan.steps.single.arguments;
      expect(
        _valueAfter(arguments, '-filter_complex'),
        endsWith(',settb=1/18,setpts=N,fps=18[vout]'),
      );
      expect(_valueAfter(arguments, '-t'), '18.000');
      expect(plan.steps.single.duration, const Duration(seconds: 25));

      final clip = builder.previewClipPlan(
        position: const Duration(seconds: 10),
        length: const Duration(seconds: 2),
        outputPath: 'clip.mp4',
      );
      expect(
        _valueAfter(clip.steps.last.arguments, '-filter_complex'),
        endsWith('fps=18[vout]'),
      );

      // A film stored at the frame rate it was shot at stays as it is, and
      // one stored at a lower frame rate is sped up.
      const scan24 = VideoAnalysis(
        info: VideoInfo(
          path: 'scan24.mp4',
          duration: Duration(minutes: 1),
          width: 1440,
          height: 1080,
          frameRateNumerator: 24,
          frameRateDenominator: 1,
        ),
      );
      final stored = _builder(
        scan24,
        const EnhanceSettings(recordedAt: FilmSpeed.fps24),
      );
      expect(stored.recordedFrameRate, isNull);
      expect(stored.speedFactor, 1);
      final faster = _builder(
        _film,
        const EnhanceSettings(recordedAt: FilmSpeed.fps24),
      );
      expect(faster.outputDuration, const Duration(minutes: 4, seconds: 10));
      expect(
        _valueAfter(
          faster.exportPlan('out.mp4').steps.single.arguments,
          '-filter_complex',
        ),
        endsWith('fps=24[vout]'),
      );
      expect(
        _builder(
          _film25,
          const EnhanceSettings(),
        ).exportPlan('out.mp4').steps.single.arguments,
        isNot(contains(matches('settb=1/'))),
      );
    });

    test('keeps the frame as it is when nothing was detected', () {
      final geometry = _builder(_film, const EnhanceSettings()).geometry;
      expect(geometry.crop, isNull);
      expect((geometry.width, geometry.height), (1440, 1080));
      expect(geometry.frameRate, 20);
    });

    test('ignores detected borders when cropping is switched off', () {
      final geometry = _builder(
        _tape,
        const EnhanceSettings(autoCrop: false, removeDuplicateFrames: false),
      ).geometry;
      expect(geometry.crop, isNull);
      expect((geometry.width, geometry.height), (852, 480));
      expect(geometry.frameRate, 30);
    });

    test('turns anamorphic pixels into square pixels', () {
      const analysis = VideoAnalysis(
        info: VideoInfo(
          path: 'dv.avi',
          duration: Duration(minutes: 1),
          width: 720,
          height: 576,
          frameRateNumerator: 25,
          frameRateDenominator: 1,
          sampleAspectRatio: 16 / 15,
        ),
        interlaced: true,
      );
      final builder = _builder(analysis, const EnhanceSettings());
      expect((builder.geometry.width, builder.geometry.height), (768, 576));
      expect(builder.geometry.frameRate, 50);
      expect(
        builder.videoFilterGraph(),
        startsWith('bwdif=mode=send_field:parity=auto:deint=all,'),
      );
      expect(builder.videoFilterGraph(), contains('scale=768:576'));
    });

    test('deinterlacing can be forced and forbidden', () {
      final forced = _builder(
        _film,
        const EnhanceSettings(deinterlace: DeinterlaceMode.on),
      );
      const interlaced = VideoAnalysis(info: _filmInfo, interlaced: true);
      final forbidden = _builder(
        interlaced,
        const EnhanceSettings(deinterlace: DeinterlaceMode.off),
      );
      expect(forced.geometry.frameRate, 40);
      expect(forbidden.geometry.frameRate, 20);
      expect(forbidden.videoFilterGraph(), isNot(contains('bwdif')));
    });
  });

  group('video filter graph', () {
    test('does nothing to the picture with neutral settings', () {
      final builder = _builder(_film, const EnhanceSettings());
      expect(
        builder.videoFilterGraph(),
        'format=yuv420p,setsar=1,format=yuv420p',
      );
    });

    test('runs the stages in pipeline order', () {
      final graph = _builder(
        _tape,
        EnhanceSettings.preset(Medium.film, Strength.strong).copyWith(
          deblock: 30,
          stabilize: 50,
          stabilizeEdges: StabilizeEdges.fill,
          dustRemoval: 50,
          autoWhiteBalance: 30,
          autoLevels: 20,
          warmth: 10,
          contrast: 10,
        ),
      ).videoFilterGraph(null, 'colors.cmd');
      final positions = [
        for (final filter in [
          'decimate=',
          'deblock=',
          'crop=',
          'sendcmd=f=colors.cmd',
          'colorcorrect@restore',
          'eq@restore',
          'deshake=',
          'deflicker=',
          'tmedian=',
          'grayworld',
          'atadenoise=',
          'nlmeans=',
          'chromanr=',
          'normalize=',
          'colortemperature=',
          'eq=',
          'unsharp=',
          'scale=',
          'cas=',
          'noise=c0s',
        ])
          graph.indexOf(filter),
      ];
      expect(positions, everyElement(isNonNegative));
      expect(positions, [...positions]..sort());
    });

    test('mixes the original texture back into the denoised picture', () {
      final graph = _builder(
        _film,
        const EnhanceSettings(denoise: 50, keepTexture: 30),
      ).videoFilterGraph();
      expect(
        graph,
        contains('[tx_o][tx_d]blend=all_mode=normal:all_opacity=0.3'),
      );
    });

    test('picks the denoiser by quality', () {
      String graph(DenoiseQuality quality) => _builder(
        _film,
        EnhanceSettings(denoise: 50, denoiseQuality: quality),
      ).videoFilterGraph();
      expect(graph(DenoiseQuality.fast), contains('hqdn3d=4:3:6:4.5'));
      expect(graph(DenoiseQuality.fast), isNot(contains('atadenoise')));
      expect(graph(DenoiseQuality.balanced), contains('atadenoise'));
      expect(graph(DenoiseQuality.balanced), contains('hqdn3d'));
      expect(graph(DenoiseQuality.best), contains('nlmeans=s=3:p=5:r=7'));
    });

    test('converts untagged standard definition colors when upscaling', () {
      const analysis = VideoAnalysis(
        info: VideoInfo(
          path: 'tape.avi',
          duration: Duration(minutes: 1),
          width: 640,
          height: 480,
          frameRateNumerator: 25,
          frameRateDenominator: 1,
        ),
      );
      final builder = _builder(
        analysis,
        const EnhanceSettings(outputHeight: OutputHeight.h1080),
      );
      expect(
        builder.videoFilterGraph(),
        contains('in_color_matrix=bt601:out_color_matrix=bt709'),
      );
      expect(
        _valueAfter(
          builder.exportPlan('out.mp4').steps.single.arguments,
          '-colorspace',
        ),
        'bt709',
      );
    });

    test('sizes the grain layer like the output', () {
      final graph = _builder(
        _tape,
        const EnhanceSettings(grain: 20, outputHeight: OutputHeight.h720),
      ).videoFilterGraph();
      expect(graph, contains('color=c=black:s=958x720:r=25/1'));
      expect(graph, contains('noise=c0s=14:c0f=t+u'));
    });
  });

  group('export arguments', () {
    test('map video, sound and metadata into the output', () {
      final arguments = _builder(
        _tape,
        EnhanceSettings.preset(Medium.vhs, Strength.balanced),
      ).exportPlan('out.mp4').steps.last.arguments;
      expect(_valueAfter(arguments, '-i'), 'tape.mov');
      expect(_valueAfter(arguments, '-filter_complex'), startsWith('[0:v:0]'));
      expect(_valueAfter(arguments, '-filter_complex'), endsWith('[vout]'));
      expect(_valueAfter(arguments, '-c:v'), 'libx264');
      expect(_valueAfter(arguments, '-crf'), '21');
      expect(
        _valueAfter(arguments, '-filter:a:0'),
        'highpass=f=80:poles=2,afftdn=nr=16.0:nf=-37.6:nt=w,'
        'bandreject=f=15625:width_type=q:w=30',
      );
      expect(_valueAfter(arguments, '-c:a:0'), 'aac');
      expect(_valueAfter(arguments, '-map_metadata'), '0');
      expect(arguments.last, 'out.mp4');
      expect(arguments, isNot(contains('-ss')));
    });

    test('copy the sound when it is left untouched', () {
      final arguments = _builder(
        _tape,
        const EnhanceSettings(),
      ).exportPlan('out.mp4').steps.single.arguments;
      expect(_valueAfter(arguments, '-c:a:0'), 'copy');
      expect(arguments, isNot(contains('-filter:a:0')));
    });

    test('leave out sound when the movie is silent', () {
      final arguments = _builder(
        _film,
        const EnhanceSettings(hissReduction: 50, loudness: Loudness.match),
      ).exportPlan('out.mp4').steps.single.arguments;
      expect(arguments, contains('-an'));
      expect(arguments, isNot(contains('-filter:a:0')));
    });

    test('limit the input to the selected range', () {
      final builder = _builder(
        _tape,
        const EnhanceSettings(),
        range: const TimeRange(
          start: Duration(seconds: 90),
          end: Duration(seconds: 120),
        ),
      );
      final arguments = builder.exportPlan('out.mp4').steps.single.arguments;
      expect(_valueAfter(arguments, '-ss'), '90.000');
      expect(_valueAfter(arguments, '-t'), '30.000');
      expect(arguments.indexOf('-ss'), lessThan(arguments.indexOf('-i')));
      expect(builder.outputDuration, const Duration(seconds: 30));
    });

    test('select the encoder for each format', () {
      String encoder(VideoCodec codec) => _valueAfter(
        _builder(
          _film,
          EnhanceSettings(codec: codec),
        ).exportPlan('out').steps.single.arguments,
        '-c:v',
      );
      expect(encoder(VideoCodec.h264), 'libx264');
      expect(encoder(VideoCodec.hevc), 'libx265');
      expect(encoder(VideoCodec.proRes), 'prores_ks');
      expect(
        _builder(
          _film,
          const EnhanceSettings(codec: VideoCodec.proRes),
        ).videoFilterGraph(),
        endsWith('format=yuv422p10le'),
      );
    });

    test('encode in hardware with the encoder found on this computer', () {
      List<String> arguments(
        VideoCodec codec,
        Map<VideoCodec, HardwareEncoder> encoders,
      ) => FfmpegCommandBuilder(
        analysis: _film,
        settings: EnhanceSettings(codec: codec),
        hardwareEncoders: encoders,
      ).exportPlan('out.mp4').steps.single.arguments;

      final nvenc = arguments(VideoCodec.h264Hardware, {
        VideoCodec.h264Hardware: HardwareEncoder.nvenc,
      });
      expect(_valueAfter(nvenc, '-c:v'), 'h264_nvenc');
      expect(_valueAfter(nvenc, '-cq'), '21');
      expect(_valueAfter(nvenc, '-preset'), 'p5');
      final mac = arguments(VideoCodec.hevcHardware, {
        VideoCodec.hevcHardware: HardwareEncoder.videoToolbox,
      });
      expect(_valueAfter(mac, '-c:v'), 'hevc_videotoolbox');
      expect(_valueAfter(mac, '-q:v'), '60');
      expect(_valueAfter(mac, '-tag:v'), 'hvc1');
      final amd = arguments(VideoCodec.hevcHardware, {
        VideoCodec.hevcHardware: HardwareEncoder.amf,
      });
      expect(_valueAfter(amd, '-c:v'), 'hevc_amf');
      expect(_valueAfter(amd, '-qp_p'), '24');
      expect(amd, isNot(contains('-qp_b')));
      final intel = arguments(VideoCodec.h264Hardware, {
        VideoCodec.h264Hardware: HardwareEncoder.qsv,
      });
      expect(_valueAfter(intel, '-c:v'), 'h264_qsv');
      expect(_valueAfter(intel, '-global_quality'), '21');
    });

    test('encode in software when no hardware encoder works', () {
      FfmpegCommandBuilder builder(VideoCodec codec) => FfmpegCommandBuilder(
        analysis: _film,
        settings: EnhanceSettings(codec: codec),
        hardwareEncoders: const {
          VideoCodec.h264Hardware: HardwareEncoder.nvenc,
        },
      );
      expect(builder(VideoCodec.hevcHardware).encodedCodec, VideoCodec.hevc);
      expect(
        _valueAfter(
          builder(VideoCodec.hevcHardware)
              .exportPlan('out.mp4')
              .steps
              .single
              .arguments,
          '-c:v',
        ),
        'libx265',
      );
      expect(
        _builder(
          _film,
          const EnhanceSettings(codec: VideoCodec.h264Hardware),
        ).encodedCodec,
        VideoCodec.h264,
      );
    });

    group('keep the other streams', () {
      const tracks = VideoAnalysis(
        info: VideoInfo(
          path: 'movie.mkv',
          duration: Duration(minutes: 2),
          width: 720,
          height: 576,
          frameRateNumerator: 25,
          frameRateDenominator: 1,
          audioCodec: 'ac3',
          extraAudioCodecs: ['ac3', 'dts', 'pcm_s16le'],
          subtitleCodecs: ['subrip', 'hdmv_pgs_subtitle', 'dvd_subtitle'],
        ),
      );

      List<String> arguments(String output) => _builder(
        tracks,
        const EnhanceSettings(hissReduction: 50),
      ).exportPlan(output).steps.last.arguments;

      test('in an MP4, as far as it can hold them', () {
        final mp4 = arguments('out.mp4');
        expect(_valueAfter(mp4, '-filter:a:0'), isNotEmpty);
        expect(mp4, containsAllInOrder(['-map', '0:a:1', '-c:a:1', 'copy']));
        expect(
          mp4,
          containsAllInOrder(['-map', '0:a:2', '-c:a:2', 'aac', '-b:a:2']),
        );
        expect(mp4, containsAllInOrder(['-map', '0:a:3', '-c:a:3', 'aac']));
        expect(
          mp4,
          containsAllInOrder(['-map', '0:s:0', '-c:s:0', 'mov_text']),
        );
        expect(mp4, isNot(contains('0:s:1')));
        expect(mp4, containsAllInOrder(['-map', '0:s:2', '-c:s:1', 'copy']));
        expect(_valueAfter(mp4, '-map_chapters'), '0');
        expect(mp4, isNot(contains('0:t?')));
      });

      test('in a MOV, without pictures for subtitles', () {
        final mov = arguments('out.mov');
        expect(mov, containsAllInOrder(['-map', '0:a:3', '-c:a:3', 'copy']));
        expect(
          mov,
          containsAllInOrder(['-map', '0:s:0', '-c:s:0', 'mov_text']),
        );
        expect(mov, isNot(contains('0:s:1')));
        expect(mov, isNot(contains('0:s:2')));
      });

      test('in a Matroska file, all of them as they are', () {
        final mkv = arguments('out.mkv');
        for (final stream in ['0:a:1', '0:a:2', '0:a:3']) {
          expect(mkv, contains(stream));
        }
        expect(mkv, containsAllInOrder(['-map', '0:s:1', '-c:s:1', 'copy']));
        expect(mkv, containsAllInOrder(['-map', '0:t?', '-c:t', 'copy']));
      });

      test('but not in another container or in a preview clip', () {
        final avi = arguments('out.avi');
        expect(avi, isNot(contains('0:a:1')));
        expect(avi, isNot(contains('0:s:0')));
        final clip = _builder(tracks, const EnhanceSettings()).previewClipPlan(
          position: Duration.zero,
          length: const Duration(seconds: 2),
          outputPath: 'clip.mp4',
        );
        for (final step in clip.steps) {
          expect(step.arguments, isNot(contains('-map_chapters')));
        }
      });
    });

    test('map quality to the rate factor', () {
      String factor(int quality) => _valueAfter(
        _builder(
          _film,
          EnhanceSettings(quality: quality),
        ).exportPlan('o').steps.single.arguments,
        '-crf',
      );
      expect(factor(100), '12');
      expect(factor(50), '21');
      expect(factor(0), '30');
    });
  });

  group('preview arguments', () {
    test('render one frame untouched and enhanced at the same size', () {
      final arguments =
          _builder(_tape, EnhanceSettings.preset(Medium.vhs, Strength.gentle))
              .previewFramePlan(
                position: const Duration(seconds: 60),
                beforePath: 'before.png',
                afterPath: 'after.png',
              )
              .steps
              .single
              .arguments;
      final graph = _valueAfter(arguments, '-filter_complex');
      expect(_valueAfter(arguments, '-ss'), '59.500');
      expect(arguments.where((argument) => argument == '-t'), hasLength(1));
      expect(graph, contains('split[pv_b][pv_a]'));
      expect(graph, contains('scale=1016:720:flags=bicubic'));
      expect(graph, contains('scale=1016:720:flags=lanczos'));
      expect(arguments, containsAllInOrder(['[before]', 'before.png']));
      expect(arguments, containsAllInOrder(['[after]', 'after.png']));
      expect(arguments, contains('-an'));
    });

    test('render a side by side clip that is capped at 1080 lines', () {
      final arguments =
          _builder(
                _film,
                const EnhanceSettings(outputHeight: OutputHeight.h2160),
              )
              .previewClipPlan(
                position: const Duration(seconds: 10),
                length: const Duration(seconds: 5),
                outputPath: 'clip.mp4',
              )
              .steps
              .single
              .arguments;
      final graph = _valueAfter(arguments, '-filter_complex');
      expect('scale=-2:1080'.allMatches(graph), hasLength(2));
      expect(graph, endsWith('[pv_l][pv_r]hstack=inputs=2[vout]'));
      expect(_valueAfter(arguments, '-t'), '5.000');
      expect(_valueAfter(arguments, '-preset'), 'ultrafast');
    });

    test('encode a clip that is kept more compactly', () {
      final arguments =
          FfmpegCommandBuilder(
                analysis: const VideoAnalysis(info: _filmInfo),
                settings: const EnhanceSettings(),
              )
              .previewClipPlan(
                position: Duration.zero,
                length: const Duration(seconds: 5),
                outputPath: 'clip.mp4',
                disposable: false,
              )
              .steps
              .single
              .arguments;
      expect(_valueAfter(arguments, '-preset'), 'medium');
      expect(_valueAfter(arguments, '-crf'), '20');
    });
  });

  group('stabilization', () {
    String filter(EnhanceSettings settings) {
      final graph = _builder(_film, settings).videoFilterGraph();
      return graph.substring(
        graph.indexOf('deshake='),
        graph.indexOf(',setsar'),
      );
    }

    test('picks the two pass stabilizer when ffmpeg has it', () {
      expect(
        Stabilizer.available({'vidstabdetect', 'vidstabtransform', 'crop'}),
        Stabilizer.vidStab,
      );
      expect(Stabilizer.available({'deshake'}), Stabilizer.deshake);
    });

    test('handles the moving edges of the single pass stabilizer', () {
      expect(
        filter(const EnhanceSettings(stabilize: 40)),
        'deshake=rx=16:ry=16:edge=mirror,'
        'crop=1368:1024:36:28,scale=1440:1080:flags=lanczos',
      );
      expect(
        filter(
          const EnhanceSettings(
            stabilize: 40,
            stabilizeEdges: StabilizeEdges.fill,
          ),
        ),
        'deshake=rx=16:ry=16:edge=mirror',
      );
      expect(
        filter(
          const EnhanceSettings(
            stabilize: 100,
            stabilizeEdges: StabilizeEdges.black,
          ),
        ),
        'deshake=rx=32:ry=32:edge=blank',
      );
    });

    test('keeps the frame size for every edge handling', () {
      for (final stabilizer in Stabilizer.values) {
        for (final edges in StabilizeEdges.values) {
          final geometry = FfmpegCommandBuilder(
            analysis: _tape,
            settings: EnhanceSettings(stabilize: 60, stabilizeEdges: edges),
            stabilizer: stabilizer,
          ).geometry;
          expect(geometry.crop, _tape.crop);
          expect((geometry.width, geometry.height), (474, 356));
        }
      }
    });

    test('measures the camera motion in a pass of its own', () {
      final plan = FfmpegCommandBuilder(
        analysis: _tape,
        settings: const EnhanceSettings(stabilize: 40, trimBottom: 6),
        stabilizer: Stabilizer.vidStab,
        temporaryDirectory: '/work',
        range: const TimeRange(
          start: Duration(seconds: 90),
          end: Duration(seconds: 120),
        ),
      ).exportPlan('out.mp4');
      final [analysis, enhance] = plan.steps;
      final motionFile = plan.temporaryFiles.single;
      expect(motionFile, matches(RegExp(r'^/work/motion_\d+_\d+\.trf$')));

      expect(analysis.label, FfmpegCommandBuilder.analyzingLabel);
      expect(analysis.duration, const Duration(seconds: 30));
      expect(
        _valueAfter(analysis.arguments, '-filter_complex'),
        '[0:v:0]decimate=cycle=6,format=yuv420p,crop=474:336:0:0,'
        'vidstabdetect=shakiness=5:accuracy=5:stepsize=12:mincontrast=0.2'
        ':result=$motionFile',
      );
      expect(analysis.arguments, containsAllInOrder(['-f', 'null', '-']));

      expect(enhance.label, FfmpegCommandBuilder.enhancingLabel);
      expect(enhance.arguments.last, 'out.mp4');
      expect(
        _valueAfter(enhance.arguments, '-filter_complex'),
        contains(
          'crop=474:336:0:0,vidstabtransform=input=$motionFile'
          ':smoothing=50:optzoom=0:zoom=5:maxshift=6:crop=keep:interpol=bicubic,',
        ),
      );
      for (final step in plan.steps) {
        expect(_valueAfter(step.arguments, '-ss'), '90.000');
        expect(_valueAfter(step.arguments, '-t'), '30.000');
      }
    });

    test('measures the colors of every shot in a pass of its own', () {
      final plan = FfmpegCommandBuilder(
        analysis: _tape,
        settings: const EnhanceSettings(restoreColors: 60, stabilize: 40),
        stabilizer: Stabilizer.vidStab,
        temporaryDirectory: '/work',
        range: const TimeRange(
          start: Duration(seconds: 90),
          end: Duration(seconds: 120),
        ),
      ).exportPlan('out.mp4');
      final [colors, motion, enhance] = plan.steps;
      final [motionFile, samples, script] = plan.temporaryFiles;
      expect(samples, matches(RegExp(r'^/work/colors_\d+_\d+\.yuv$')));
      expect(script, matches(RegExp(r'^/work/colors_\d+_\d+\.cmd$')));

      expect(colors.label, FfmpegCommandBuilder.measuringColorsLabel);
      expect(colors.duration, const Duration(seconds: 30));
      expect(colors.capture, isNotNull);
      expect(
        _valueAfter(colors.arguments, '-filter_complex'),
        '[0:v:0]decimate=cycle=6,format=yuv420p,crop=474:356:0:0,'
        '${ColorRestoration.measureFilters}',
      );
      expect(colors.arguments, containsAllInOrder(['-f', 'rawvideo']));
      expect(colors.arguments.last, samples);
      expect(motion.label, FfmpegCommandBuilder.analyzingLabel);
      expect(
        _valueAfter(enhance.arguments, '-filter_complex'),
        contains(
          'crop=474:356:0:0,${ColorRestoration.filters(script)},'
          'vidstabtransform=input=$motionFile',
        ),
      );
      for (final step in plan.steps) {
        expect(_valueAfter(step.arguments, '-ss'), '90.000');
      }
    });

    test('maps the edge handling and the frame rate to libvidstab', () {
      String transform(VideoAnalysis analysis, EnhanceSettings settings) {
        final graph = FfmpegCommandBuilder(
          analysis: analysis,
          settings: settings,
          stabilizer: Stabilizer.vidStab,
        ).videoFilterGraph('motion.trf');
        final start = graph.indexOf('vidstabtransform=');
        return graph.substring(start, graph.indexOf(',', start));
      }

      expect(
        transform(_film, const EnhanceSettings(stabilize: 40)),
        'vidstabtransform=input=motion.trf:smoothing=40'
        ':optzoom=0:zoom=5:maxshift=21:crop=keep:interpol=bicubic',
      );
      expect(
        transform(
          _tape,
          const EnhanceSettings(
            stabilize: 40,
            stabilizeEdges: StabilizeEdges.fill,
          ),
        ),
        'vidstabtransform=input=motion.trf:smoothing=50'
        ':optzoom=0:crop=keep:interpol=bicubic',
      );
      expect(
        transform(
          _film,
          const EnhanceSettings(
            stabilize: 100,
            stabilizeEdges: StabilizeEdges.black,
          ),
        ),
        'vidstabtransform=input=motion.trf:smoothing=100'
        ':optzoom=0:crop=black:interpol=bicubic',
      );
    });

    test('runs in a single pass when stabilization is off', () {
      final plan = FfmpegCommandBuilder(
        analysis: _film,
        settings: const EnhanceSettings(),
        stabilizer: Stabilizer.vidStab,
      ).exportPlan('out.mp4');
      expect(plan.steps, hasLength(1));
      expect(plan.temporaryFiles, isEmpty);
    });

    test('gives a still preview enough movie to smooth the camera path', () {
      final plan =
          FfmpegCommandBuilder(
            analysis: _film,
            settings: const EnhanceSettings(stabilize: 20),
            stabilizer: Stabilizer.vidStab,
          ).previewFramePlan(
            position: const Duration(seconds: 60),
            beforePath: 'before.png',
            afterPath: 'after.png',
          );
      final [analysis, render] = plan.steps;
      for (final step in plan.steps) {
        expect(_valueAfter(step.arguments, '-ss'), '59.000');
        expect(_valueAfter(step.arguments, '-t'), '2.300');
      }
      expect(analysis.duration, const Duration(milliseconds: 2300));
      final graph = _valueAfter(render.arguments, '-filter_complex');
      expect(graph, contains('[pv_b]trim=end=1.300,scale='));
      expect(
        graph,
        contains('interpol=bicubic,trim=start=0.500:end=1.300,setsar=1'),
      );
    });

    test('caps the movie a still preview looks at', () {
      final plan =
          FfmpegCommandBuilder(
            analysis: _film,
            settings: const EnhanceSettings(stabilize: 100),
            stabilizer: Stabilizer.vidStab,
          ).previewFramePlan(
            position: const Duration(seconds: 60),
            beforePath: 'before.png',
            afterPath: 'after.png',
          );
      expect(_valueAfter(plan.steps.first.arguments, '-ss'), '58.750');
      expect(_valueAfter(plan.steps.first.arguments, '-t'), '2.800');
    });

    test('drops the lead in of a preview clip after stabilizing', () {
      final plan =
          FfmpegCommandBuilder(
            analysis: _film,
            settings: const EnhanceSettings(stabilize: 20),
            stabilizer: Stabilizer.vidStab,
          ).previewClipPlan(
            position: const Duration(seconds: 10),
            length: const Duration(seconds: 5),
            outputPath: 'clip.mp4',
          );
      final [analysis, render] = plan.steps;
      expect(analysis.duration, const Duration(seconds: 6));
      expect(render.duration, const Duration(seconds: 5));
      expect(_valueAfter(render.arguments, '-ss'), '9.000');
      expect(_valueAfter(render.arguments, '-t'), '6.000');
      expect(
        render.arguments,
        containsAllInOrder(['-ss', '1.000', '-movflags', '+faststart']),
      );
    });

    test('escapes paths for the filter graph', () {
      expect(
        FfmpegCommandBuilder.filterValue("/tmp/it's: a[1],b;c"),
        r"/tmp/it\\\'s\\: a\[1\]\,b\;c",
      );
      expect(
        FfmpegCommandBuilder.filterValue('/plain/path.trf'),
        '/plain/path.trf',
      );
    });
  });

  group('motion compensated noise removal', () {
    const motion = EnhanceSettings(
      denoise: 55,
      denoiseQuality: DenoiseQuality.motion,
      deflicker: true,
      autoWhiteBalance: 25,
    );

    FfmpegCommandBuilder degraining(
      EnhanceSettings settings, {
      VideoAnalysis analysis = _film,
      TimeRange range = const TimeRange(),
      Stabilizer stabilizer = Stabilizer.deshake,
    }) => FfmpegCommandBuilder(
      analysis: analysis,
      settings: settings,
      range: range,
      stabilizer: stabilizer,
      vspipe: '/tools/vspipe',
      temporaryDirectory: '/scratch',
    );

    test('restores the colors in front of the lossless frames', () {
      final plan = degraining(motion.copyWith(restoreColors: 50))
          .exportPlan('out.mp4');
      final [colors, prepare, _] = plan.steps;
      expect(colors.label, FfmpegCommandBuilder.measuringColorsLabel);
      expect(
        _valueAfter(prepare.arguments, '-filter_complex'),
        contains(ColorRestoration.colorFilter),
      );
    });

    test('falls back to the best ffmpeg method without VapourSynth', () {
      final builder = _builder(_film, motion);
      expect(builder.degrainsWithMotion, isFalse);
      expect(builder.denoiseMethod, DenoiseQuality.best);
      final plan = builder.exportPlan('out.mp4');
      final step = plan.steps.single;
      expect(step.producer, isNull);
      expect(
        _valueAfter(step.arguments, '-filter_complex'),
        contains('nlmeans'),
      );
      expect(plan.preparedFiles, isEmpty);
      expect(plan.space, isNull);
    });

    test('runs in one step when nothing is denoised', () {
      final builder = degraining(motion.copyWith(denoise: 0));
      expect(builder.degrainsWithMotion, isFalse);
      expect(builder.exportPlan('out.mp4').steps.single.producer, isNull);
    });

    test('writes lossless frames and pipes them through vspipe', () {
      final plan = degraining(motion).exportPlan('out.mp4');
      final [prepare, enhance] = plan.steps;
      expect(prepare.label, FfmpegCommandBuilder.preparingLabel);
      expect(enhance.label, FfmpegCommandBuilder.enhancingLabel);

      final intermediate = prepare.arguments.last;
      expect(p.dirname(intermediate), '/scratch');
      expect(intermediate, endsWith('.mkv'));
      expect(
        prepare.arguments,
        containsAllInOrder(['-c:v', 'ffv1', '-level', '3', '-slices', '16']),
      );
      final prepared = _valueAfter(prepare.arguments, '-filter_complex');
      expect(prepared, contains('deflicker'));
      expect(prepared, endsWith('format=yuv420p[prepared]'));
      expect(prepared, isNot(contains('grayworld')));
      expect(prepared, isNot(contains('atadenoise')));

      final producer = enhance.producer!;
      expect(producer.executable, '/tools/vspipe');
      expect(producer.arguments, contains('source=$intermediate'));
      final script = producer.arguments[producer.arguments.length - 2];
      expect(plan.preparedFiles, {script: MotionDegrain.script});
      expect(plan.temporaryFiles, [intermediate]);

      final arguments = enhance.arguments;
      expect(
        arguments,
        containsAllInOrder(['-f', 'yuv4mpegpipe', '-i', 'pipe:0']),
      );
      expect(arguments, containsAllInOrder(['-vn', '-i', 'film.mp4']));
      expect(arguments, isNot(contains(intermediate)));
      final graph = _valueAfter(arguments, '-filter_complex');
      expect(graph, startsWith('[0:v]settb=1/20,setpts=N,split[wb_o]'));
      expect(graph, isNot(contains('nlmeans')));
      expect(graph, isNot(contains('hqdn3d')));
      expect(graph, endsWith('[vout]'));
      expect(_valueAfter(arguments, '-map_metadata'), '1');
      expect(arguments.last, 'out.mp4');
    });

    test('estimates the space of the lossless frames', () {
      final builder = degraining(motion);
      final plan = builder.exportPlan('out.mp4');
      expect(plan.space!.directory, '/scratch');
      expect(
        plan.space!.bytes,
        (300 * 20 * 1440 * 1080 * 0.6).round() +
            FfmpegCommandBuilder.spaceReserve,
      );
      expect(
        builder.intermediateBytes(const Duration(minutes: 11)),
        greaterThan(9e9),
      );
    });

    test('blends the texture of the frames before the noise removal', () {
      final plan = degraining(
        motion.copyWith(keepTexture: 20),
        analysis: _tape,
      ).exportPlan('out.mp4');
      final arguments = plan.steps.last.arguments;
      final intermediate = plan.steps.first.arguments.last;
      expect(
        arguments,
        containsAllInOrder([
          'pipe:0',
          '-i',
          intermediate,
          '-vn',
          '-i',
          'tape.mov',
        ]),
      );
      final graph = _valueAfter(arguments, '-filter_complex');
      expect(graph, startsWith('[1:v]settb=1/25,setpts=N[tx_o];[0:v]'));
      expect(
        graph,
        contains('[tx_o][tx_d]blend=all_mode=normal:all_opacity=0.2'),
      );
      expect(arguments, containsAllInOrder(['-map', '2:a:0']));
      expect(_valueAfter(arguments, '-map_metadata'), '2');
    });

    test('adds the spatial pass and color noise removal when asked', () {
      final graph = _valueAfter(
        degraining(motion.copyWith(denoise: 80, chromaDenoise: 30))
            .exportPlan('out.mp4')
            .steps
            .last
            .arguments,
        '-filter_complex',
      );
      expect(
        graph,
        startsWith('[0:v]settb=1/20,setpts=N,hqdn3d=3:3:0:0,chromanr='),
      );
    });

    test('keeps the camera motion pass and the selected range', () {
      final plan = degraining(
        motion.copyWith(stabilize: 40),
        stabilizer: Stabilizer.vidStab,
        range: const TimeRange(
          start: Duration(seconds: 30),
          end: Duration(seconds: 45),
        ),
      ).exportPlan('out.mp4');
      final [analysis, prepare, enhance] = plan.steps;
      expect(analysis.label, FfmpegCommandBuilder.analyzingLabel);
      final motionFile = plan.temporaryFiles.first;
      expect(motionFile, endsWith('.trf'));
      expect(
        _valueAfter(prepare.arguments, '-filter_complex'),
        contains('vidstabtransform=input=$motionFile'),
      );
      for (final step in plan.steps) {
        expect(_valueAfter(step.arguments, '-ss'), '30.000');
        expect(_valueAfter(step.arguments, '-t'), '15.000');
      }
      expect(enhance.duration, const Duration(seconds: 15));
      expect(plan.total, const Duration(seconds: 15));
    });

    test('renders a still preview from frames that reach past it', () {
      final plan = degraining(motion).previewFramePlan(
        position: const Duration(seconds: 60),
        beforePath: 'before.png',
        afterPath: 'after.png',
      );
      final [prepare, render] = plan.steps;
      expect(_valueAfter(prepare.arguments, '-ss'), '59.500');
      expect(_valueAfter(prepare.arguments, '-t'), '1.150');
      final prepared = _valueAfter(prepare.arguments, '-filter_complex');
      expect(prepared, contains('[pv_b]trim=end_frame=16,'));
      expect(prepared, contains('trim=start_frame=0:end_frame=22'));
      expect(prepare.arguments, containsAllInOrder(['[before]', 'before.png']));
      expect(
        _valueAfter(render.arguments, '-filter_complex'),
        startsWith('[0:v]settb=1/20,setpts=N,trim=end_frame=16,'),
      );
      expect(render.arguments, containsAllInOrder(['[after]', 'after.png']));
      expect(render.producer, isNotNull);
    });

    test('skips the frames a still preview only needs for stabilizing', () {
      final plan =
          degraining(
            motion.copyWith(stabilize: 20),
            stabilizer: Stabilizer.vidStab,
          ).previewFramePlan(
            position: const Duration(seconds: 60),
            beforePath: 'before.png',
            afterPath: 'after.png',
          );
      final [_, prepare, render] = plan.steps;
      expect(_valueAfter(prepare.arguments, '-ss'), '59.000');
      expect(_valueAfter(prepare.arguments, '-t'), '2.300');
      final prepared = _valueAfter(prepare.arguments, '-filter_complex');
      expect(prepared, contains('[pv_b]trim=end_frame=26,'));
      expect(prepared, contains('trim=start_frame=10:end_frame=32'));
      expect(
        _valueAfter(render.arguments, '-filter_complex'),
        contains('trim=end_frame=16,'),
      );
    });

    test('renders a side by side clip from the pipe and the movie', () {
      final plan =
          degraining(
            motion.copyWith(stabilize: 20),
            stabilizer: Stabilizer.vidStab,
          ).previewClipPlan(
            position: const Duration(seconds: 10),
            length: const Duration(seconds: 5),
            outputPath: 'clip.mp4',
          );
      final [_, prepare, render] = plan.steps;
      expect(prepare.duration, const Duration(seconds: 6));
      expect(render.duration, const Duration(seconds: 5));
      final graph = _valueAfter(render.arguments, '-filter_complex');
      expect(graph, startsWith('[1:v:0]format=yuv420p,settb=1/20,setpts=N,'));
      expect(graph, contains('[0:v]settb=1/20,setpts=N'));
      expect(graph, endsWith('[pv_l][pv_r]hstack=inputs=2[vout]'));
      expect(
        render.arguments,
        containsAllInOrder(['pipe:0', '-ss', '9.000', '-t', '6.000']),
      );
      expect(
        render.arguments,
        containsAllInOrder(['-ss', '1.000', '-movflags', '+faststart']),
      );
    });
  });

  group('filters', () {
    FfmpegCommandBuilder filtered(
      EnhanceSettings settings, {
      RealEsrgan? upscaler,
    }) => FfmpegCommandBuilder(
      analysis: _tape,
      settings: settings,
      upscaler: upscaler,
      temporaryDirectory: '/work',
    );

    String graphOf(FfmpegPlan plan) =>
        _valueAfter(plan.steps.last.arguments, '-filter_complex');

    test('apply nothing without a filter or at no strength', () {
      for (final settings in const [
        EnhanceSettings(),
        EnhanceSettings(look: Look.sepia, lookStrength: 0),
        EnhanceSettings(look: Look.custom),
      ]) {
        final builder = filtered(settings);
        final plan = builder.exportPlan('out.mp4');
        expect(builder.appliesLook, isFalse);
        expect(builder.lookLut(), isNull);
        expect(plan.preparedFiles, isEmpty);
        expect(graphOf(plan), isNot(contains('lut3d')));
      }
    });

    test('apply the LUT of the filter after sharpening and before grain', () {
      final plan = filtered(
        const EnhanceSettings(look: Look.sepia, sharpen: 20, grain: 10),
      ).exportPlan('out.mp4');
      final MapEntry(key: file, value: cube) =
          plan.preparedFiles.entries.single;
      expect(file, matches(RegExp(r'^/work/look_\d+_\d+\.cube$')));
      expect(cube, startsWith('LUT_3D_SIZE ${CubeLut.defaultSize}\n'));
      expect(
        CubeLut.parse(cube).values[1],
        isNot(CubeLut.ofGrade(const Grade()).values[1]),
      );

      final graph = graphOf(plan);
      expect(
        graph,
        contains(
          'cas=strength=0.18:planes=1,'
          'scale=in_color_matrix=bt709:in_range=tv'
          ':flags=accurate_rnd+full_chroma_int,format=gbrp16le,'
          'lut3d=file=$file:interp=tetrahedral,'
          'scale=out_color_matrix=bt709:out_range=tv'
          ':flags=accurate_rnd+full_chroma_int,format=yuv420p,'
          'format=yuv420p[gr_m]',
        ),
      );
      expect(graph, isNot(contains('vignette')));
    });

    test('convert with the colors of the output', () {
      const untagged = VideoAnalysis(
        info: VideoInfo(
          path: 'dvd.mpg',
          duration: Duration(minutes: 1),
          width: 720,
          height: 480,
          frameRateNumerator: 30,
          frameRateDenominator: 1,
        ),
      );
      String graph(OutputHeight height) => graphOf(
        FfmpegCommandBuilder(
          analysis: untagged,
          settings: EnhanceSettings(look: Look.punchy, outputHeight: height),
        ).exportPlan('out.mp4'),
      );
      expect(
        graph(OutputHeight.original),
        allOf(
          contains('scale=in_color_matrix=bt601:in_range=tv'),
          contains('scale=out_color_matrix=bt601:out_range=tv'),
        ),
      );
      expect(
        graph(OutputHeight.h1080),
        allOf(
          contains('scale=in_color_matrix=bt709:in_range=tv'),
          contains('scale=out_color_matrix=bt709:out_range=tv'),
        ),
      );
    });

    test('mix the LUT with the picture by the strength', () {
      final full = filtered(const EnhanceSettings(look: Look.noir)).lookLut()!;
      final half = filtered(
        const EnhanceSettings(look: Look.noir, lookStrength: 50),
      ).lookLut()!;
      final unchanged = CubeLut.ofGrade(const Grade()).values;
      for (final index in [1, 100, 2000]) {
        expect(
          half.values[index].$1,
          closeTo((full.values[index].$1 + unchanged[index].$1) / 2, 1e-9),
        );
      }
    });

    test('add the vignette, grain and gate weave of Super 8', () {
      final graph = graphOf(
        filtered(const EnhanceSettings(look: Look.super8, lookStrength: 50))
            .exportPlan('out.mp4'),
      );
      expect(graph, contains(':interp=tetrahedral,crop=w=iw-2:h=ih-2:x=1*('));
      expect(graph, contains(',scale=474:356:flags=bicubic,scale='));
      expect(graph, contains('format=yuv420p,vignette=angle=0.3,'));
      expect(graph, contains('noise=c0s=12:c0f=t+u'));
    });

    test('add the grain of the filter to the grain chosen by hand', () {
      final graph = graphOf(
        filtered(const EnhanceSettings(look: Look.super8, grain: 90))
            .exportPlan('out.mp4'),
      );
      expect(graph, contains('noise=c0s=70:c0f=t+u'));
    });

    test('are left to the last run with learned upscaling', () {
      const upscaler = RealEsrgan(
        executable: '/tools/realesrgan-ncnn-vulkan',
        models: '/tools/models',
      );
      final plan = filtered(
        const EnhanceSettings(
          look: Look.sepia,
          outputHeight: OutputHeight.h1080,
          learnedUpscale: 50,
        ),
        upscaler: upscaler,
      ).exportPlan('out.mp4');
      final step = plan.steps.single;
      final clean = step.chunks!.source.single.arguments;
      expect(_valueAfter(clean, '-filter_complex'), isNot(contains('lut3d')));
      expect(_valueAfter(step.arguments, '-filter_complex'), contains('lut3d'));
      expect(plan.preparedFiles, hasLength(1));
    });

    test('show in the still preview and the preview clip', () {
      final builder = filtered(const EnhanceSettings(look: Look.sepia));
      final frame = builder.previewFramePlan(
        position: const Duration(seconds: 10),
        beforePath: 'before.png',
        afterPath: 'after.png',
      );
      final graph = graphOf(frame);
      expect(graph.split('[after]').first, contains('lut3d'));
      expect(graph.split('[before]').first, isNot(contains('lut3d')));
      expect(frame.preparedFiles, hasLength(1));

      final clip = filtered(const EnhanceSettings(look: Look.sepia))
          .previewClipPlan(
            position: const Duration(seconds: 10),
            length: const Duration(seconds: 5),
            outputPath: 'clip.mp4',
          );
      expect(graphOf(clip), contains('lut3d'));
      expect(clip.preparedFiles, hasLength(1));
    });

    test('let ffmpeg read the .cube file of the custom filter', () {
      EnhanceSettings custom(int strength) => EnhanceSettings(
        look: Look.custom,
        customLut: "/luts/Rosa's look.cube",
        lookStrength: strength,
      );
      final full = filtered(custom(100));
      expect(full.appliesLook, isTrue);
      expect(full.lookLut(), isNull);
      final plan = full.exportPlan('out.mp4');
      expect(plan.preparedFiles, isEmpty);
      final lut = "lut3d=file=/luts/Rosa\\\\\\'s look.cube:interp=tetrahedral";
      expect(graphOf(plan), contains('format=gbrp16le,$lut,scale='));

      expect(
        graphOf(filtered(custom(40)).exportPlan('out.mp4')),
        contains(
          'format=gbrp16le,split[lk_o][lk_s];[lk_s]$lut[lk_l];'
          '[lk_l][lk_o]blend=all_mode=normal:all_opacity=0.4,scale=',
        ),
      );
    });
  });

  group('learned upscaling', () {
    const upscaler = RealEsrgan(
      executable: '/tools/realesrgan-ncnn-vulkan',
      models: '/tools/models',
    );
    const upscale = EnhanceSettings(
      denoise: 30,
      clarity: 10,
      sharpen: 25,
      grain: 6,
      outputHeight: OutputHeight.h1080,
      learnedUpscale: 50,
    );
    const chunk = FrameChunk(
      index: 2,
      firstFrame: 400,
      frameCount: 200,
      directory: '/scratch/upscale/chunk_2',
    );

    FfmpegCommandBuilder upscaling(
      EnhanceSettings settings, {
      TimeRange range = const TimeRange(),
      Stabilizer stabilizer = Stabilizer.deshake,
      String? vspipe,
    }) => FfmpegCommandBuilder(
      analysis: _tape,
      settings: settings,
      range: range,
      stabilizer: stabilizer,
      vspipe: vspipe,
      upscaler: upscaler,
      temporaryDirectory: '/scratch',
    );

    test('falls back to the ordinary enlargement', () {
      final plain = _builder(
        _tape,
        upscale.copyWith(learnedUpscale: 0),
      ).exportPlan('out.mp4');
      for (final builder in [
        _builder(_tape, upscale),
        upscaling(upscale.copyWith(learnedUpscale: 0)),
      ]) {
        expect(builder.upscalesLearned, isFalse);
        final plan = builder.exportPlan('out.mp4');
        expect(plan.steps.single.chunks, isNull);
        expect(plan.steps.single.arguments, plain.steps.single.arguments);
        expect(plan.space, isNull);
      }
    });

    test('does nothing when the height does not enlarge the picture', () {
      final builder = upscaling(
        upscale.copyWith(outputHeight: OutputHeight.original),
      );
      expect(builder.enlarges, isFalse);
      expect(builder.upscalesLearned, isFalse);
      expect(builder.exportPlan('out.mp4').steps.single.chunks, isNull);
      expect(
        builder
            .previewFramePlan(
              position: const Duration(seconds: 60),
              beforePath: 'before.png',
              afterPath: 'after.png',
            )
            .steps
            .single
            .executable,
        isNull,
      );
      expect(upscaling(upscale).enlarges, isTrue);
    });

    test('cleans the picture and writes it as raw frames', () {
      final builder = upscaling(upscale);
      expect(builder.upscalesLearned, isTrue);
      final step = builder.exportPlan('out.mp4').steps.single;
      final chunks = step.chunks!;
      final clean = chunks.source.single;
      expect(clean.executable, isNull);
      expect(clean.arguments.sublist(clean.arguments.length - 7), [
        '-fps_mode',
        'passthrough',
        '-f',
        'rawvideo',
        '-pix_fmt',
        'yuv420p',
        '-',
      ]);
      final graph = _valueAfter(clean.arguments, '-filter_complex');
      expect(graph, contains('atadenoise'));
      expect(graph, contains('unsharp='));
      expect(graph, endsWith(',format=yuv420p[cleaned]'));
      expect(graph, isNot(contains('cas=')));
      expect(graph, isNot(contains('noise=c0s')));
      expect(graph, isNot(contains('scale=')));
      expect(clean.arguments, contains('-an'));
    });

    test('upscales the frames in chunks of bounded size', () {
      final builder = upscaling(upscale);
      final plan = builder.exportPlan('out.mp4');
      final chunks = plan.steps.single.chunks!;
      expect(chunks.frameBytes, 474 * 356 * 3 ~/ 2);
      expect(chunks.chunkFrames, RealEsrgan.chunkFrames(474, 356));
      expect(chunks.frameRate, 25);
      expect(p.dirname(chunks.directory), '/scratch');
      expect(chunks.directories, ['cleaned', 'upscaled']);
      expect(plan.temporaryFiles, [chunks.directory]);
      expect(plan.space!.directory, '/scratch');
      expect(plan.space!.bytes, builder.upscaleBytes);
      expect(builder.upscaleBytes, lessThan(1.5e9));
      expect(
        upscaling(
          upscale,
          range: const TimeRange(end: Duration(seconds: 10)),
        ).exportPlan('out.mp4').space!.bytes,
        plan.space!.bytes,
      );

      final [toPictures, network, mix] = chunks.commands(chunk);
      expect(toPictures.command.executable, isNull);
      expect(
        toPictures.command.arguments,
        containsAllInOrder([
          '-video_size',
          '474x356',
          '-framerate',
          '25/1',
          '-i',
          '/scratch/upscale/chunk_2/frames.raw',
          '-vf',
          'scale=in_color_matrix=bt709:in_range=tv,format=rgb24',
        ]),
      );
      expect(
        toPictures.command.arguments.last,
        '/scratch/upscale/chunk_2/cleaned/%08d.png',
      );

      expect(network.command.executable, '/tools/realesrgan-ncnn-vulkan');
      expect(network.command.arguments, [
        '-i',
        '/scratch/upscale/chunk_2/cleaned',
        '-o',
        '/scratch/upscale/chunk_2/upscaled',
        '-m',
        '/tools/models',
        '-n',
        'RealESRGAN_General_x4_v3',
        '-s',
        '4',
        '-f',
        'png',
        '-j',
        '2:4:4',
      ]);
      expect(network.output, '/scratch/upscale/chunk_2/upscaled');
      expect(network.consumes, ['/scratch/upscale/chunk_2/cleaned']);

      final width = builder.geometry.width;
      expect(
        mix.command.arguments,
        containsAllInOrder([
          '/scratch/upscale/chunk_2/upscaled/%08d.png',
          '-f',
          'rawvideo',
          '-i',
          '/scratch/upscale/chunk_2/frames.raw',
        ]),
      );
      final graph = _valueAfter(mix.command.arguments, '-filter_complex');
      expect(
        graph,
        startsWith(
          '[0:v]scale=$width:1080:flags=lanczos+accurate_rnd+full_chroma_int'
          ':out_color_matrix=bt709:out_range=tv,format=yuv420p[ul_n];'
          '[1:v]scale=$width:1080:flags=lanczos+accurate_rnd+full_chroma_int'
          ':in_color_matrix=bt709:in_range=tv',
        ),
      );
      expect(graph, contains('[ul_n][ul_o]mix=inputs=2:weights=0.5 0.5,'));
      expect(mix.command.arguments.last, '-');
      expect(mix.output, isNull);
    });

    test('uses only the network at the full amount', () {
      final graph = _valueAfter(
        upscaling(upscale.copyWith(learnedUpscale: 100))
            .exportPlan('out.mp4')
            .steps
            .single
            .chunks!
            .commands(chunk)
            .last
            .command
            .arguments,
        '-filter_complex',
      );
      expect(graph, startsWith('[0:v]scale='));
      expect(graph, isNot(contains('mix=')));
      expect(graph, isNot(contains('[1:v]')));
    });

    test('sharpens, adds grain and encodes in the last step', () {
      final builder = upscaling(upscale);
      final step = builder.exportPlan('out.mp4').steps.single;
      expect(step.label, FfmpegCommandBuilder.enhancingLabel);
      expect(step.weight, greaterThan(1));
      final arguments = step.arguments;
      expect(
        arguments,
        containsAllInOrder([
          '-f',
          'rawvideo',
          '-pix_fmt',
          'yuv420p',
          '-video_size',
          '${builder.geometry.width}x1080',
          '-framerate',
          '25/1',
          '-i',
          'pipe:0',
          '-vn',
          '-i',
          'tape.mov',
        ]),
      );
      final graph = _valueAfter(arguments, '-filter_complex');
      expect(
        graph,
        startsWith(
          '[0:v]settb=1/25,setpts=N,setparams=range=tv:color_primaries=bt709'
          ':color_trc=bt709:colorspace=bt709,cas=',
        ),
      );
      expect(graph, contains('noise=c0s='));
      expect(graph, isNot(contains('atadenoise')));
      expect(arguments, containsAllInOrder(['-map', '1:a:0']));
      expect(_valueAfter(arguments, '-map_metadata'), '1');
      expect(arguments.last, 'out.mp4');
    });

    test('keeps the camera motion pass and the selected range', () {
      final plan = upscaling(
        upscale.copyWith(stabilize: 40),
        stabilizer: Stabilizer.vidStab,
        range: const TimeRange(
          start: Duration(seconds: 30),
          end: Duration(seconds: 45),
        ),
      ).exportPlan('out.mp4');
      final [analysis, enhance] = plan.steps;
      expect(analysis.label, FfmpegCommandBuilder.analyzingLabel);
      final motionFile = plan.temporaryFiles.first;
      final chunks = enhance.chunks!;
      expect(plan.temporaryFiles, [motionFile, chunks.directory]);
      final clean = chunks.source.single.arguments;
      expect(
        _valueAfter(clean, '-filter_complex'),
        contains('vidstabtransform=input=$motionFile'),
      );
      for (final arguments in [analysis.arguments, clean, enhance.arguments]) {
        expect(_valueAfter(arguments, '-ss'), '30.000');
        expect(_valueAfter(arguments, '-t'), '15.000');
      }
      expect(enhance.duration, const Duration(seconds: 15));
    });

    test('reads the frames of the motion compensated noise removal', () {
      final builder = upscaling(
        upscale.copyWith(denoiseQuality: DenoiseQuality.motion),
        vspipe: '/tools/vspipe',
      );
      final plan = builder.exportPlan('out.mp4');
      final [prepare, enhance] = plan.steps;
      expect(prepare.label, FfmpegCommandBuilder.preparingLabel);
      final intermediate = prepare.arguments.last;
      final chunks = enhance.chunks!;
      final [degrain, clean] = chunks.source;
      expect(degrain.executable, '/tools/vspipe');
      expect(degrain.arguments, contains('source=$intermediate'));
      expect(
        clean.arguments,
        containsAllInOrder(['-f', 'yuv4mpegpipe', '-i', 'pipe:0']),
      );
      final graph = _valueAfter(clean.arguments, '-filter_complex');
      expect(graph, startsWith('[0:v]settb=1/25,setpts=N,'));
      expect(graph, endsWith(',format=yuv420p[cleaned]'));
      expect(enhance.producer, isNull);
      expect(plan.temporaryFiles, [intermediate, chunks.directory]);
      expect(
        plan.space!.bytes,
        builder.intermediateBytes(_tape.info.duration) + builder.upscaleBytes,
      );
    });

    test('renders a still preview through Real-ESRGAN', () {
      final plan = upscaling(upscale).previewFramePlan(
        position: const Duration(seconds: 60),
        beforePath: 'before.png',
        afterPath: 'after.png',
      );
      final [render, toPicture, network, finish] = plan.steps;
      final cleaned = render.arguments.last;
      expect(cleaned, endsWith('.pgmyuv'));
      expect(render.arguments, containsAllInOrder(['[before]', 'before.png']));
      expect(
        _valueAfter(render.arguments, '-filter_complex'),
        isNot(contains('cas=')),
      );
      expect(toPicture.arguments, containsAllInOrder(['-i', cleaned]));
      final picture = toPicture.arguments.last;
      expect(picture, endsWith('.png'));
      expect(network.executable, '/tools/realesrgan-ncnn-vulkan');
      expect(network.label, FfmpegCommandBuilder.upscalingLabel);
      expect(network.arguments, containsAllInOrder(['-i', picture, '-o']));
      final upscaled = _valueAfter(network.arguments, '-o');
      expect(
        finish.arguments,
        containsAllInOrder(['-i', upscaled, '-i', cleaned]),
      );
      final graph = _valueAfter(finish.arguments, '-filter_complex');
      expect(graph, contains('mix=inputs=2'));
      expect(graph, contains('cas='));
      expect(finish.arguments, containsAllInOrder(['[after]', 'after.png']));
      expect(plan.temporaryFiles, [cleaned, picture, upscaled]);
      for (final path in plan.temporaryFiles) {
        expect(p.dirname(path), '/scratch');
      }
    });

    test('renders a still preview from the motion compensated frames', () {
      final plan =
          upscaling(
            upscale.copyWith(denoiseQuality: DenoiseQuality.motion),
            vspipe: '/tools/vspipe',
          ).previewFramePlan(
            position: const Duration(seconds: 60),
            beforePath: 'before.png',
            afterPath: 'after.png',
          );
      final [prepare, render, _, network, _] = plan.steps;
      expect(prepare.arguments, contains('before.png'));
      expect(render.producer, isNotNull);
      expect(render.arguments.last, endsWith('.pgmyuv'));
      expect(network.executable, '/tools/realesrgan-ncnn-vulkan');
    });

    test('drops the lead in of a preview clip before upscaling', () {
      final plan =
          upscaling(
            upscale.copyWith(stabilize: 20),
            stabilizer: Stabilizer.vidStab,
          ).previewClipPlan(
            position: const Duration(seconds: 10),
            length: const Duration(seconds: 2),
            outputPath: 'clip.mp4',
          );
      final [_, render] = plan.steps;
      expect(render.duration, const Duration(seconds: 2));
      final clean = render.chunks!.source.single.arguments;
      expect(
        _valueAfter(clean, '-filter_complex'),
        matches(RegExp(r'vidstabtransform=[^,]*,trim=start_frame=25,')),
      );
      final arguments = render.arguments;
      expect(
        arguments,
        containsAllInOrder([
          'pipe:0',
          '-ss',
          '9.000',
          '-t',
          '3.000',
          '-i',
          'tape.mov',
          '-vn',
          '-ss',
          '10.000',
          '-t',
          '2.000',
          '-i',
          'tape.mov',
        ]),
      );
      final graph = _valueAfter(arguments, '-filter_complex');
      expect(
        graph,
        startsWith(
          '[1:v:0]decimate=cycle=6,format=yuv420p,trim=start_frame=25,'
          'settb=1/25,setpts=N,',
        ),
      );
      expect(graph, contains('[0:v]settb=1/25,setpts=N,setparams='));
      expect(graph, endsWith('hstack=inputs=2:shortest=1[vout]'));
      expect(arguments, containsAllInOrder(['-map', '2:a:0']));
      expect(
        arguments.indexOf('-ss', arguments.indexOf('-filter_complex')),
        -1,
      );
    });

    test('drops the lead in of the motion compensated frames', () {
      final plan =
          upscaling(
            upscale.copyWith(
              stabilize: 20,
              denoiseQuality: DenoiseQuality.motion,
            ),
            stabilizer: Stabilizer.vidStab,
            vspipe: '/tools/vspipe',
          ).previewClipPlan(
            position: const Duration(seconds: 10),
            length: const Duration(seconds: 2),
            outputPath: 'clip.mp4',
          );
      final clean = plan.steps.last.chunks!.source.last.arguments;
      expect(
        _valueAfter(clean, '-filter_complex'),
        startsWith('[0:v]settb=1/25,setpts=N,trim=start_frame=25,'),
      );
    });

    test('estimates the time from the frames and the picture size', () {
      final builder = upscaling(
        upscale,
        range: const TimeRange(end: Duration(minutes: 1)),
      );
      expect(builder.outputFrames, 1500);
      expect(
        builder.learnedUpscaleFramesPerSecond,
        RealEsrgan.pixelsPerSecond / (474 * 356),
      );
      expect(
        builder.learnedUpscaleEstimate.inSeconds,
        (1500 / builder.learnedUpscaleFramesPerSecond).round(),
      );
    });
  });

  group('RealEsrgan', () {
    test('keeps a chunk within its budget for every picture size', () {
      for (final (width, height) in [(474, 356), (720, 576), (1440, 1080)]) {
        final frames = RealEsrgan.chunkFrames(width, height);
        expect(frames, inInclusiveRange(8, 500));
        expect(
          RealEsrgan.chunkSpace(width, height),
          lessThanOrEqualTo(RealEsrgan.chunkBudget),
        );
      }
      expect(RealEsrgan.chunkFrames(64, 48), 500);
    });

    test('assumes a lower speed for a larger picture', () {
      expect(
        RealEsrgan.framesPerSecond(474, 356),
        greaterThan(RealEsrgan.framesPerSecond(720, 576)),
      );
    });
  });
}

const _filmInfo = VideoInfo(
  path: 'film.mp4',
  duration: Duration(minutes: 5),
  width: 1440,
  height: 1080,
  frameRateNumerator: 20,
  frameRateDenominator: 1,
);
