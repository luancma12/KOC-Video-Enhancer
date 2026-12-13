import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:open_video_enhancer/src/app_preferences.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_plan.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_progress.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_runner.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_tools.dart';
import 'package:open_video_enhancer/src/engine/hardware_encoder.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/preset_suggestion.dart';
import 'package:open_video_enhancer/src/engine/sound_analysis.dart';
import 'package:open_video_enhancer/src/engine/video_analyzer.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:open_video_enhancer/src/export_queue.dart';
import 'package:path/path.dart' as p;

/// The same frame of a movie, untouched and enhanced.
class PreviewFrame {
  const PreviewFrame({required this.beforePath, required this.afterPath});

  final String beforePath;
  final String afterPath;
}

/// A short clip that holds the untouched picture in its left half and the
/// enhanced picture in its right half.
class PreviewClip {
  const PreviewClip({
    required this.path,
    required this.aspectRatio,
    this.frames = const [],
  });

  /// How many [frames] are shown per second.
  static const frameRate = 25;

  final String path;

  /// The aspect ratio of one half of the clip.
  final double aspectRatio;

  /// The pictures of the clip in order, played instead of [path] where no
  /// video player is available. Empty when [path] is played.
  final List<String> frames;
}

/// The state of an export.
sealed class ExportState {
  const ExportState();
}

class ExportIdle extends ExportState {
  const ExportIdle();
}

class ExportRunning extends ExportState {
  const ExportRunning(
    this.outputPath,
    this.progress, {
    this.isPaused = false,
    this.remaining,
    this.waiting = 0,
    this.inBackground = false,
  });

  final String outputPath;

  /// Whether the export is of another movie than the one that is open.
  final bool inBackground;
  final EnhanceProgress progress;
  final bool isPaused;

  /// How long the export still takes, null when that is not known.
  final Duration? remaining;

  /// How many exports wait in the queue after this one.
  final int waiting;
}

class ExportFinished extends ExportState {
  const ExportFinished(this.outputPath);

  final String outputPath;
}

/// Holds the state of the application and talks to ffmpeg.
class AppController extends ChangeNotifier {
  AppController({
    required this.workDirectory,
    this._analyzer,
    this._runner,
    this._preferences,
    this.previewDelay = const Duration(milliseconds: 350),
    bool? playsClipsAsFrames,
    DateTime Function()? clock,
  }) : playsClipsAsFrames = playsClipsAsFrames ?? Platform.isLinux,
       _clock = clock ?? DateTime.now {
    if (_runner case final runner?) {
      _checkTools(runner.tools);
    }
    queue.addListener(notifyListeners);
  }

  /// Creates a controller that uses the ffmpeg installation in [tools], or
  /// one that waits for [useTools] when no installation was found.
  factory AppController.withTools(
    FfmpegTools? tools,
    Directory workDirectory, {
    AppPreferences? preferences,
  }) {
    return AppController(
      workDirectory: workDirectory,
      analyzer: tools == null ? null : VideoAnalyzer(tools),
      runner: tools == null ? null : FfmpegRunner(tools),
      preferences: preferences,
    );
  }

  static const clipLength = Duration(seconds: 5);

  /// The length of a preview clip with learned upscaling, which takes about
  /// as long to render as the plain clip takes to play.
  static const upscaledClipLength = Duration(seconds: 2);

  /// Where preview pictures and clips are written.
  final Directory workDirectory;

  /// How long the settings have to stay unchanged before a new preview is
  /// rendered.
  final Duration previewDelay;

  /// Whether preview clips are turned into pictures, for platforms where no
  /// video player is available.
  final bool playsClipsAsFrames;

  VideoAnalyzer? _analyzer;
  FfmpegRunner? _runner;

  /// Where the saved presets are kept, which is only in memory when null.
  final AppPreferences? _preferences;
  bool? _motionCompensation;
  Future<void>? _motionCompensationCheck;
  bool? _learnedUpscaling;
  Map<VideoCodec, HardwareEncoder>? _hardwareEncoders;

  String? _sourcePath;
  VideoAnalysis? _analysis;
  var _isAnalyzing = false;
  SoundAnalysis? _sound;
  var _isMeasuringSound = false;
  Future<void>? _soundMeasurement;

