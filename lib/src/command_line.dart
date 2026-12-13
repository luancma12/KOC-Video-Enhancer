import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:open_video_enhancer/src/app_preferences.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_plan.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_progress.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_runner.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_tools.dart';
import 'package:open_video_enhancer/src/engine/hardware_encoder.dart';
import 'package:open_video_enhancer/src/engine/learned_upscale.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/preset_suggestion.dart';
import 'package:open_video_enhancer/src/engine/video_analyzer.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:path/path.dart' as p;

/// Enhances a movie from the command line with the same pipeline as the
/// app, without opening a window. Returns the exit code.
///
/// The settings come from a JSON file (`--settings`), from a built-in or a
/// saved template (`--template`) or, when neither is given, from the
/// template that fits the movie best, as when a movie is opened in the app.
Future<int> runCommandLine(
  List<String> arguments, {
  AppPreferences? preferences,
}) async {
  final parser = commandLineParser();
  final ArgResults options;
  try {
    options = parser.parse(arguments);
  } on FormatException catch (error) {
    stderr
      ..writeln(error.message)
      ..writeln(usage(parser));
    return 64;
  }
  if (options.flag('help')) {
    stdout.writeln(usage(parser));
    return 0;
  }
  if (options.rest.length != 1) {
    stderr.writeln(usage(parser));
    return 64;
  }
  final settingsFile = options.option('settings');
  final templateName = options.option('template');
  if (settingsFile != null && templateName != null) {
    stderr.writeln('Give either --settings or --template, not both.');
    return 64;
  }

  final input = options.rest.single;
  if (!File(input).existsSync()) {
    stderr.writeln('$input does not exist.');
    return 66;
  }
  final prefs = preferences ?? AppPreferences.standard();
  final tools = FfmpegTools.locate(preferredDirectory: prefs.ffmpegDirectory);
  if (tools == null) {
    stderr.writeln(
      'ffmpeg was not found. Install it, or choose where it is in the app.',
    );
    return 69;
  }

  final strength = Strength.values.byName(options.option('strength')!);
  final motionCompensation = await tools.motionCompensation;
  final EnhanceSettings? chosen;
  try {
    chosen = switch ((settingsFile, templateName)) {
      (final String path, _) => settingsFromFile(path),
      (_, final String name) => template(
        name,
        strength: strength,
        motionCompensation: motionCompensation,
        saved: prefs.presets,
      ),
      _ => null,
    };
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    return 65;
  } on FileSystemException catch (error) {
    stderr.writeln('Could not read $settingsFile: ${error.message}');
    return 66;
  }
  if (templateName != null && chosen == null) {
    stderr.writeln(
      'There is no template called "$templateName". '
      '${templateNames(prefs.presets)}',
    );
    return 64;
  }

  final int? lookStrength;
  try {
    lookStrength = _strengthPercent(options.option('filter-strength'));
  } on FormatException {
    stderr.writeln('--filter-strength takes a number from 0 to 100.');
    return 64;
  }
  final lut = options.option('lut');
  final lookName = options.option('filter');
  if (lut != null && lookName != null && lookName != Look.custom.name) {
    stderr.writeln('--lut uses the ${Look.custom.name} filter.');
    return 64;
  }
  if (lut != null && !File(lut).existsSync()) {
    stderr.writeln('$lut does not exist.');
    return 66;
  }

  final TimeRange range;
  try {
    range = TimeRange(
      start: _duration(options.option('start')),
      end: _duration(options.option('end')),
    );
  } on FormatException {
    stderr.writeln('--start and --end take a number of seconds.');
    return 64;
  }
  final analyzer = VideoAnalyzer(tools);
  final VideoAnalysis analysis;
  stdout.writeln('Analyzing ${p.basename(input)}...');
  try {
    final info = await analyzer.probe(input);
    final (pictures, sound) = await (
      analyzer.analyzePictures(info, range: range),
      analyzer.measureSound(info),
    ).wait;
    analysis = pictures.withSound(sound);
  } on Object catch (error) {
    stderr.writeln('Could not open $input.\n$error');
    return 65;
  }

  var settings = chosen;
  if (settings == null) {
    final suggestion = PresetSuggestion.forMovie(analysis);
    stdout.writeln(
      'Template: ${suggestion.medium.label} (${suggestion.medium.name}), '
      '${strength.label.toLowerCase()}. ${suggestion.reason}',
    );
    settings = EnhanceSettings.preset(
      suggestion.medium,
      strength,
      motionCompensation: motionCompensation,
    );
  }
  settings = _withOverrides(settings, options.multiOption('set')).copyWith(
    look: lut != null
        ? Look.custom
        : lookName == null
        ? null
        : Look.values.byName(lookName),
    lookStrength: lookStrength,
    customLut: lut == null ? null : p.absolute(lut),
  );
  if (settings.look == Look.custom) {
    if (settings.customLut.isEmpty) {
      stderr.writeln('The ${Look.custom.name} filter needs a --lut file.');
      return 64;
    }
    try {
      CubeLut.read(settings.customLut);
    } on FormatException catch (error) {
      stderr.writeln('Could not read ${settings.customLut}: ${error.message}');
      return 65;
    } on FileSystemException catch (error) {
      stderr.writeln('Could not read ${settings.customLut}: ${error.message}');
      return 66;
    }
  }

  final learnedUpscaling =
      settings.learnedUpscale > 0 && await tools.learnedUpscaling;
  final builder = FfmpegCommandBuilder(
    analysis: analysis,
    settings: settings,
    range: range,
    stabilizer: Stabilizer.available(tools.filters),
    vspipe: motionCompensation ? tools.vspipe : null,
    upscaler: learnedUpscaling ? tools.upscaler : null,
    hardwareEncoders: HardwareEncoder.encodes(settings.codec)
        ? await tools.hardwareEncoders
        : const {},
  );
  _describe(
    analysis,
    settings,
    builder,
    motionCompensation: motionCompensation,
  );

  final compare = options.flag('compare');
  final output =
      options.option('output') ??
      defaultOutputPath(input, codec: compare ? null : settings.codec);
  if (p.equals(p.absolute(output), p.absolute(input))) {
    stderr.writeln('The output can not be the input movie itself.');
    return 64;
  }
  final plan = compare
      ? builder.previewClipPlan(
          position: range.startOr(Duration.zero),
          length: builder.sourceDuration,
          outputPath: output,
          disposable: false,
        )
      : builder.exportPlan(output);

  if (options.flag('print-command')) {
    _printCommands(plan, tools);
    return 0;
  }

  final stopwatch = Stopwatch()..start();
  final run = await FfmpegRunner(tools).run(plan);
  final interrupt = ProcessSignal.sigint.watch().listen((_) => run.cancel());
  // Progress is only for a person watching a terminal. Written to a file
  // or read by another program, the output has no progress lines.
  final progress = ProgressPrinter(stdout);
  final printer = stdioType(stdout) == StdioType.terminal
      ? run.progress.listen(progress.update)
      : null;
  try {
    await run.done;
    progress.finish();
    stdout.writeln('Wrote $output in ${stopwatch.elapsed.inSeconds} seconds');
    return 0;
  } on FfmpegCancelledException {
    progress.finish();
    stderr.writeln('Cancelled.');
    _deletePartial(output);
    return 130;
  } on Exception catch (error) {
    progress.finish();
    stderr.writeln(error);
    _deletePartial(output);
    return 1;
  } finally {
    await printer?.cancel();
    await interrupt.cancel();
  }
}

