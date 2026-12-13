import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/app_preferences.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_tools.dart';
import 'package:open_video_enhancer/src/file_dialogs.dart';
import 'package:open_video_enhancer/src/ui/about.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:open_video_enhancer/src/ui/preview_pane.dart';
import 'package:open_video_enhancer/src/ui/queue_view.dart';
import 'package:open_video_enhancer/src/ui/settings_panel.dart';
import 'package:open_video_enhancer/src/ui/start_views.dart';
import 'package:open_video_enhancer/src/ui/status_bars.dart';
import 'package:open_video_enhancer/src/ui/timeline_bar.dart';
import 'package:open_video_enhancer/src/ui/top_bar.dart';
import 'package:open_video_enhancer/src/ui/update_bar.dart';
import 'package:open_video_enhancer/src/update_check.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;

/// The single window of the application.
class HomePage extends StatefulWidget {
  const HomePage({
    required this.controller,
    required this.dialogs,
    required this.preferences,
    this.updateChecker,
    this.language,
    this.onLanguageChanged,
    this.version = _packageVersion,
    super.key,
  });

  final AppController controller;
  final FileDialogs dialogs;
  final AppPreferences preferences;
  final UpdateChecker? updateChecker;

  /// The language picked for the window, null when it follows the system.
  final String? language;

  /// Picks the language of the window, null to follow the system.
  final ValueChanged<String?>? onLanguageChanged;

  /// The version of the application that the about dialog shows.
  final Future<String> Function() version;

  static Future<String> _packageVersion() async =>
      (await PackageInfo.fromPlatform()).version;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AppController get controller => widget.controller;

  FileDialogs get dialogs => widget.dialogs;

  AppPreferences get preferences => widget.preferences;

  /// Whether the queue is shown instead of the open movie.
  var _showsQueue = false;

  Future<void> _about(BuildContext context) async {
    final version = await widget.version();
    if (context.mounted) {
      showAbout(context, version: version, onOpenPage: dialogs.openPage);
    }
  }

  Future<void> _open() async {
    final path = await dialogs.pickMovie(label: context.l10n.fileTypeMovies);
    if (path != null) {
      await _openVideo(path);
    }
  }

  Future<void> _openVideo(String path) async {
    if (_showsQueue) {
      setState(() => _showsQueue = false);
    }
    await controller.openVideo(path);
  }

  Future<void> _export() async {
    final source = controller.sourcePath;
    if (source == null) {
      return;
    }
    final extension = controller.settings.codec.fileExtension;
    final path = await dialogs.pickSaveLocation(
      suggestedName:
          '${context.l10n.exportFileName(p.basenameWithoutExtension(source))}'
          '.$extension',
      directory: p.dirname(source),
    );
    if (path != null) {
      await controller.exportTo(
        p.extension(path).isEmpty ? '$path.$extension' : path,
      );
    }
  }

  void _locateTools({String? directory}) {
    final tools = FfmpegTools.locate(preferredDirectory: directory);
    if (tools != null) {
      if (directory != null) {
        preferences.ffmpegDirectory = directory;
      }
      controller.useTools(tools);
    }
  }

  Future<void> _chooseToolsDirectory() async {
    final directory = await dialogs.pickDirectory();
    if (directory != null) {
      _locateTools(directory: directory);
    }
  }