  /// The sound of the open movie once it is measured.
  Future<SoundAnalysis?> _measuredSound = Future.value();
  AppError? _error;

  var _settings = const EnhanceSettings();

  /// What the settings were before each change that can be undone, the
  /// latest last, and what they were before each change that was undone.
  final _undoHistory = <_SettingsState>[];
  final _redoHistory = <_SettingsState>[];

  /// The settings that the last change touched and when, so that the many
  /// small changes of dragging a slider are undone together.
  Set<String> _lastChangedSettings = const {};
  DateTime? _lastChangeTime;
  final DateTime Function() _clock;

  /// How many changes can be undone.
  static const historyLength = 100;

  /// How soon a change of the same settings as the one before has to follow
  /// it to be undone together with it.
  static const changeMergeTime = Duration(seconds: 1);
  Medium? _medium;
  var _strength = Strength.balanced;
  SavedPreset? _savedPreset;
  PresetSuggestion? _suggestion;
  late var _savedPresets = _preferences?.presets ?? const <SavedPreset>[];
  var _range = const TimeRange();
  var _position = Duration.zero;

  PreviewFrame? _frame;
  var _isRenderingFrame = false;
  var _frameGeneration = 0;
  FfmpegRun? _frameRun;
  Timer? _previewTimer;

  PreviewClip? _clip;
  EnhanceProgress? _clipProgress;
  var _clipGeneration = 0;
  FfmpegRun? _clipRun;

  /// The exports, written one after the other.
  late final queue = ExportQueue(
    runner: () => _runner,
    onFailed: (export, error) {
      _error = AppError(
        AppErrorKind.exportFailed,
        file: p.basename(export.outputPath),
        detail: '$error',
      );
    },
  );

  bool get hasTools => _analyzer != null && _runner != null;

  /// The stabilizer the installed ffmpeg offers.
  Stabilizer get stabilizer => switch (_runner) {
    final runner? => Stabilizer.available(runner.tools.filters),
    null => Stabilizer.deshake,
  };

  /// Whether motion compensated noise removal is available, null while
  /// that is being found out.
  bool? get motionCompensation => _motionCompensation;

  /// Whether Real-ESRGAN runs on this computer, null while that is being
  /// found out.
  bool? get learnedUpscaling => _learnedUpscaling;

  /// The encoder family that encodes each hardware codec on this computer,
  /// null while that is being found out.
  Map<VideoCodec, HardwareEncoder>? get hardwareEncoders => _hardwareEncoders;

  /// Whether Real-ESRGAN comes with the tools in use.
  bool get hasUpscaler => _runner?.tools.upscaler != null;

  /// How long a preview clip is with the current settings.
  Duration get previewClipLength =>
      builder?.upscalesLearned ?? false ? upscaledClipLength : clipLength;

  String? get sourcePath => _sourcePath;

  VideoAnalysis? get analysis => _analysis;

  bool get isAnalyzing => _isAnalyzing;

  /// Whether the sound of the movie is still being measured. The movie can
  /// be previewed meanwhile, and clips and exports wait for the measurement.
  bool get isMeasuringSound => _isMeasuringSound;

  /// The problem to show until it is dismissed.
  AppError? get error => _error;

  /// [error] in English.
  String? get errorMessage => _error?.message;

  EnhanceSettings get settings => _settings;

  /// Whether a change of the settings can be undone.
  bool get canUndo => _undoHistory.isNotEmpty;

  /// Whether an undone change of the settings can be made again.
  bool get canRedo => _redoHistory.isNotEmpty;

  /// The medium whose built-in preset was applied last, null when a saved
  /// preset was applied after it.
  Medium? get medium => _medium;

  Strength get strength => _strength;

  /// The built-in preset that fits the open movie best, null while no movie
  /// is open.
  PresetSuggestion? get suggestion => _suggestion;

  /// The presets the user saved.
  List<SavedPreset> get savedPresets => List.unmodifiable(_savedPresets);

  /// The saved preset that was applied last, null when a built-in preset was
  /// applied after it.
  SavedPreset? get savedPreset => _savedPreset;

  /// Whether the settings were changed after a preset was applied.
  bool get isCustomized => switch (_presetSettings) {
    final preset? => _settings != _withOutputOf(_settings, preset),
    null => true,
  };