/// Writes the progress of an export to [sink], a terminal, on one line that
/// is rewritten in place.
class ProgressPrinter {
  ProgressPrinter(this.sink);

  final StringSink sink;

  var _width = 0;

  void update(EnhanceProgress progress) {
    final label = progress.label ?? 'Enhancing';
    final percent = (progress.fraction * 100).toStringAsFixed(1);
    final speed = progress.framesPerSecond > 0
        ? ', ${progress.framesPerSecond.toStringAsFixed(1)} frames per second'
        : '';
    final line = '$label: $percent %$speed';
    // Spaces cover what is left of a longer line before.
    sink.write('\r${line.padRight(_width)}');
    _width = line.length;
  }

  /// Ends the line that is rewritten.
  void finish() {
    if (_width > 0) {
      sink.writeln();
      _width = 0;
    }
  }
}

/// The options [runCommandLine] understands.
ArgParser commandLineParser() => ArgParser()
  ..addOption(
    'settings',
    abbr: 's',
    help:
        'A JSON file with the settings, as saved in a preset. Settings that '
        'are left out keep their default.',
    valueHelp: 'file',
  )
  ..addOption(
    'template',
    abbr: 't',
    help:
        'A built-in template (${Medium.values.map((m) => m.name).join(', ')}) '
        'or the name of a preset saved in the app. Without --settings or '
        '--template, the template that fits the movie best is chosen.',
    valueHelp: 'name',
  )
  ..addOption(
    'strength',
    allowed: Strength.values.map((s) => s.name),
    defaultsTo: Strength.balanced.name,
    help: 'How strongly a built-in template is applied.',
  )
  ..addOption(
    'output',
    abbr: 'o',
    help:
        'The file to write. Defaults to the name of the movie with _enhanced '
        'before its extension.',
    valueHelp: 'file',
  )
  ..addMultiOption(
    'set',
    help: 'Overrides one setting, for example --set denoise=50.',
    valueHelp: 'name=value',
  )
  ..addOption(
    'filter',
    allowed: Look.values.map((look) => look.name),
    help:
        'A filter that gives the movie a look, applied after the '
        'enhancement. ${Look.custom.name} applies the file of --lut.',
    valueHelp: 'name',
  )
  ..addOption(
    'filter-strength',
    help: 'How strongly the filter is applied, from 0 to 100.',
    valueHelp: 'percent',
  )
  ..addOption(
    'lut',
    help: 'A .cube file with a 3D LUT to apply as the filter.',
    valueHelp: 'file',
  )
  ..addOption('start', help: 'Where to start, in seconds.')
  ..addOption('end', help: 'Where to stop, in seconds.')
  ..addFlag(
    'compare',
    negatable: false,
    help: 'Writes the original and the enhanced picture side by side.',
  )
  ..addFlag(
    'print-command',
    negatable: false,
    help: 'Prints the ffmpeg command without running it.',
  )
  ..addFlag('help', abbr: 'h', negatable: false, help: 'Shows this help.');

