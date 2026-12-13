import 'dart:io';

import 'package:file_selector/file_selector.dart';

/// The native dialogs the application opens.
class FileDialogs {
  const FileDialogs();

  static const _movieExtensions = [
    'mp4',
    'mov',
    'm4v',
    'avi',
    'mkv',
    'mpg',
    'mpeg',
    'dv',
    'mts',
  ];

  /// The movies the open dialog offers. Linux matches extensions with case
  /// sensitive patterns, so the upper case spelling that cameras often write,
  /// such as MP4 and MTS, is listed as well.
  static final movies = XTypeGroup(
    uniformTypeIdentifiers: const ['public.movie'],
    extensions: [
      for (final extension in _movieExtensions) ...[
        extension,
        extension.toUpperCase(),
      ],
    ],
  );

  /// The 3D LUTs the dialog for the custom filter offers.
  static const luts = XTypeGroup(extensions: ['cube', 'CUBE']);

  /// Asks for a 3D LUT, offered as [label] in the list of file types.
  Future<String?> pickLut({required String label}) async {
    final file = await openFile(acceptedTypeGroups: [_labeled(luts, label)]);
    return file?.path;
  }

  /// Asks for a movie, offered as [label] in the list of file types.
  Future<String?> pickMovie({required String label}) async {
    final file = await openFile(acceptedTypeGroups: [_labeled(movies, label)]);
    return file?.path;
  }

  static XTypeGroup _labeled(XTypeGroup group, String label) => XTypeGroup(
    label: label,
    extensions: group.extensions,
    uniformTypeIdentifiers: group.uniformTypeIdentifiers,
  );

  Future<String?> pickSaveLocation({
    required String suggestedName,
    String? directory,
  }) async {
    final location = await getSaveLocation(
      suggestedName: suggestedName,
      initialDirectory: directory,
    );
    return location?.path;
  }

  Future<String?> pickDirectory() => getDirectoryPath();

  /// Shows [path] in the file manager.
  Future<void> reveal(String path) => switch (Platform.operatingSystem) {
    'macos' => Process.run('open', ['-R', path]),
    'windows' => Process.run('explorer.exe', ['/select,', path]),
    _ => Process.run('xdg-open', [File(path).parent.path]),
  };

  /// Opens [page] in the browser.
  Future<void> openPage(Uri page) => switch (Platform.operatingSystem) {
    'macos' => Process.run('open', ['$page']),
    'windows' => Process.run('rundll32', [
      'url.dll,FileProtocolHandler',
      '$page',
    ]),
    _ => Process.run('xdg-open', ['$page']),
  };
}