  /// Whether the settings can be saved as a preset, which they can once
  /// they differ from the preset or a built-in preset has a filter.
  bool get canSavePreset =>
      isCustomized || (_savedPreset == null && _settings.look != Look.none);

  /// The settings of the preset that was applied last, as they are applied.
  EnhanceSettings? get _presetSettings {
    if (_savedPreset case final saved?) {
      return _withLutOf(_settings, saved.settings);
    }
    if (_medium case final medium?) {
      return _withLookOf(_settings, _preset(medium, _strength));
    }
    return null;
  }

  TimeRange get range => _range;

  Duration get position => _position;

  PreviewFrame? get frame => _frame;

  bool get isRenderingFrame => _isRenderingFrame;

  PreviewClip? get clip => _clip;

  /// The progress of the clip that is being rendered, null when none is.
  EnhanceProgress? get clipProgress => _clipProgress;

  /// The export that is being written, or the one that ended last.
  ExportState get export {
    if (queue.current case final current?) {
      return ExportRunning(
        current.outputPath,
        current.progress,
        isPaused: current.status == ExportStatus.paused,
        remaining: current.remaining,
        waiting: queue.waiting.length,
        inBackground: current.sourcePath != _sourcePath,
      );
    }
    if (queue.lastFinished case final finished?) {
      return ExportFinished(finished.outputPath);
    }
    return const ExportIdle();
  }

  /// Whether a new export waits in the queue rather than starting at once.
  bool get exportsToQueue => queue.isBusy;

  /// The command builder for the current movie and settings.
  FfmpegCommandBuilder? get builder {
    final analysis = _analysis;
    if (analysis == null) {
      return null;
    }
    return FfmpegCommandBuilder(
      analysis: analysis,
      settings: _settings,
      range: _range,
      stabilizer: stabilizer,
      vspipe: _motionCompensation ?? false ? _runner?.tools.vspipe : null,
      upscaler: _learnedUpscaling ?? false ? _runner?.tools.upscaler : null,
      hardwareEncoders: _hardwareEncoders ?? const {},
      temporaryDirectory: workDirectory.path,
    );
  }

  void useTools(FfmpegTools tools) {
    _analyzer = VideoAnalyzer(tools);
    _runner = FfmpegRunner(tools);
    _checkTools(tools);
    notifyListeners();
  }

  void _checkTools(FfmpegTools tools) {
    _checkMotionCompensation(tools);
    _checkLearnedUpscaling(tools);
    _checkHardwareEncoders(tools);
  }

  void _checkHardwareEncoders(FfmpegTools tools) {
    _hardwareEncoders = tools.knownHardwareEncoders;
    if (_hardwareEncoders != null) {
      return;
    }
    unawaited(
      tools.hardwareEncoders.then((encoders) {
        if (_runner?.tools != tools) {
          return;
        }
        _hardwareEncoders = encoders;
        notifyListeners();
      }),
    );
  }

  void _checkLearnedUpscaling(FfmpegTools tools) {
    _learnedUpscaling = tools.knownLearnedUpscaling;
    if (_learnedUpscaling != null) {
      return;
    }
    unawaited(
      tools.learnedUpscaling.then((available) {
        if (_runner?.tools != tools) {
          return;
        }
        _learnedUpscaling = available;
        if (available && _settings.learnedUpscale > 0) {
          closeClip();
          _schedulePreview();
        }
        notifyListeners();
      }),
    );
  }

  void _checkMotionCompensation(FfmpegTools tools) {
    _motionCompensation = tools.knownMotionCompensation;
    if (_motionCompensation != null) {
      _motionCompensationCheck = null;
      return;
    }
    _motionCompensationCheck = tools.motionCompensation.then((available) {
      if (_runner?.tools != tools) {
        return;
      }
      _motionCompensation = available;
      notifyListeners();
    });
  }

  EnhanceSettings _preset(Medium medium, Strength strength) =>
      EnhanceSettings.preset(
        medium,
        strength,
        motionCompensation: _motionCompensation ?? false,
      );