  /// Ctrl+Z and Ctrl+Shift+Z or Ctrl+Y undo and redo a change of the
  /// settings, with Cmd instead of Ctrl on macOS.
  Map<ShortcutActivator, VoidCallback> get _undoShortcuts {
    final mac = defaultTargetPlatform == TargetPlatform.macOS;
    return {
      SingleActivator(LogicalKeyboardKey.keyZ, control: !mac, meta: mac):
          controller.undo,
      SingleActivator(
        LogicalKeyboardKey.keyZ,
        control: !mac,
        meta: mac,
        shift: true,
      ): controller.redo,
      if (!mac)
        const SingleActivator(LogicalKeyboardKey.keyY, control: true):
            controller.redo,
    };
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final error = controller.error;
        final queue = controller.queue;
        final hasQueue = queue.items.isNotEmpty;
        final showsQueue = _showsQueue && hasQueue;
        final pending = queue.items
            .where((item) => !item.status.isFinished)
            .length;
        return CallbackShortcuts(
          bindings: _undoShortcuts,
          child: Focus(
            autofocus: true,
            child: Scaffold(
              body: DropTarget(
                enable: controller.hasTools,
                onDragDone: (details) {
                  if (details.files.firstOrNull case final file?) {
                    _openVideo(file.path);
                  }
                },
                child: Column(
                  children: [
                    TopBar(
                      controller: controller,
                      onOpen: _open,
                      onExport: _export,
                      onAbout: () => _about(context),
                      language: widget.language,
                      onLanguageChanged: (language) =>
                          widget.onLanguageChanged?.call(language),
                    ),
                    if (widget.updateChecker case final checker?)
                      UpdateBar(
                        checker: checker,
                        onDownload: () =>
                            dialogs.openPage(UpdateChecker.downloadPage),
                      ),
                    Expanded(
                      child: Row(
                        children: [
                          if (hasQueue) ...[
                            NavigationRail(
                              selectedIndex: showsQueue ? 1 : 0,
                              labelType: NavigationRailLabelType.all,
                              onDestinationSelected: (index) =>
                                  setState(() => _showsQueue = index == 1),
                              destinations: [
                                NavigationRailDestination(
                                  icon: const Icon(Icons.tune),
                                  label: Text(context.l10n.navEnhance),
                                ),
                                NavigationRailDestination(
                                  icon: Badge(
                                    isLabelVisible: pending > 0,
                                    label: Text('$pending'),
                                    child: const Icon(Icons.queue_outlined),
                                  ),
                                  selectedIcon: Badge(
                                    isLabelVisible: pending > 0,
                                    label: Text('$pending'),
                                    child: const Icon(Icons.queue),
                                  ),
                                  label: Text(context.l10n.navQueue),
                                ),
                              ],
                            ),
                            const VerticalDivider(width: 1),
                          ],
                          Expanded(
                            child: showsQueue
                                ? QueueView(
                                    queue: queue,
                                    onReveal: dialogs.reveal,
                                  )
                                : _editor(),
                          ),
                        ],
                      ),
                    ),
                    if (error != null)
                      ErrorBar(
                        message: describeError(context.l10n, error),
                        onDismiss: controller.dismissError,
                      ),
                    if (!showsQueue)
                      ExportBar(
                        export: controller.export,
                        onCancel: controller.cancelExport,
                        onReveal: dialogs.reveal,
                        onDismiss: controller.dismissExport,
                        onPause: queue.canPause ? controller.pauseExport : null,
                        onResume: controller.resumeExport,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _editor() {
    return !controller.hasTools
        ? MissingToolsView(
            onRetry: _locateTools,
            onChooseDirectory: _chooseToolsDirectory,
            bundledFailed: FfmpegTools.hasBundledFfmpeg(),
          )
        : controller.sourcePath == null
        ? WelcomeView(onOpen: _open)
        : _Workspace(
            controller: controller,
            onPickLut: () => dialogs.pickLut(label: context.l10n.fileTypeLuts),
          );
  }
}

class _Workspace extends StatelessWidget {
  const _Workspace({required this.controller, required this.onPickLut});

  static const _settingsWidth = 400.0;

  final AppController controller;
  final Future<String?> Function() onPickLut;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              Expanded(child: PreviewPane(controller: controller)),
              if (controller.analysis != null)
                TimelineBar(controller: controller),
            ],
          ),
        ),
        const VerticalDivider(width: 1),
        SizedBox(
          width: _settingsWidth,
          child: SettingsPanel(controller: controller, onPickLut: onPickLut),
        ),
      ],
    );
  }
}
