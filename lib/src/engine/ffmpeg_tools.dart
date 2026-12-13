import 'dart:async';
import 'dart:io';

import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/hardware_encoder.dart';
import 'package:open_video_enhancer/src/engine/learned_upscale.dart';
import 'package:path/path.dart' as p;

/// The locations of the ffmpeg and ffprobe executables, and of the `vspipe`
/// of VapourSynth and of Real-ESRGAN when they are bundled with them.
class FfmpegTools {
  FfmpegTools({
    required this.ffmpeg,
    required this.ffprobe,
    this.vspipe,
    this.upscaler,
    this._filters,
    bool? motionCompensation,
    bool? learnedUpscaling,
    Map<VideoCodec, HardwareEncoder>? hardwareEncoders,
  }) : knownMotionCompensation = motionCompensation,
       knownLearnedUpscaling = learnedUpscaling,
       knownHardwareEncoders = hardwareEncoders;

  final String ffmpeg;
  final String ffprobe;

  /// The wrapper that runs the bundled `vspipe`, null when there is none
  /// next to [ffmpeg].
  final String? vspipe;

  /// The bundled Real-ESRGAN, null when it is not next to [ffmpeg].
  final RealEsrgan? upscaler;

  Set<String>? _filters;
  Future<bool>? _motionCompensation;
  Future<bool>? _learnedUpscaling;
  Future<Map<VideoCodec, HardwareEncoder>>? _hardwareEncoders;

  /// The answer of [motionCompensation] once it is known.
  bool? knownMotionCompensation;

  /// The answer of [learnedUpscaling] once it is known.
  bool? knownLearnedUpscaling;

  /// The answer of [hardwareEncoders] once it is known.
  Map<VideoCodec, HardwareEncoder>? knownHardwareEncoders;

  /// How long VapourSynth may take to start for [motionCompensation], which
  /// includes the first launch after installation.
  static const vapourSynthTimeout = Duration(seconds: 30);

  /// The environment variable that names a directory with ffmpeg and
  /// ffprobe, as set up by `tool/fetch_tools.sh`.
  static const environmentVariable = 'OPEN_VIDEO_ENHANCER_TOOLS';

  /// The directories that are searched after the bundled tools and before
  /// `PATH` on [operatingSystem]. Applications started from Finder do not
  /// inherit the `PATH` of the shell, so the usual Homebrew and MacPorts
  /// locations are listed explicitly. The `ffmpeg-full` formula comes first
  /// because it includes optional filters such as the two pass stabilizer.
  static List<String> commonDirectories(String operatingSystem) =>
      switch (operatingSystem) {
        'macos' => const [
          '/opt/homebrew/opt/ffmpeg-full/bin',
          '/usr/local/opt/ffmpeg-full/bin',
          '/opt/homebrew/bin',
          '/usr/local/bin',
          '/opt/local/bin',
          '/usr/bin',
        ],
        'windows' => const [],
        _ => const ['/usr/local/bin', '/usr/bin'],
      };

  /// The names of the filters this ffmpeg was built with, asked from ffmpeg
  /// the first time they are needed.
  Set<String> get filters => _filters ??= _probeFilters();

  bool hasFilters(Iterable<String> names) => filters.containsAll(names);

  /// Whether [vspipe] starts and has the plugins for motion compensated
  /// noise removal, asked from VapourSynth the first time it is needed.
  /// On macOS the plugins need macOS 15 or newer.
  Future<bool> get motionCompensation async {
    if (knownMotionCompensation case final known?) {
      return known;
    }
    final vspipe = this.vspipe;
    return knownMotionCompensation = await (_motionCompensation ??=
        vspipe == null ? Future.value(false) : probeVapourSynth(vspipe));
  }

  /// Whether [upscaler] runs on this computer, which needs a graphics
  /// processor with Vulkan, asked from Real-ESRGAN the first time it is
  /// needed.
  Future<bool> get learnedUpscaling async {
    if (knownLearnedUpscaling case final known?) {
      return known;
    }
    final upscaler = this.upscaler;
    return knownLearnedUpscaling = await (_learnedUpscaling ??= upscaler == null
        ? Future.value(false)
        : upscaler.probe());
  }

  /// The encoder family that encodes each hardware codec on this computer,
  /// asked from ffmpeg the first time it is needed. A hardware codec that
  /// no family encodes is left out.
  Future<Map<VideoCodec, HardwareEncoder>> get hardwareEncoders async {
    if (knownHardwareEncoders case final known?) {
      return known;
    }
    return knownHardwareEncoders = await (_hardwareEncoders ??=
        HardwareEncoder.probe(ffmpeg));
  }

  static p.Context _pathContext(String operatingSystem) =>
      operatingSystem == 'windows' ? p.windows : p.posix;

  /// Where the bundled `vspipe` lies relative to the directory of ffmpeg:
  /// `Contents/Resources` next to `Contents/Helpers` in the macOS
  /// application bundle, `resources` next to `helpers` in the Linux and
  /// Windows bundles, and `vendor/Resources` next to `vendor/Helpers`. On
  /// Windows `vspipe` finds the bundled Python by itself and is started
  /// directly, elsewhere through the wrapper that tells it where Python is.
  static String vspipeNextTo(String toolsDirectory, {String? operatingSystem}) {
    final system = operatingSystem ?? Platform.operatingSystem;
    final path = _pathContext(system);
    final resources = path.basename(toolsDirectory) == 'helpers'
        ? 'resources'
        : 'Resources';
    return path.normalize(
      path.joinAll([
        toolsDirectory,
        '..',
        resources,
        if (system == 'windows') ...[
          'python',
          'Lib',
          'site-packages',
          'vapoursynth',
          'vspipe.exe',
        ] else ...[
          'vapoursynth',
          'vspipe',
        ],
      ]),
    );
  }