  Future<void> openVideo(String path) async {
    final analyzer = _analyzer;
    if (analyzer == null) {
      return;
    }
    _stopPreviews();
    _sourcePath = path;
    _analysis = null;
    _sound = null;
    _suggestion = null;
    _isMeasuringSound = false;
    _soundMeasurement = null;
    _measuredSound = Future.value();
    _frame = null;
    _range = const TimeRange();
    _error = null;
    _isAnalyzing = true;
    notifyListeners();
    try {
      final info = await analyzer.probe(path);
      if (_sourcePath != path) {
        return;
      }
      _measureSound(analyzer, info);
      final analysis = (await analyzer.analyzePictures(info)).withSound(_sound);
      if (_sourcePath != path) {
        return;
      }
      await _motionCompensationCheck;
      if (_sourcePath != path) {
        return;
      }
      final suggestion = PresetSuggestion.forMovie(analysis);
      _analysis = analysis;
      _suggestion = suggestion;
      _position = info.duration * 0.1;
      final before = _state;
      if (_savedPreset == null) {
        _medium = suggestion.medium;
      }
      final settings = _withOutputOf(_settings, _presetSettings!);
      if (settings != _settings || before.medium != _medium) {
        _remember(before, settings, merges: false);
      }
      _settings = settings;
      _isAnalyzing = false;
      notifyListeners();
      _schedulePreview(immediately: true);
    } on Exception catch (error) {
      if (_sourcePath != path) {
        return;
      }
      _sourcePath = null;
      _isAnalyzing = false;
      _isMeasuringSound = false;
      _error = AppError(
        AppErrorKind.open,
        file: p.basename(path),
        detail: '$error',
      );
      notifyListeners();
    }
  }

  /// Applies the preset for [medium] and [strength]. The output format and
  /// the filter are not part of a built-in preset and stay as they are.
  void selectPreset(Medium medium, Strength strength) {
    final before = _state;
    _medium = medium;
    _strength = strength;
    _savedPreset = null;
    _changeSettings(_withOutputOf(_settings, _presetSettings!), before);
  }

  /// Applies [preset], which keeps the output format as it is.
  void selectSavedPreset(SavedPreset preset) {
    final before = _state;
    _savedPreset = preset;
    _medium = null;
    _changeSettings(_withOutputOf(_settings, _presetSettings!), before);
  }

  /// Applies the filter [look]. [Look.custom] applies the `.cube` file that
  /// was chosen last.
  void selectLook(Look look) => updateSettings(_settings.copyWith(look: look));

  /// Applies the 3D LUT in the `.cube` file at [path] as the filter. The
  /// file is kept until the app is closed, but not remembered for the next
  /// launch. A file that holds no 3D LUT is
  /// reported instead. It is read in the background, as a large LUT takes a
  /// moment.
  Future<void> useCustomLut(String path) async {
    try {
      await Isolate.run(() {
        CubeLut.read(path);
      });
    } on Exception catch (error) {
      _error = AppError(
        AppErrorKind.lut,
        file: p.basename(path),
        detail: error is FormatException ? error.message : '$error',
      );
      notifyListeners();
      return;
    }
    updateSettings(_settings.copyWith(look: Look.custom, customLut: path));
  }

  /// Applies the preset that was applied last again, which drops the
  /// changes made by hand since.
  void revertToPreset() {
    if (_presetSettings case final preset?) {
      updateSettings(_withOutputOf(_settings, preset));
    }
  }

  /// Whether [name] belongs to a built-in preset, which can not be
  /// overwritten.
  static bool isBuiltInPresetName(String name) =>
      Medium.values.any((medium) => _sameName(medium.label, name));

  /// The saved preset called [name], null when there is none.
  SavedPreset? savedPresetNamed(String name) =>
      _savedPresets.where((preset) => _sameName(preset.name, name)).firstOrNull;

