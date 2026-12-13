import 'dart:convert';
import 'dart:io';

import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:path/path.dart' as p;

/// The few choices that are remembered between launches.
class AppPreferences {
  AppPreferences(this._file);

  /// The preferences in the settings directory of the user.
  factory AppPreferences.standard() =>
      AppPreferences(File(p.join(directoryFor(), 'preferences.json')));

  /// The directory the preferences are kept in on [operatingSystem]: the
  /// application support directory on macOS, the roaming application data
  /// on Windows and the XDG configuration directory elsewhere.
  static String directoryFor({
    String? operatingSystem,
    Map<String, String>? environment,
  }) {
    final variables = environment ?? Platform.environment;
    final fallback = Directory.systemTemp.path;
    String home() => variables['HOME'] ?? fallback;
    return switch (operatingSystem ?? Platform.operatingSystem) {
      'macos' => p.join(
        home(),
        'Library',
        'Application Support',
        'Open Video Enhancer',
      ),
      'windows' => p.windows.join(
        variables['APPDATA'] ?? fallback,
        'Open Video Enhancer',
      ),
      _ => p.join(switch (variables['XDG_CONFIG_HOME']) {
        final String config when config.isNotEmpty => config,
        _ => p.join(home(), '.config'),
      }, 'open-video-enhancer'),
    };
  }

  static const _ffmpegDirectoryKey = 'ffmpegDirectory';
  static const _presetsKey = 'presets';
  static const _languageKey = 'language';

  final File _file;

  /// The directory the user picked as the location of ffmpeg.
  String? get ffmpegDirectory => _read()[_ffmpegDirectoryKey] as String?;

  set ffmpegDirectory(String? directory) =>
      _write(_ffmpegDirectoryKey, directory);

  /// The language code of the language the user picked for the window,
  /// null to follow the language of the system.
  String? get language => _read()[_languageKey] as String?;

  set language(String? language) => _write(_languageKey, language);

  /// The presets the user saved, in the order they were first saved.
  List<SavedPreset> get presets {
    final presets = _read()[_presetsKey];
    if (presets is! List) {
      return const [];
    }
    return [
      for (final preset in presets.whereType<Map<String, Object?>>())
        if (preset case {'name': String(), 'settings': Map()})
          SavedPreset.fromJson(preset),
    ];
  }

  set presets(List<SavedPreset> presets) =>
      _write(_presetsKey, [for (final preset in presets) preset.toJson()]);

  void _write(String key, Object? value) {
    _file.parent.createSync(recursive: true);
    _file.writeAsStringSync(jsonEncode({..._read(), key: value}));
  }

  Map<String, Object?> _read() {
    if (!_file.existsSync()) {
      return const {};
    }
    try {
      return jsonDecode(_file.readAsStringSync()) as Map<String, Object?>;
    } on FormatException {
      return const {};
    }
  }
}