  /// The directory with the tools that are bundled with [executable]. On
  /// macOS that is `Contents/Helpers` of the application bundle, or null
  /// outside a bundle. On Linux and Windows it is the `helpers` directory
  /// next to the executable.
  static String? bundledDirectory(
    String executable, {
    String? operatingSystem,
  }) {
    final system = operatingSystem ?? Platform.operatingSystem;
    final path = _pathContext(system);
    if (system != 'macos') {
      return path.join(path.dirname(executable), 'helpers');
    }
    final macOS = path.dirname(executable);
    final contents = path.dirname(macOS);
    if (path.basename(macOS) != 'MacOS' ||
        path.basename(contents) != 'Contents' ||
        !path.basename(path.dirname(contents)).endsWith('.app')) {
      return null;
    }
    return path.join(contents, 'Helpers');
  }

  /// Whether an ffmpeg is bundled with [executable], whether it runs on
  /// this computer or not.
  static bool hasBundledFfmpeg({String? executable, String? operatingSystem}) {
    final system = operatingSystem ?? Platform.operatingSystem;
    final directory = bundledDirectory(
      executable ?? Platform.resolvedExecutable,
      operatingSystem: system,
    );
    return directory != null &&
        File(
          _pathContext(system)
              .join(directory, system == 'windows' ? 'ffmpeg.exe' : 'ffmpeg'),
        ).existsSync();
  }

  /// The directories [locate] searches, in order.
  static List<String> searchDirectories({
    String? preferredDirectory,
    Map<String, String>? environment,
    String? executable,
    String? operatingSystem,
  }) {
    final system = operatingSystem ?? Platform.operatingSystem;
    final variables = environment ?? Platform.environment;
    final path = variables['PATH'] ?? variables['Path'] ?? '';
    return [
      ?preferredDirectory,
      ?variables[environmentVariable],
      ?bundledDirectory(
        executable ?? Platform.resolvedExecutable,
        operatingSystem: system,
      ),
      ...commonDirectories(system),
      ...path
          .split(system == 'windows' ? ';' : ':')
          .where((directory) => directory.isNotEmpty),
    ];
  }

  /// Finds ffmpeg and ffprobe, preferring [preferredDirectory] when given.
  /// A directory only counts when its ffmpeg actually runs, which skips a
  /// bundled build for another processor.
  static FfmpegTools? locate({
    String? preferredDirectory,
    Map<String, String>? environment,
    String? executable,
    String? operatingSystem,
    bool Function(String ffmpeg) runs = _runs,
  }) {
    final system = operatingSystem ?? Platform.operatingSystem;
    final path = _pathContext(system);
    final extension = system == 'windows' ? '.exe' : '';
    final directories = searchDirectories(
      preferredDirectory: preferredDirectory,
      environment: environment,
      executable: executable,
      operatingSystem: system,
    );
    for (final directory in directories) {
      final ffmpeg = path.join(directory, 'ffmpeg$extension');
      final ffprobe = path.join(directory, 'ffprobe$extension');
      if (File(ffmpeg).existsSync() &&
          File(ffprobe).existsSync() &&
          runs(ffmpeg)) {
        final vspipe = vspipeNextTo(directory, operatingSystem: system);
        return FfmpegTools(
          ffmpeg: ffmpeg,
          ffprobe: ffprobe,
          vspipe: File(vspipe).existsSync() ? vspipe : null,
          upscaler: RealEsrgan.nextTo(directory, operatingSystem: system),
        );
      }
    }
    return null;
  }

  static bool _runs(String ffmpeg) {
    try {
      return Process.runSync(ffmpeg, ['-hide_banner', '-version']).exitCode ==
          0;
    } on ProcessException {
      return false;
    }
  }

  /// Reads the filter names from the table that `ffmpeg -filters` prints,
  /// where every row starts with flags followed by the name.
  static Set<String> parseFilterList(String output) => {
    for (final line in output.split('\n'))
      if (RegExp(r'^\s*[TSC.]{2,3}\s+(\w+)\s+\S+->\S+').firstMatch(line)
          case final match?)
        match[1]!,
  };

  Set<String> _probeFilters() {
    try {
      final result = Process.runSync(ffmpeg, ['-hide_banner', '-filters']);
      return result.exitCode == 0
          ? parseFilterList('${result.stdout}')
          : const {};
    } on ProcessException {
      return const {};
    }
  }

  /// Runs a script with [vspipe] that loads every plugin the motion
  /// compensated noise removal uses. Gives up after [timeout].
  static Future<bool> probeVapourSynth(
    String vspipe, {
    Duration timeout = vapourSynthTimeout,
  }) async {
    final directory = await Directory.systemTemp.createTemp('vapoursynth');
    try {
      final script = File(p.join(directory.path, 'probe.vpy'))
        ..writeAsStringSync(_probeScript);
      final process = await Process.start(vspipe, ['--info', script.path]);
      unawaited(process.stdout.drain<void>());
      unawaited(process.stderr.drain<void>());
      final exitCode = await process.exitCode.timeout(
        timeout,
        onTimeout: () {
          process.kill(ProcessSignal.sigkill);
          return -1;
        },
      );
      return exitCode == 0;
    } on ProcessException {
      return false;
    } finally {
      await directory.delete(recursive: true);
    }
  }

  static const _probeScript = '''
import vapoursynth as vs

core = vs.core
core.bs.VideoSource
clip = core.std.BlankClip(width=64, height=64, format=vs.YUV420P8, length=4)
search = core.mv.Super(clip)
backward = core.mv.Analyse(search, isb=True)
forward = core.mv.Analyse(search, isb=False)
core.mv.Degrain1(clip, search, backward, forward).set_output()
''';
}
