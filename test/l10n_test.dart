import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:path/path.dart' as p;

/// The messages of an ARB file, without its metadata.
Map<String, String> _messages(File file) => {
  for (final MapEntry(:key, :value)
      in (jsonDecode(file.readAsStringSync()) as Map<String, Object?>).entries)
    if (!key.startsWith('@')) key: value! as String,
};

/// The names of the placeholders in [message], without the plural branches.
Set<String> _placeholders(String message) => {
  for (final match in RegExp(
    r'(?<![A-Za-z0-9=])\{(\w+)[,}]',
  ).allMatches(message))
    match[1]!,
};

void main() {
  final directory = Directory('lib/l10n');
  final template = _messages(File(p.join(directory.path, 'app_en.arb')));
  final translations = {
    for (final file in directory.listSync().whereType<File>())
      if (p.extension(file.path) == '.arb')
        p.basenameWithoutExtension(file.path).substring(4): file,
  };

  test('every language of the language setting has a translation', () {
    expect(translations.keys.toSet(), appLanguages.keys.toSet());
  });

  for (final MapEntry(key: code, value: file) in translations.entries) {
    group('app_$code.arb', () {
      final messages = _messages(file);

      test('has every message of the English template and no other', () {
        expect(messages.keys.toSet(), template.keys.toSet());
      });

      test('keeps the placeholders of every message', () {
        for (final MapEntry(:key, :value) in template.entries) {
          if (messages[key] case final translated?) {
            expect(
              _placeholders(translated),
              _placeholders(value),
              reason: key,
            );
          }
        }
      });
    });
  }

  group('resolveAppLocale', () {
    test('picks the first system language that is translated', () {
      expect(
        resolveAppLocale(const [Locale('xx'), Locale('sv', 'FI')]),
        const Locale('sv'),
      );
    });

    test('picks traditional Chinese by script or region', () {
      final traditional = appLocale('zh_Hant');
      expect(
        resolveAppLocale([
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        ]),
        traditional,
      );
      expect(resolveAppLocale(const [Locale('zh', 'TW')]), traditional);
      expect(resolveAppLocale(const [Locale('zh', 'HK')]), traditional);
      expect(resolveAppLocale(const [Locale('zh', 'CN')]), const Locale('zh'));
      expect(resolveAppLocale(const [Locale('zh')]), const Locale('zh'));
    });

    test('knows the other codes of Norwegian and Hebrew', () {
      expect(resolveAppLocale(const [Locale('no')]), const Locale('nb'));
      expect(resolveAppLocale(const [Locale('nn')]), const Locale('nb'));
      expect(resolveAppLocale(const [Locale('iw')]), const Locale('he'));
    });

    test('falls back to English', () {
      expect(resolveAppLocale(const [Locale('xx')]), const Locale('en'));
      expect(resolveAppLocale(null), const Locale('en'));
    });
  });

  group('formatting', () {
    final english = englishLocalizations;
    final swedish = lookupAppLocalizations(const Locale('sv'));
    final hausa = lookupAppLocalizations(const Locale('ha'));

    test('describes durations in words', () {
      expect(describeDuration(english, Duration.zero), 'under a minute');
      expect(describeDuration(english, const Duration(minutes: 1)), '1 minute');
      expect(describeDuration(english, const Duration(hours: 2)), '2 hours');
      expect(
        describeDuration(english, const Duration(hours: 3, minutes: 10)),
        '3 hours 10 minutes',
      );
    });

    test('formats numbers in the language', () {
      expect(formatFrameRate(english, 29.97), '29.97');
      expect(formatFrameRate(english, 25), '25');
      expect(formatFrameRate(swedish, 29.97), '29,97');
      expect(formatFixed(swedish, 6, 1), '6,0');
    });

    test('formats numbers in English where intl lacks the language', () {
      expect(formatFrameRate(hausa, 29.97), '29.97');
      expect(formatPercent(hausa, 0.125), '12.5%');
    });

    test('translates the steps of an export', () {
      expect(
        progressLabel(swedish, FfmpegCommandBuilder.enhancingLabel),
        swedish.progressEnhancing,
      );
      expect(progressLabel(swedish, 'Something else'), 'Something else');
      expect(progressLabel(swedish, null), isNull);
    });

    test('keeps the detail of an error in English', () {
      const error = AppError(
        AppErrorKind.open,
        file: 'song.mp3',
        detail: 'no video stream',
      );
      expect(describeError(english, error), error.message);
      expect(
        describeError(swedish, error),
        '${swedish.errorOpen('song.mp3')}\nno video stream',
      );
    });

    test('names every option in every language', () {
      for (final code in appLanguages.keys) {
        final l10n = lookupAppLocalizations(appLocale(code));
        for (final medium in Medium.values) {
          expect(medium.localized(l10n), isNotEmpty);
        }
      }
    });
  });

  for (final code in appLanguages.keys) {
    testWidgets('lays out the welcome view in $code', (tester) async {
      tester.view.physicalSize = const Size(1100, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: appLocale(code),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) =>
                Scaffold(body: Center(child: Text(context.l10n.welcomeTitle))),
          ),
        ),
      );
      final l10n = lookupAppLocalizations(appLocale(code));
      expect(find.text(l10n.welcomeTitle), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text(l10n.welcomeTitle))),
        const {'ar', 'fa', 'he', 'ur'}.contains(code)
            ? TextDirection.rtl
            : TextDirection.ltr,
      );
    });
  }

  group('website', () {
    final directory = Directory('website/i18n');
    Map<String, Object?> read(String name) =>
        jsonDecode(File(p.join(directory.path, name)).readAsStringSync())
            as Map<String, Object?>;
    final english = read('en.json');
    final languages = read('languages.json');

    /// What a text must keep: its links, its code and its placeholders.
    List<String> fixed(String text) => [
      for (final match in RegExp(
        r'href="[^"]*"|<code>.*?</code>|\{\{\w+\}\}|\{date\}',
      ).allMatches(text))
        match[0]!,
    ]..sort();

    test('is in the languages of the application', () {
      // The site writes language tags with a hyphen, as in zh-Hant.
      expect({
        for (final MapEntry(:key, :value) in languages.entries)
          key.replaceAll('-', '_'): (value! as Map<String, Object?>)['name'],
      }, appLanguages);
    });

    /// The texts that the page puts inside an attribute, where a double
    /// quote would end the attribute.
    final html = File('website/index.html').readAsStringSync();
    final inAttributes = {
      for (final match in RegExp(r'="[^"]*\{\{t\.(\w+)\}\}').allMatches(html))
        match[1]!,
    };

    test('knows which texts are in attributes', () {
      expect(inAttributes, containsAll(['metaDescription', 'clipAlt']));
    });

    for (final code in languages.keys) {
      test('has every text in $code', () {
        final texts = read('$code.json');
        for (final key in inAttributes) {
          expect(texts[key], isNot(contains('"')), reason: key);
        }
        expect(texts.keys.toSet(), english.keys.toSet());
        for (final MapEntry(:key, :value) in english.entries) {
          expect(
            fixed(texts[key]! as String),
            fixed(value! as String),
            reason: key,
          );
        }
      });
    }
  });
}
