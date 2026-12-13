import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';

/// Shown until a movie is opened.
class WelcomeView extends StatelessWidget {
  const WelcomeView({required this.onOpen, super.key});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Icon(
            Icons.video_library_outlined,
            size: 72,
            color: theme.colorScheme.primary,
          ),
          Text(l10n.welcomeTitle, style: theme.textTheme.headlineSmall),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Text(
              l10n.welcomeDescription,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          FilledButton.icon(
            onPressed: onOpen,
            icon: const Icon(Icons.folder_open),
            label: Text(l10n.openMovie),
          ),
        ],
      ),
    );
  }
}

/// Shown when ffmpeg could not be found.
class MissingToolsView extends StatelessWidget {
  const MissingToolsView({
    required this.onRetry,
    required this.onChooseDirectory,
    this.bundledFailed = false,
    super.key,
  });

  final VoidCallback onRetry;
  final VoidCallback onChooseDirectory;

  /// Whether the app comes with an ffmpeg that did not start on this
  /// computer, as opposed to a build without the bundled tools.
  final bool bundledFailed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Icon(
              Icons.build_circle_outlined,
              size: 72,
              color: theme.colorScheme.primary,
            ),
            Text(l10n.toolsTitle, style: theme.textTheme.headlineSmall),
            if (bundledFailed)
              Text(l10n.toolsBundledFailed, textAlign: TextAlign.center),
            if (!Platform.isMacOS)
              Text(l10n.toolsInstall, textAlign: TextAlign.center)
            else ...[
              Text(l10n.toolsInstallMacos, textAlign: TextAlign.center),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: SelectableText(
                    'brew install ffmpeg-full',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(fontFamily: 'Menlo'),
                  ),
                ),
              ),
              Text(
                l10n.toolsPlainFormula,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton(
                  onPressed: onRetry,
                  child: Text(l10n.toolsCheckAgain),
                ),
                OutlinedButton(
                  onPressed: onChooseDirectory,
                  child: Text(l10n.toolsChooseFolder),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
