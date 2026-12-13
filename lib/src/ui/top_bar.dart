import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/ui/format.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:path/path.dart' as p;

/// The bar at the top with the movie that is open and the main actions.
class TopBar extends StatelessWidget {
  const TopBar({
    required this.controller,
    required this.onOpen,
    required this.onExport,
    required this.onAbout,
    required this.language,
    required this.onLanguageChanged,
    super.key,
  });

  final AppController controller;
  final VoidCallback onOpen;
  final VoidCallback onExport;
  final VoidCallback onAbout;

  /// The language picked for the window, null when it follows the system.
  final String? language;
  final ValueChanged<String?> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final path = controller.sourcePath;
    final info = controller.analysis?.info;
    final geometry = controller.builder?.geometry;
    final canExport = geometry != null;
    final toQueue = controller.exportsToQueue;
    return Material(
      color: theme.colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          spacing: 12,
          children: [
            Tooltip(
              message: controller.exportsToQueue
                  ? l10n.openAnotherMovieTooltip
                  : '',
              child: OutlinedButton.icon(
                onPressed: controller.hasTools ? onOpen : null,
                icon: const Icon(Icons.folder_open),
                label: Text(
                  controller.exportsToQueue
                      ? l10n.openAnotherMovie
                      : l10n.openMovie,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    path == null ? 'Open Video Enhancer' : p.basename(path),
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),
                  if (info != null && geometry != null)
                    Text(
                      '${l10n.movieGeometry(info.width, info.height, formatFrameRate(l10n, info.frameRate))}, '
                      '${formatDuration(info.duration)}'
                      '   ${Directionality.of(context) == TextDirection.rtl ? '←' : '→'}   '
                      '${l10n.movieGeometry(geometry.width, geometry.height, formatFrameRate(l10n, geometry.frameRate))}',
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: canExport ? onExport : null,
              icon: Icon(
                toQueue ? Icons.playlist_add : Icons.movie_creation_outlined,
              ),
              label: Text(
                toQueue ? l10n.addToExportQueue : l10n.exportEnhancedMovie,
              ),
            ),
            LanguageMenu(language: language, onChanged: onLanguageChanged),
            IconButton(
              tooltip: l10n.aboutTooltip,
              onPressed: onAbout,
              icon: const Icon(Icons.info_outline),
            ),
          ],
        ),
      ),
    );
  }
}

/// Picks the language of the window, or lets it follow the system.
class LanguageMenu extends StatelessWidget {
  const LanguageMenu({
    required this.language,
    required this.onChanged,
    super.key,
  });

  /// The language picked, null when the window follows the system.
  final String? language;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // The system default is a value of its own, as a menu can not tell a
    // pick of null from a dismissal.
    const system = '';
    return PopupMenuButton<String>(
      tooltip: l10n.language,
      icon: const Icon(Icons.translate),
      initialValue: language ?? system,
      onSelected: (code) => onChanged(code == system ? null : code),
      itemBuilder: (context) => [
        CheckedPopupMenuItem(
          value: system,
          checked: language == null,
          child: Text(l10n.languageSystemDefault),
        ),
        const PopupMenuDivider(),
        for (final MapEntry(key: code, value: name) in appLanguages.entries)
          CheckedPopupMenuItem(
            value: code,
            checked: language == code,
            // Each name is in its own language and direction.
            child: Text(name, locale: appLocale(code)),
          ),
      ],
    );
  }
}
