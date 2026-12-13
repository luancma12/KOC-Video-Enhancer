import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_plan.dart';
import 'package:open_video_enhancer/src/engine/hardware_encoder.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_progress.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_runner.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_tools.dart';
import 'package:open_video_enhancer/src/engine/learned_upscale.dart';
import 'package:open_video_enhancer/src/engine/sound_analysis.dart';
import 'package:open_video_enhancer/src/engine/video_analyzer.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:open_video_enhancer/src/file_dialogs.dart';

/// A tape transfer: a small picture inside a black frame, with one repeated
/// frame in every six.
const tapeAnalysis = VideoAnalysis(
  info: VideoInfo(
    path: '/movies/tape.mov',
    duration: Duration(minutes: 10),
    width: 852,
    height: 480,
    frameRateNumerator: 30,
    frameRateDenominator: 1,
    colorSpace: 'bt709',
    audioCodec: 'aac',
    audioSampleRate: 48000,
  ),
  crop: CropRect(width: 474, height: 356, x: 0, y: 0),
  duplicateCycle: 6,
);

/// The sound of [tapeAnalysis]: hiss at -41 dBFS with 50 Hz hum.
const tapeSound = SoundAnalysis(
  noiseFloor: -41,
  quietStretch: (start: Duration(minutes: 8), length: Duration(seconds: 4)),
  humFrequency: 50,
);

/// A silent film scan.
const filmAnalysis = VideoAnalysis(
  info: VideoInfo(
    path: '/movies/film.mp4',
    duration: Duration(minutes: 5),
    width: 1440,
    height: 1080,
    frameRateNumerator: 20,
    frameRateDenominator: 1,
  ),
);

/// A one pixel PNG.
final _pixel = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA'
  '60e6kgAAAABJRU5ErkJggg==',
);

class FakeAnalyzer implements VideoAnalyzer {
  FakeAnalyzer(this.analysis);

  VideoAnalysis analysis;
  Exception? failure;
  final ranges = <TimeRange>[];

  /// What [measureSound] returns for a movie with sound.
  SoundAnalysis? sound = tapeSound;

  /// When set, [measureSound] waits for it before it returns.
  Completer<void>? soundGate;
  var soundMeasurements = 0;

  @override
  FfmpegTools get tools => throw UnimplementedError();

  @override
  Future<VideoAnalysis> analyze(
    String path, {
    TimeRange range = const TimeRange(),
  }) async => analyzePictures(await probe(path), range: range);

  @override
  Future<VideoAnalysis> analyzePictures(
    VideoInfo info, {
    TimeRange range = const TimeRange(),
  }) async {
    ranges.add(range);
    return analysis;
  }

  @override
  Future<SoundAnalysis?> measureSound(VideoInfo info) async {
    soundMeasurements++;
    await soundGate?.future;
    return info.hasAudio ? sound : null;
  }

  @override
  Future<VideoInfo> probe(String path) async {
    if (failure case final failure?) {
      throw failure;
    }
    return analysis.info;
  }
}

class FakeRun implements FfmpegRun {
  FakeRun(this.plan);

  final FfmpegPlan plan;

  /// The arguments of every step of the plan, one after the other.
  List<String> get arguments => plan.arguments.toList();
  final _done = Completer<void>();
  final _progress = StreamController<EnhanceProgress>.broadcast();
  var isCancelled = false;

  @override
  Future<void> get done => _done.future;

  @override
  Stream<EnhanceProgress> get progress => _progress.stream;

  /// The paths ffmpeg would write to.
  Iterable<String> get outputs => arguments.where(
    (argument) => argument.endsWith('.png') || argument == arguments.last,
  );

  void report(double fraction) {
    const total = Duration(seconds: 100);
    _progress.add(
      EnhanceProgress(
        position: total * fraction,
        total: total,
        framesPerSecond: 50,
        speed: 2,
      ),
    );
  }

  /// Finishes the run after writing its outputs.
  void complete() {
    for (final path in outputs) {
      File(path).writeAsBytesSync(_pixel);
    }
    _done.complete();
  }

  void fail(String log) => _done.completeError(FfmpegException(1, log));

  @override
  void cancel() {
    isCancelled = true;
    if (!_done.isCompleted) {
      _done.completeError(const FfmpegCancelledException());
    }
  }

  var isPaused = false;

  @override
  void pause() => isPaused = true;

  @override
  void resume() => isPaused = false;
}

/// The Real-ESRGAN of [FakeRunner], which does not exist.
const fakeUpscaler = RealEsrgan(
  executable: '/tools/realesrgan-ncnn-vulkan',
  models: '/tools/models',
);

class FakeRunner implements FfmpegRunner {
  /// A runner whose tools offer what is asked for. With [hasUpscaler] the
  /// tools come with Real-ESRGAN, which runs when [learnedUpscaling] is true
  /// and is probed when it is null.
  FakeRunner({
    Set<String> filters = const {'vidstabdetect', 'vidstabtransform'},
    bool motionCompensation = false,
    bool hasUpscaler = false,
    bool? learnedUpscaling = false,
    Map<VideoCodec, HardwareEncoder> hardwareEncoders = const {},
  }) : tools = FfmpegTools(
         ffmpeg: 'ffmpeg',
         ffprobe: 'ffprobe',
         vspipe: motionCompensation ? '/tools/vspipe' : null,
         upscaler: hasUpscaler || (learnedUpscaling ?? false)
             ? fakeUpscaler
             : null,
         filters: filters,
         motionCompensation: motionCompensation,
         learnedUpscaling: learnedUpscaling,
         hardwareEncoders: hardwareEncoders,
       );

  /// Whether runs finish on their own right after they start.
  var completesRuns = true;

  final runs = <FakeRun>[];

  @override
  final FfmpegTools tools;

  @override
  Future<int?> Function(String directory) get freeSpace =>
      (_) async => null;

  @override
  bool get canPause => true;

  @override
  Future<FfmpegRun> start(
    List<String> arguments, {
    Duration total = Duration.zero,
  }) => run(
    FfmpegPlan.single(
      FfmpegStep(label: 'Running', arguments: arguments, duration: total),
    ),
  );

  @override
  Future<FfmpegRun> run(FfmpegPlan plan) async {
    final run = FakeRun(plan);
    runs.add(run);
    if (completesRuns) {
      run.complete();
    }
    return run;
  }
}

class FakeDialogs implements FileDialogs {
  String? movie;
  String? lut;
  String? saveLocation;
  String? directory;
  String? suggestedName;
  final revealed = <String>[];
  final openedPages = <Uri>[];

  @override
  Future<String?> pickMovie({required String label}) async => movie;

  @override
  Future<String?> pickLut({required String label}) async => lut;

  @override
  Future<String?> pickSaveLocation({
    required String suggestedName,
    String? directory,
  }) async {
    this.suggestedName = suggestedName;
    return saveLocation;
  }

  @override
  Future<String?> pickDirectory() async => directory;

  @override
  Future<void> reveal(String path) async => revealed.add(path);

  @override
  Future<void> openPage(Uri page) async => openedPages.add(page);
}