/// How to call the command line, followed by its options.
String usage(ArgParser parser) =>
    'Usage: open-video-enhancer [options] <movie>\n\n${parser.usage}';

/// Where the enhanced version of [input] is written when no output is
/// given: next to it, with `_enhanced` before its extension.
///
/// The extension of [input] is kept when its container can hold [codec],
/// otherwise the extension of [codec] is used. A null [codec] stands for
/// the side by side comparison, which is always H.264 in MP4.
String defaultOutputPath(String input, {required VideoCodec? codec}) {
  final original = p.extension(input).toLowerCase();
  final extension = switch (codec) {
    null => '.mp4',
    _ when _containersFor(codec).contains(original) => p.extension(input),
    _ => '.${codec.fileExtension}',
  };
  return '${p.withoutExtension(input)}_enhanced$extension';
}

/// The file extensions of the containers that can hold [codec] and the AAC
/// or PCM sound that goes with it.
Set<String> _containersFor(VideoCodec codec) => switch (codec) {
  .proRes => const {'.mov', '.mkv'},
  .h264 ||
  .hevc ||
  .h264Hardware ||
  .hevcHardware => const {'.mp4', '.m4v', '.mov', '.mkv'},
};

/// Reads settings from the JSON file at [path], which holds either the
/// settings themselves or a saved preset with its name and settings.
EnhanceSettings settingsFromFile(String path) =>
    settingsFromJson(File(path).readAsStringSync(), source: path);

