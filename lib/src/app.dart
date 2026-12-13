import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/app_preferences.dart';
import 'package:open_video_enhancer/src/file_dialogs.dart';
import 'package:open_video_enhancer/src/ui/home_page.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:open_video_enhancer/src/update_check.dart';

class OpenVideoEnhancerApp extends StatefulWidget {
  const OpenVideoEnhancerApp({
    required this.controller,
    required this.preferences,
    this.dialogs = const FileDialogs(),
    this.updateChecker,
    super.key,
  });

  final AppController controller;
  final AppPreferences preferences;
  final FileDialogs dialogs;

  /// Looks for a newer release when the application opens, never when null.
  final UpdateChecker? updateChecker;

  @override
  State<OpenVideoEnhancerApp> createState() => _OpenVideoEnhancerAppState();
}

class _OpenVideoEnhancerAppState extends State<OpenVideoEnhancerApp> {
  /// The language picked in the window, null to follow the system.
  late String? _language = switch (widget.preferences.language) {
    final String code when appLanguages.containsKey(code) => code,
    _ => null,
  };

  void _setLanguage(String? language) {
    widget.preferences.language = language;
    setState(() => _language = language);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Open Video Enhancer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color(0xFFE2A04A),
          brightness: .dark,
        ),
        visualDensity: VisualDensity.compact,
      ),
      locale: switch (_language) {
        final String code => appLocale(code),
        null => null,
      },
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (preferred, _) =>
          resolveAppLocale(preferred),
      home: HomePage(
        controller: widget.controller,
        dialogs: widget.dialogs,
        preferences: widget.preferences,
        updateChecker: widget.updateChecker,
        language: _language,
        onLanguageChanged: _setLanguage,
      ),
    );
  }
}