  /// Saves the current settings, apart from the output format, as a preset
  /// called [name] and applies it. A saved preset with the same name is
  /// overwritten.
  ///
  /// Throws an [ArgumentError] when [name] is empty or belongs to a built-in
  /// preset.
  SavedPreset savePreset(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty || isBuiltInPresetName(trimmed)) {
      throw ArgumentError.value(name, 'name', 'is empty or built in');
    }
    final preset = SavedPreset(
      trimmed,
      _withOutputOf(
        const EnhanceSettings(),
        _settings,
      ).copyWith(customLut: _settings.look == Look.custom ? null : ''),
    );
    final existing = savedPresetNamed(trimmed);
    _storeSavedPresets([
      for (final saved in _savedPresets) saved == existing ? preset : saved,
      if (existing == null) preset,
    ]);
    _savedPreset = preset;
    _medium = null;
    notifyListeners();
    return preset;
  }

  /// Removes the saved [preset]. The settings stay as they are.
  void deleteSavedPreset(SavedPreset preset) {
    _storeSavedPresets([
      for (final saved in _savedPresets)
        if (!_sameName(saved.name, preset.name)) saved,
    ]);
    if (_savedPreset case final selected?
        when _sameName(selected.name, preset.name)) {
      _savedPreset = null;
    }
    notifyListeners();
  }

  void _storeSavedPresets(List<SavedPreset> presets) {
    _savedPresets = presets;
    _preferences?.presets = presets;
  }

  static bool _sameName(String a, String b) =>
      a.trim().toLowerCase() == b.trim().toLowerCase();

  void updateSettings(EnhanceSettings settings) =>
      _changeSettings(settings, _state);

  /// Undoes the last change of the settings, including the preset that it
  /// applied.
  void undo() {
    if (_undoHistory.isEmpty) {
      return;
    }
    _redoHistory.add(_state);
    _restore(_undoHistory.removeLast());
  }

  /// Makes the last undone change of the settings again.
  void redo() {
    if (_redoHistory.isEmpty) {
      return;
    }
    _undoHistory.add(_state);
    _restore(_redoHistory.removeLast());
  }

  _SettingsState get _state => (
    settings: _settings,
    medium: _medium,
    strength: _strength,
    savedPreset: _savedPreset,
  );

  /// Applies [settings] as a change that can be undone back to [before],
  /// which also holds the preset that was chosen before the change.
  void _changeSettings(EnhanceSettings settings, _SettingsState before) {
    final changesPreset =
        before.medium != _medium ||
        before.strength != _strength ||
        before.savedPreset != _savedPreset;
    if (settings == _settings && !changesPreset) {
      return;
    }
    _remember(before, settings, merges: !changesPreset);
    _applySettings(settings);
  }

  /// Puts [before] on the undo history, unless the change to [settings]
  /// continues the change before it: the same settings changed again soon
  /// after, as while a slider is dragged.
  void _remember(
    _SettingsState before,
    EnhanceSettings settings, {
    required bool merges,
  }) {
    final now = _clock();
    final changed = _changedSettings(before.settings, settings);
    final continues =
        merges &&
        _undoHistory.isNotEmpty &&
        _redoHistory.isEmpty &&
        changed.isNotEmpty &&
        _lastChangeTime != null &&
        now.difference(_lastChangeTime!) < changeMergeTime &&
        changed.length == _lastChangedSettings.length &&
        changed.containsAll(_lastChangedSettings);
    if (!continues) {
      _undoHistory.add(before);
      if (_undoHistory.length > historyLength) {
        _undoHistory.removeAt(0);
      }
    }
    _redoHistory.clear();
    _lastChangedSettings = merges ? changed : const {};
    _lastChangeTime = now;
  }

  static Set<String> _changedSettings(EnhanceSettings a, EnhanceSettings b) {
    final before = a.toJson();
    return {
      for (final MapEntry(:key, :value) in b.toJson().entries)
        if (before[key] != value) key,
    };
  }

  void _restore(_SettingsState state) {
    _medium = state.medium;
    _strength = state.strength;
    // A saved preset that was deleted since is no longer chosen.
    _savedPreset = switch (state.savedPreset) {
      final preset? => savedPresetNamed(preset.name),
      null => null,
    };
    _lastChangedSettings = const {};
    _lastChangeTime = null;
    _applySettings(state.settings);
  }

  void _applySettings(EnhanceSettings settings) {
    EnhanceSettings picture(EnhanceSettings settings) => _withSoundOf(
      const EnhanceSettings(),
      _withOutputOf(const EnhanceSettings(), settings),
    );
    final changesPicture = picture(settings) != picture(_settings);
    final changesSound = _withSoundOf(settings, _settings) != _settings;
    _settings = settings;
    if (changesPicture || changesSound) {
      closeClip();
    }
    if (changesPicture) {
      _schedulePreview();
    }
    notifyListeners();
  }

  void seek(Duration position) {
    if (position == _position) {
      return;
    }
    _position = position;
    closeClip();
    _schedulePreview();
    notifyListeners();
  }

  /// Limits the export to [range] and measures the picture again inside it,
  /// because the borders of a tape can differ from recording to recording.
  Future<void> setRange(TimeRange range) async {
    final analyzer = _analyzer;
    final path = _sourcePath;
    if (range == _range || analyzer == null || path == null) {
      return;
    }
    _range = range;
    closeClip();
    notifyListeners();
    try {
      final analysis = await analyzer.analyze(path, range: range);
      if (_sourcePath != path || _range != range) {
        return;
      }
      _analysis = analysis.withSound(_sound);
      notifyListeners();
      _schedulePreview(immediately: true);
    } on Exception catch (error) {
      _error = AppError(AppErrorKind.measure, detail: '$error');
      notifyListeners();
    }
  }

  /// Renders a few seconds from the current position as a moving preview.
  Future<void> renderClip() async {
    final runner = _runner;
    final duration = _analysis?.info.duration;
    if (duration == null || runner == null) {
      return;
    }
    closeClip();
    final generation = _clipGeneration;
    final path = p.join(workDirectory.path, 'clip_$generation.mp4');
    final remaining = duration - _position;
    final clipLength = previewClipLength;
    final length = remaining < clipLength ? remaining : clipLength;
    _clipProgress = EnhanceProgress(
      position: Duration.zero,
      total: length,
      label: _isMeasuringSound ? soundMeasurementLabel : null,
    );
    notifyListeners();
    await _soundMeasurement;
    final builder = this.builder;
    if (generation != _clipGeneration || builder == null) {
      return;
    }
    final framesDirectory = p.join(
      workDirectory.path,
      'clip_${generation}_frames',
    );
    try {
      final plan = builder.previewClipPlan(
        position: _position,
        length: length,
        outputPath: path,
      );
      if (playsClipsAsFrames) {
        Directory(framesDirectory).createSync(recursive: true);
      }
      final run = await runner.run(
        playsClipsAsFrames
            ? plan.followedBy(_framesStep(path, framesDirectory, length))
            : plan,
      );
      if (generation == _clipGeneration) {
        _clipRun = run;
      } else {
        run.cancel();
      }
      final updates = run.progress.listen((progress) {
        if (generation == _clipGeneration) {
          _clipProgress = progress;
          notifyListeners();
        }
      });
      try {
        await run.done;
      } finally {
        await updates.cancel();
      }
      if (generation != _clipGeneration) {
        _deleteDirectory(framesDirectory);
        return;
      }
      final geometry = builder.geometry;
      _clip = PreviewClip(
        path: path,
        aspectRatio: geometry.width / geometry.height,
        frames: playsClipsAsFrames ? _framesIn(framesDirectory) : const [],
      );
    } on FfmpegCancelledException {
      _deleteDirectory(framesDirectory);
      return;
    } on Exception catch (error) {
      _deleteDirectory(framesDirectory);
      if (generation == _clipGeneration) {
        _error = AppError(AppErrorKind.previewClip, detail: '$error');
      }
    }
    if (generation == _clipGeneration) {
      _clipProgress = null;
      notifyListeners();
    }
  }

  /// Returns from the moving preview to the still preview.
  void closeClip() {
    _clipGeneration++;
    _clipRun?.cancel();
    _clipRun = null;
    final clip = _clip;
    if (clip == null && _clipProgress == null) {
      return;
    }
    _clip = null;
    _clipProgress = null;
    if (clip != null) {
      _delete(clip.path);
      if (clip.frames.firstOrNull case final frame?) {
        _deleteDirectory(p.dirname(frame));
      }
    }
    notifyListeners();
  }

  static FfmpegStep _framesStep(
    String clipPath,
    String directory,
    Duration length,
  ) => FfmpegStep(
    label: 'Preparing the clip',
    duration: length,
    weight: 0.1,
    arguments: [
      '-hide_banner',
      '-y',
      '-i',
      clipPath,
      '-vf',
      'fps=${PreviewClip.frameRate}',
      '-q:v',
      '3',
      '-progress',
      'pipe:1',
      '-nostats',
      p.join(directory, '%05d.jpg'),
    ],
  );

  static List<String> _framesIn(String directory) {
    final folder = Directory(directory);
    if (!folder.existsSync()) {
      return const [];
    }
    return [
      for (final entry in folder.listSync())
        if (entry is File && entry.path.endsWith('.jpg')) entry.path,
    ]..sort();
  }

  /// Adds an export of the open movie with the current settings to
  /// [outputPath] to the queue. Completes once the export has ended or was
  /// removed from the queue.
  Future<void> exportTo(String outputPath) async {
    final current = builder;
    final source = _sourcePath;
    final tools = _runner?.tools;
    if (current == null || source == null || tools == null) {
      return;
    }
    if (p.equals(outputPath, current.analysis.info.path)) {
      _error = const AppError(AppErrorKind.overwriteOriginal);
      notifyListeners();
      return;
    }
    if (queue.writesTo(outputPath)) {
      _error = AppError(
        AppErrorKind.queueCollision,
        file: p.basename(outputPath),
      );
      notifyListeners();
      return;
    }
    _error = null;
    final sound = _measuredSound;
    final export = queue.add(
      sourcePath: source,
      outputPath: outputPath,
      total: current.outputDuration,
      waitingLabel: _isMeasuringSound ? soundMeasurementLabel : null,
      plan: () async {
        final analysis = current.analysis.withSound(await sound);
        return FfmpegCommandBuilder(
          analysis: analysis,
          settings: current.settings,
          range: current.range,
          stabilizer: current.stabilizer,
          vspipe: current.vspipe,
          upscaler: current.upscaler,
          // An export that starts while the hardware encoders are still
          // being probed waits for them rather than encoding in software.
          hardwareEncoders: HardwareEncoder.encodes(current.settings.codec)
              ? await tools.hardwareEncoders
              : current.hardwareEncoders,
          temporaryDirectory: current.temporaryDirectory,
        ).exportPlan(outputPath);
      },
    );
    await export.done;
  }

  /// What a clip or an export waits for while the sound is measured.
  static const soundMeasurementLabel = 'Measuring the sound';

  /// Stops the export that is being written and removes it from the queue.
  void cancelExport() {
    if (queue.current case final current?) {
      queue.remove(current);
    }
  }

  void pauseExport() => queue.pause();

  void resumeExport() => queue.resume();

  void dismissExport() => queue.dismissLastFinished();

  void dismissError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _stopPreviews();
    queue
      ..removeListener(notifyListeners)
      ..dispose();
    super.dispose();
  }

  void _stopPreviews() {
    _previewTimer?.cancel();
    _frameGeneration++;
    _frameRun?.cancel();
    _frameRun = null;
    _isRenderingFrame = false;
    _clipGeneration++;
    _clipRun?.cancel();
    _clipRun = null;
    _clip = null;
    _clipProgress = null;
  }

  void _schedulePreview({bool immediately = false}) {
    _previewTimer?.cancel();
    if (_analysis == null) {
      return;
    }
    _previewTimer = Timer(
      immediately ? Duration.zero : previewDelay,
      _renderFrame,
    );
  }

  Future<void> _renderFrame() async {
    final builder = this.builder;
    final runner = _runner;
    if (builder == null || runner == null) {
      return;
    }
    final generation = ++_frameGeneration;
    _frameRun?.cancel();
    _frameRun = null;
    _isRenderingFrame = true;
    notifyListeners();
    final next = PreviewFrame(
      beforePath: p.join(workDirectory.path, 'before_$generation.png'),
      afterPath: p.join(workDirectory.path, 'after_$generation.png'),
    );
    try {
      final run = await runner.run(
        builder.previewFramePlan(
          position: _position,
          beforePath: next.beforePath,
          afterPath: next.afterPath,
        ),
      );
      if (generation == _frameGeneration) {
        _frameRun = run;
      } else {
        run.cancel();
      }
      await run.done;
      if (generation != _frameGeneration) {
        return;
      }
      final previous = _frame;
      _frame = next;
      if (previous != null) {
        _delete(previous.beforePath);
        _delete(previous.afterPath);
      }
    } on FfmpegCancelledException {
      _delete(next.beforePath);
      _delete(next.afterPath);
      return;
    } on Exception catch (error) {
      if (generation == _frameGeneration) {
        _error = AppError(AppErrorKind.preview, detail: '$error');
      }
    }
    if (generation == _frameGeneration) {
      _isRenderingFrame = false;
      notifyListeners();
    }
  }

  /// Measures the sound of the movie described by [info] in the background
  /// and adds the result to the analysis when it arrives.
  void _measureSound(VideoAnalyzer analyzer, VideoInfo info) {
    if (!info.hasAudio) {
      return;
    }
    _isMeasuringSound = true;
    final measured = _measuredSound = () async {
      try {
        return await analyzer.measureSound(info);
      } on Exception {
        return null;
      }
    }();
    _soundMeasurement = () async {
      final sound = await measured;
      if (_sourcePath != info.path) {
        return;
      }
      _sound = sound;
      _isMeasuringSound = false;
      _analysis = _analysis?.withSound(sound);
      notifyListeners();
    }();
  }

  /// Returns [settings] with the sound settings taken from [current].
  static EnhanceSettings _withSoundOf(
    EnhanceSettings current,
    EnhanceSettings settings,
  ) {
    return settings.copyWith(
      removeRumble: current.removeRumble,
      mainsHum: current.mainsHum,
      hissReduction: current.hissReduction,
      removeLineWhistle: current.removeLineWhistle,
      quietPauses: current.quietPauses,
      loudness: current.loudness,
    );
  }

  /// Returns [settings] with the filter taken from [current].
  static EnhanceSettings _withLookOf(
    EnhanceSettings current,
    EnhanceSettings settings,
  ) {
    return settings.copyWith(
      look: current.look,
      lookStrength: current.lookStrength,
      customLut: current.customLut,
    );
  }

  /// Returns [settings] with the `.cube` file taken from [current], unless
  /// [settings] applies a file of its own, so that a preset does not bring
  /// back a file that was chosen before it.
  static EnhanceSettings _withLutOf(
    EnhanceSettings current,
    EnhanceSettings settings,
  ) {
    return settings.look == Look.custom && settings.customLut.isNotEmpty
        ? settings
        : settings.copyWith(customLut: current.customLut);
  }

  /// Returns [settings] with the output format taken from [current].
  static EnhanceSettings _withOutputOf(
    EnhanceSettings current,
    EnhanceSettings settings,
  ) {
    return settings.copyWith(
      codec: current.codec,
      quality: current.quality,
      speed: current.speed,
    );
  }

  static void _deleteDirectory(String path) {
    final directory = Directory(path);
    if (directory.existsSync()) {
      directory.deleteSync(recursive: true);
    }
  }

  static void _delete(String path) {
    final file = File(path);
    if (file.existsSync()) {
      file.deleteSync();
    }
  }
}