/// Parses settings from [json], see [settingsFromFile].
EnhanceSettings settingsFromJson(String json, {String source = 'The JSON'}) {
  final Object? decoded;
  try {
    decoded = jsonDecode(json);
  } on FormatException catch (error) {
    throw FormatException('$source is not valid JSON: ${error.message}');
  }
  final settings = switch (decoded) {
    {'settings': final Map<String, Object?> settings} => settings,
    final Map<String, Object?> settings => settings,
    _ => throw FormatException('$source does not hold an object of settings.'),
  };
  try {
    return EnhanceSettings.fromJson(settings);
  } on TypeError catch (error) {
    throw FormatException('$source has a setting of the wrong type: $error');
  }
}

/// The settings of the template called [name]: a built-in one, by the name
/// of its medium or its label, or one of the [saved] presets. Null when
/// there is none by that name.
EnhanceSettings? template(
  String name, {
  required Strength strength,
  required bool motionCompensation,
  List<SavedPreset> saved = const [],
}) {
  bool same(String a) => a.trim().toLowerCase() == name.trim().toLowerCase();
  for (final medium in Medium.values) {
    if (same(medium.name) || same(medium.label)) {
      return EnhanceSettings.preset(
        medium,
        strength,
        motionCompensation: motionCompensation,
      );
    }
  }
  for (final preset in saved) {
    if (same(preset.name)) {
      return preset.settings;
    }
  }
  return null;
}

/// A sentence that lists the templates that can be given.
String templateNames(List<SavedPreset> saved) => [
  'Built-in templates: ${Medium.values.map((m) => m.name).join(', ')}.',
  if (saved.isNotEmpty)
    'Saved presets: ${saved.map((s) => '"${s.name}"').join(', ')}.',
].join(' ');

EnhanceSettings _withOverrides(
  EnhanceSettings settings,
  List<String> overrides,
) {
  if (overrides.isEmpty) {
    return settings;
  }
  return EnhanceSettings.fromJson({
    ...settings.toJson(),
    for (final entry in overrides)
      if (entry.split('=') case [final name, final value]) name: _value(value),
  });
}

void _describe(
  VideoAnalysis analysis,
  EnhanceSettings settings,
  FfmpegCommandBuilder builder, {
  required bool motionCompensation,
}) {
  final info = analysis.info;
  final geometry = builder.geometry;
  stdout
    ..writeln(
      'Source: ${info.width}x${info.height}, '
      '${info.frameRate.toStringAsFixed(2)} frames per second, '
      '${info.duration.inSeconds} seconds',
    )
    ..writeln('Detected picture area: ${analysis.crop ?? 'full frame'}')
    ..writeln('Detected interlacing: ${analysis.interlaced}')
    ..writeln(
      'Detected repeated frames: '
      '${analysis.duplicateCycle == null ? 'none' : 'one in ${analysis.duplicateCycle}'}',
    )
    ..writeln(
      'Output: ${geometry.width}x${geometry.height}, '
      '${(builder.recordedFrameRate ?? geometry.frameRate).toStringAsFixed(2)} '
      'frames per second',
    )
    ..writeln('Stabilizer: ${builder.stabilizer.name}')
    ..writeln(
      'Noise removal: ${builder.denoiseMethod.label}'
      '${motionCompensation ? '' : ' (motion compensation is not available)'}',
    )
    ..writeln('Learned upscaling: ${_describeUpscaling(settings, builder)}')
    ..writeln('Format: ${_describeFormat(settings, builder)}')
    ..writeln('Filter: ${_describeLook(settings, builder)}')
    ..writeln('Sound: ${_describeSound(analysis)}');
}

String _describeFormat(EnhanceSettings settings, FfmpegCommandBuilder builder) {
  final codec = builder.encodedCodec;
  if (codec != settings.codec) {
    return '${codec.label} (no hardware encoder works on this computer)';
  }
  return switch (builder.hardwareEncoders[codec]) {
    final family? => '${codec.label}, ${family.encoderFor(codec)}',
    null => codec.label,
  };
}

