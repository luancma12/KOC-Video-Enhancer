import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';

/// The pages the about dialog links to.
abstract final class AboutLinks {
  static final website = Uri.parse('https://openvideoenhancer.org');
  static final sourceCode = Uri.parse(
    'https://github.com/spydon/open_video_enhancer',
  );
}

/// Shows the version, the author and the links of the application, with
/// the button that lists the licenses of everything it includes.
void showAbout(
  BuildContext context, {
  required String version,
  required void Function(Uri page) onOpenPage,
}) {
  final l10n = context.l10n;
  showAboutDialog(
    context: context,
    applicationName: 'Open Video Enhancer',
    applicationVersion: version,
    applicationLegalese:
        'Copyright (c) 2026 Lukas Klingsbo\n'
        '${l10n.aboutLegalese(MaterialLocalizations.of(context).viewLicensesButtonLabel)}',
    children: [
      const SizedBox(height: 16),
      Text(l10n.aboutMadeBy('Lukas Klingsbo (spydon)')),
      const SizedBox(height: 8),
      Wrap(
        spacing: 8,
        children: [
          TextButton(
            onPressed: () => onOpenPage(AboutLinks.website),
            child: Text(l10n.aboutWebsite),
          ),
          TextButton(
            onPressed: () => onOpenPage(AboutLinks.sourceCode),
            child: Text(l10n.aboutSourceCode),
          ),
        ],
      ),
    ],
  );
}