/// What went wrong, as the window shows it.
enum AppErrorKind {
  exportFailed,
  open,
  lut,
  measure,
  previewClip,
  preview,
  overwriteOriginal,
  queueCollision,
}

/// A problem to show to the user: what went wrong, the name of the [file] it
/// went wrong with, and the [detail] that the tools gave, which stays in
/// English.
class AppError {
  const AppError(this.kind, {this.file = '', this.detail});

  final AppErrorKind kind;
  final String file;
  final String? detail;

  /// The problem in English.
  String get message {
    final summary = switch (kind) {
      AppErrorKind.exportFailed => 'The export of $file failed.',
      AppErrorKind.open => 'Could not open $file.',
      AppErrorKind.lut => 'Could not use $file as a filter.',
      AppErrorKind.measure => 'Could not measure the selected part.',
      AppErrorKind.previewClip => 'Could not render the preview clip.',
      AppErrorKind.preview => 'Could not render the preview.',
      AppErrorKind.overwriteOriginal =>
        'Choose another name. The original movie is never overwritten.',
      AppErrorKind.queueCollision =>
        'Another export in the queue already writes to $file. Choose '
            'another name.',
    };
    return [summary, ?detail].join('\n');
  }
}

/// The settings and the preset they came from, as kept for undo.
typedef _SettingsState = ({
  EnhanceSettings settings,
  Medium? medium,
  Strength strength,
  SavedPreset? savedPreset,
});