void _printCommands(FfmpegPlan plan, FfmpegTools tools) {
  if (plan.steps.any((step) => step.capture != null)) {
    stdout.writeln(
      '# Later steps use values that earlier steps measure. '
      'They are shown without them.',
    );
  }
  for (final MapEntry(key: path, value: contents)
      in plan.preparedFiles.entries) {
    stdout.writeln("cat > ${_quote(path)} <<'EOF'\n${contents}EOF");
  }
  String line(ExternalCommand command) => [
    command.executable ?? tools.ffmpeg,
    ...command.arguments,
  ].map(_quote).join(' ');
  for (final step in plan.steps) {
    final main = line(
      ExternalCommand(step.executable ?? tools.ffmpeg, step.arguments),
    );
    if (step.chunks case final chunks?) {
      final chunk = FrameChunk(
        index: 0,
        firstFrame: 0,
        frameCount: chunks.chunkFrames,
        directory: p.join(chunks.directory, 'chunk_0'),
      );
      stdout
        ..writeln(
          '# The raw frames of this pipeline are cut into chunks of '
          '${chunks.chunkFrames} frames in ${chunks.directory}:',
        )
        ..writeln(chunks.source.map(line).join(' | '))
        ..writeln(
          '# For every chunk, the output of the last command feeding the '
          'standard input of the step after:',
        );
      for (final command in chunks.commands(chunk)) {
        stdout.writeln(line(command.command));
      }
      stdout.writeln(main);
    } else {
      stdout.writeln(
        [
          if (step.producer case final producer?) line(producer),
          main,
        ].join(' | '),
      );
    }
  }
}

String _describeUpscaling(
  EnhanceSettings settings,
  FfmpegCommandBuilder builder,
) {
  if (settings.learnedUpscale == 0) {
    return 'off';
  }
  if (builder.upscaler == null) {
    return 'not available on this computer, the ordinary enlargement is used';
  }
  if (!builder.enlarges) {
    return 'no effect, because the output height does not enlarge the picture';
  }
  final estimate = builder.learnedUpscaleEstimate;
  return '${settings.learnedUpscale} percent of ${RealEsrgan.model}, '
      'about ${estimate.inMinutes} minutes ${estimate.inSeconds % 60} seconds '
      'for ${builder.outputFrames} frames';
}

String _describeSound(VideoAnalysis analysis) {
  final sound = analysis.sound;
  if (!analysis.info.hasAudio) {
    return 'none';
  }
  if (sound == null) {
    return 'could not be measured';
  }
  final quiet = sound.quietStretch;
  return [
    'noise floor ${sound.noiseFloor.toStringAsFixed(1)} dBFS',
    if (quiet == null)
      'no quiet stretch'
    else
      'quietest stretch at ${_secondsOf(quiet.start)} seconds for '
          '${_secondsOf(quiet.length)} seconds',
    switch (sound.humFrequency) {
      final frequency? => '$frequency Hz hum',
      null => 'no hum',
    },
  ].join(', ');
}

String _describeLook(EnhanceSettings settings, FfmpegCommandBuilder builder) {
  if (!builder.appliesLook) {
    return 'none';
  }
  final name = settings.look == Look.custom
      ? p.basename(settings.customLut)
      : settings.look.label;
  return '$name at ${settings.lookStrength} percent';
}

/// The percentage in [text], null when there is none.
///
/// Throws a [FormatException] when it is not a whole number from 0 to 100.
int? _strengthPercent(String? text) {
  if (text == null) {
    return null;
  }
  final percent = int.parse(text);
  if (percent < 0 || percent > 100) {
    throw FormatException('$percent is not from 0 to 100.');
  }
  return percent;
}

String _secondsOf(Duration duration) =>
    (duration.inMilliseconds / 1000).toStringAsFixed(2);

void _deletePartial(String path) {
  try {
    File(path).deleteSync();
  } on FileSystemException {
    // Nothing was written.
  }
}

Object? _value(String text) {
  try {
    return jsonDecode(text);
  } on FormatException {
    return text;
  }
}

Duration? _duration(String? seconds) => seconds == null
    ? null
    : Duration(microseconds: (double.parse(seconds) * 1e6).round());

String _quote(String argument) => RegExp(r'^[\w./:=+-]+$').hasMatch(argument)
    ? argument
    : "'${argument.replaceAll("'", r"'\''")}'";
