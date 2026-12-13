import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/app_preferences.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:open_video_enhancer/src/ui/setting_controls.dart';
import 'package:open_video_enhancer/src/ui/settings_panel.dart';
import 'package:open_video_enhancer/src/ui/split_compare.dart';
import 'package:open_video_enhancer/src/ui/start_views.dart';
import 'package:open_video_enhancer/src/update_check.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;

import '../fakes.dart';

void main() {
  late Directory directory;
  late FakeRunner runner;
  late FakeDialogs dialogs;
  late AppController controller;

  Future<void> pumpApp(
    WidgetTester tester, {
    bool withTools = true,
    VideoAnalysis analysis = tapeAnalysis,
    UpdateChecker? updateChecker,
    String? language,
  }) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final preferences = AppPreferences(
      File(p.join(directory.path, 'preferences.json')),
    )..language = language;
    controller = AppController(
      workDirectory: directory,
      analyzer: withTools ? FakeAnalyzer(analysis) : null,
      runner: withTools ? runner : null,
      preferences: preferences,
      previewDelay: Duration.zero,
    );
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      OpenVideoEnhancerApp(
        controller: controller,
        dialogs: dialogs,
        preferences: preferences,
        updateChecker: updateChecker,
      ),
    );
  }

  /// Opens the tape through the file dialog and waits for the first preview.
  Future<void> openTape(WidgetTester tester) async {
    dialogs.movie = '/movies/tape.mov';
    await tester.tap(find.text('Open movie').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
  }

  /// Scrolls the settings until [finder] is built and wholly in view.
  Future<void> scrollTo(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find
          .descendant(
            of: find.byType(SettingsPanel),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
  }

  /// Scrolls to the collapsed sound settings and opens them.
  Future<void> openSound(WidgetTester tester) async {
    final title = find.text('Sound');
    await scrollTo(tester, title);
    await tester.tap(title);
    await tester.pumpAndSettle();
  }

  setUp(() {
    directory = Directory.systemTemp.createTempSync('home_page_test');
    runner = FakeRunner();
    dialogs = FakeDialogs();
  });

  tearDown(() => directory.deleteSync(recursive: true));

  testWidgets('undoes and redoes with the buttons and the keyboard', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);
    final opened = controller.settings;
    controller.updateSettings(opened.copyWith(grain: 30));
    await tester.pump();

    final undo = find.widgetWithIcon(IconButton, Icons.undo);
    final redo = find.widgetWithIcon(IconButton, Icons.redo);
    expect(tester.widget<IconButton>(redo).onPressed, isNull);
    await tester.tap(undo);
    await tester.pump();
    expect(controller.settings, opened);
    await tester.tap(redo);
    await tester.pump();
    expect(controller.settings.grain, 30);

    final mac = defaultTargetPlatform == TargetPlatform.macOS;
    final modifier = mac
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft;
    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyZ);
    await tester.pump();
    expect(controller.settings, opened);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyZ);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyUpEvent(modifier);
    await tester.pump();
    expect(controller.settings.grain, 30);
  });

  testWidgets('explains how to get ffmpeg when it is missing', (tester) async {
    await pumpApp(tester, withTools: false);

    expect(find.byType(MissingToolsView), findsOneWidget);
    expect(
      find.text('brew install ffmpeg-full'),
      Platform.isMacOS ? findsOneWidget : findsNothing,
    );
    if (!Platform.isMacOS) {
      expect(find.textContaining('from ffmpeg.org'), findsOneWidget);
    }
    expect(
      tester.widget<OutlinedButton>(find.byType(OutlinedButton).first).enabled,
      isFalse,
    );
  });

  testWidgets('says when the bundled ffmpeg did not start', (tester) async {
    Future<void> pumpView({required bool bundledFailed}) => tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(
          body: MissingToolsView(
            onRetry: () {},
            onChooseDirectory: () {},
            bundledFailed: bundledFailed,
          ),
        ),
      ),
    );
    final message = find.textContaining('could not start on this computer');

    await pumpView(bundledFailed: false);
    expect(message, findsNothing);

    await pumpView(bundledFailed: true);
    expect(message, findsOneWidget);
  });

  testWidgets('invites to open a movie', (tester) async {
    await pumpApp(tester);

    expect(find.byType(WelcomeView), findsOneWidget);
    expect(find.text('Drop a movie here'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Export enhanced movie'),
          )
          .enabled,
      isFalse,
    );
  });

  testWidgets('opens the download page of a newer release', (tester) async {
    await pumpApp(
      tester,
      updateChecker: UpdateChecker(
        currentVersion: () async => '1.1.0',
        client: MockClient(
          (request) async => http.Response('{"tag_name": "v1.2.0+3"}', 200),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Download'));

    expect(dialogs.openedPages, [
      Uri.parse(
        'https://github.com/spydon/open_video_enhancer/releases/latest',
      ),
    ]);
  });

  testWidgets('shows the version, the links and the licenses', (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'Open Video Enhancer',
      packageName: 'open_video_enhancer',
      version: '1.2.0',
      buildNumber: '3',
      buildSignature: '',
    );
    await pumpApp(tester);

    await tester.tap(find.byTooltip('About Open Video Enhancer'));
    await tester.pumpAndSettle();

    expect(find.text('1.2.0'), findsOneWidget);
    expect(find.textContaining('MIT license'), findsOneWidget);

    await tester.tap(find.text('Source code'));
    expect(dialogs.openedPages, [
      Uri.parse('https://github.com/spydon/open_video_enhancer'),
    ]);

    await tester.tap(find.text('View licenses'));
    await tester.pumpAndSettle();
    expect(find.byType(LicensePage), findsOneWidget);
  });

  testWidgets('shows the movie, what was measured and the preview', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);

    expect(find.text('tape.mov'), findsOneWidget);
    expect(
      find.textContaining('852 x 480, 30 frames per second, 10:00'),
      findsOneWidget,
    );
    expect(
      find.textContaining('1524 x 1080, 25 frames per second'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.text('One in 6 frames is a repeat'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(SettingsPanel),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('One in 6 frames is a repeat'), findsOneWidget);
    expect(find.byType(SplitCompare), findsOneWidget);
    expect(find.text('Original'), findsOneWidget);
    expect(find.text('Enhanced'), findsOneWidget);
    expect(find.text('Exporting the whole movie'), findsOneWidget);
  });

  /// Opens the list of presets and picks the one called [name].
  Future<void> choosePreset(WidgetTester tester, String name) async {
    await tester.tap(find.byType(DropdownButton<Object>));
    await tester.pumpAndSettle();
    await tester.tap(find.text(name).last);
    await tester.pumpAndSettle();
  }

  /// Saves the current settings under [name] through the dialog.
  Future<void> saveAs(WidgetTester tester, String name) async {
    await tester.tap(find.text('Save preset'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), name);
    await tester.pump();
  }

  testWidgets('applies the preset of another medium', (tester) async {
    await pumpApp(tester);
    await openTape(tester);
    expect(find.text('Presets'), findsOneWidget);
    expect(find.text('Recorded on'), findsNothing);
    expect(
      find.text(
        'Suggested for this movie. A standard definition picture, which '
        'most often comes from VHS.',
      ),
      findsOneWidget,
    );

    await choosePreset(tester, 'DV');
    expect(controller.settings, EnhanceSettings.preset(.dv, .balanced));
    expect(find.textContaining('Suggested for this movie.'), findsNothing);

    await choosePreset(tester, 'Phone or recent camera');
    expect(controller.medium, Medium.recent);
    await choosePreset(tester, 'DV');

    await tester.tap(find.text('Strong'));
    await tester.pump();
    expect(controller.settings, EnhanceSettings.preset(.dv, .strong));
  });

  testWidgets('marks settings that were adjusted by hand', (tester) async {
    await pumpApp(tester);
    await openTape(tester);
    expect(find.text('Adjusted by hand'), findsNothing);

    final noise = find.descendant(
      of: find.widgetWithText(AmountSetting, 'Noise'),
      matching: find.byType(Slider),
    );
    await tester.drag(noise, const Offset(60, 0));
    await tester.pump();

    expect(controller.settings.denoise, greaterThan(30));
    expect(find.text('Adjusted by hand'), findsOneWidget);

    await tester.tap(find.text('Back to preset'));
    await tester.pump();
    expect(controller.settings, EnhanceSettings.preset(.vhs, .balanced));
    expect(find.text('Adjusted by hand'), findsNothing);
  });

  testWidgets('saves, overwrites and deletes presets of the user', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);
    expect(find.text('Save preset'), findsNothing);

    controller.updateSettings(controller.settings.copyWith(warmth: 25));
    await tester.pump();
    await saveAs(tester, 'vhs');
    expect(
      find.text('Built-in presets can not be overwritten.'),
      findsOneWidget,
    );
    expect(
      tester
          .widget<FilledButton>(
            find.descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(FilledButton),
            ),
          )
          .onPressed,
      isNull,
    );

    await tester.enterText(find.byType(TextField), 'Warm tapes');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(controller.savedPreset?.name, 'Warm tapes');
    expect(find.text('Warm tapes'), findsOneWidget);
    expect(find.text('Enhancement'), findsNothing);

    controller.updateSettings(controller.settings.copyWith(warmth: 50));
    await tester.pump();
    await tester.tap(find.text('Save preset'));
    await tester.pumpAndSettle();
    expect(find.text('Overwrites your preset "Warm tapes".'), findsOneWidget);
    await tester.tap(find.text('Overwrite'));
    await tester.pumpAndSettle();
    expect(controller.savedPresets.single.settings.warmth, 50);

    await choosePreset(tester, 'VHS');
    expect(controller.settings.warmth, 0);
    await choosePreset(tester, 'Warm tapes');
    expect(controller.settings.warmth, 50);

    await tester.tap(find.byTooltip('Delete preset'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(controller.savedPresets, isEmpty);
    expect(find.text('Choose a preset'), findsOneWidget);
  });

  testWidgets('offers stabilization right after cleanup', (tester) async {
    await pumpApp(tester);
    await openTape(tester);

    final titles = [
      for (final section in tester.widgetList<SettingsSection>(
        find.byType(SettingsSection),
      ))
        section.title,
    ];
    expect(titles.indexOf('Stabilize'), titles.indexOf('Cleanup') + 1);
    expect(find.textContaining('Simpler stabilization'), findsNothing);

    final steadiness = find.descendant(
      of: find.widgetWithText(AmountSetting, 'Steadiness'),
      matching: find.byType(Slider),
    );
    await tester.drag(steadiness, const Offset(60, 0));
    await tester.pump();
    expect(
      controller.settings.stabilize,
      greaterThan(EnhanceSettings.preset(.vhs, .balanced).stabilize),
    );

    await scrollTo(tester, find.text('Zoom in'));
    await tester.tap(find.text('Zoom in'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave black').last);
    await tester.pumpAndSettle();
    expect(controller.settings.stabilizeEdges, StabilizeEdges.black);
  });

  testWidgets('disables the edge handling without stabilization', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);
    controller.updateSettings(controller.settings.copyWith(stabilize: 0));
    await tester.pump();
    await scrollTo(tester, find.text('Moving edges'));

    final edges = find.descendant(
      of: find.widgetWithText(ChoiceSetting<StabilizeEdges>, 'Moving edges'),
      matching: find.byType(DropdownButton<StabilizeEdges>),
    );
    expect(
      tester.widget<DropdownButton<StabilizeEdges>>(edges).onChanged,
      isNull,
    );
  });

  testWidgets('explains when motion compensation is not available', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);

    DropdownButton<DenoiseQuality> method() =>
        tester.widget<DropdownButton<DenoiseQuality>>(
          find.descendant(
            of: find.widgetWithText(
              ChoiceSetting<DenoiseQuality>,
              'Noise method',
            ),
            matching: find.byType(DropdownButton<DenoiseQuality>),
          ),
        );
    bool offersMotion() => method().items!
        .firstWhere((item) => item.value == DenoiseQuality.motion)
        .enabled;

    expect(find.textContaining('needs the VapourSynth'), findsOneWidget);
    expect(offersMotion(), isFalse);

    runner = FakeRunner(motionCompensation: true);
    controller.useTools(runner.tools);
    await tester.pump();
    expect(find.textContaining('needs the VapourSynth'), findsNothing);
    expect(offersMotion(), isTrue);
  });

  Slider learnedUpscaling(WidgetTester tester) => tester.widget<Slider>(
    find.descendant(
      of: find.widgetWithText(AmountSetting, 'Learned upscaling'),
      matching: find.byType(Slider),
    ),
  );

  testWidgets('offers learned upscaling with a time estimate', (tester) async {
    runner = FakeRunner(learnedUpscaling: true);
    await pumpApp(tester);
    await openTape(tester);
    await scrollTo(tester, find.text('Learned upscaling'));

    expect(learnedUpscaling(tester).onChanged, isNotNull);
    expect(learnedUpscaling(tester).value, 0);
    expect(find.textContaining('Takes about'), findsNothing);
    expect(find.text('Play 5 second preview'), findsOneWidget);

    controller.updateSettings(controller.settings.copyWith(learnedUpscale: 50));
    await tester.pump();
    expect(
      find.text(
        'Takes about 42 minutes for the whole movie, 15,000 frames at about '
        '6.0 frames per second.',
      ),
      findsOneWidget,
    );
    expect(find.text('Play 2 second preview'), findsOneWidget);

    controller.updateSettings(
      controller.settings.copyWith(outputHeight: OutputHeight.original),
    );
    await tester.pump();
    expect(find.textContaining('does not enlarge the picture'), findsOneWidget);
    expect(find.textContaining('Takes about'), findsNothing);
    expect(find.text('Play 5 second preview'), findsOneWidget);
  });

  testWidgets('explains when learned upscaling is not available', (
    tester,
  ) async {
    runner = FakeRunner(hasUpscaler: true);
    await pumpApp(tester);
    await openTape(tester);
    await scrollTo(tester, find.text('Learned upscaling'));

    expect(learnedUpscaling(tester).onChanged, isNull);
    expect(
      find.textContaining('could not run on the graphics processor'),
      findsOneWidget,
    );

    controller.useTools(FakeRunner().tools);
    await tester.pump();
    expect(
      find.textContaining('needs the Real-ESRGAN that comes with the app'),
      findsOneWidget,
    );

    controller.useTools(FakeRunner(learnedUpscaling: true).tools);
    await tester.pump();
    expect(learnedUpscaling(tester).onChanged, isNotNull);
    expect(find.textContaining('Real-ESRGAN'), findsNothing);
  });

  testWidgets('shows the sound settings with what was measured', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);
    await tester.pumpAndSettle();
    await openSound(tester);

    for (final label in [
      'Rumble',
      'Mains hum',
      'Hiss',
      'Line whistle',
      'Pauses',
      'Loudness',
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    expect(find.text('Automatic'), findsOneWidget);
    expect(find.text('Remove the 15625 Hz whistle'), findsOneWidget);
    expect(find.text('Match'), findsOneWidget);
    expect(find.text('Noise floor -41 dB, 50 Hz hum found.'), findsOneWidget);

    await tester.ensureVisible(find.text('Match'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Match'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Even out').last);
    await tester.pumpAndSettle();
    expect(controller.settings.loudness, Loudness.evenOut);

    final pauses = find.descendant(
      of: find.widgetWithText(ToggleSetting, 'Pauses'),
      matching: find.byType(Switch),
    );
    await tester.ensureVisible(pauses);
    await tester.pumpAndSettle();
    await tester.tap(pauses);
    await tester.pump();
    expect(controller.settings.quietPauses, isTrue);
  });

  testWidgets('applies a filter and its strength from the last section', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);
    await tester.pumpAndSettle();
    final filter = find.byType(LookSetting);
    await tester.scrollUntilVisible(
      filter,
      200,
      scrollable: find
          .descendant(
            of: find.byType(SettingsPanel),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    final strength = find.widgetWithText(AmountSetting, 'Strength');
    expect(
      tester.widget<AmountSetting>(strength).enabled,
      isFalse,
      reason: 'Nothing to strengthen without a filter',
    );

    await tester.tap(find.descendant(of: filter, matching: find.text('None')));
    await tester.pumpAndSettle();
    expect(find.text('Warm'), findsOneWidget);
    await tester.tap(find.text('Sepia').last);
    await tester.pumpAndSettle();
    expect(controller.settings.look, Look.sepia);
    expect(tester.widget<AmountSetting>(strength).enabled, isTrue);

    Future<void> choose(String label, {bool isHeading = false}) async {
      await tester.tap(
        find.descendant(of: filter, matching: find.byType(Text)).last,
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text(label),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(label).last, warnIfMissed: false);
      await tester.pumpAndSettle();
      if (isHeading) {
        // A heading can not be chosen and leaves the list open.
        expect(find.text(label), findsOneWidget);
        await tester.tapAt(Offset.zero);
        await tester.pumpAndSettle();
      }
    }

    await choose('Black and white', isHeading: true);
    expect(controller.settings.look, Look.sepia, reason: 'A heading');
    await choose('Your own LUT file');
    expect(controller.settings.look, Look.sepia, reason: 'No file chosen');

    dialogs.lut = p.join(directory.path, 'mine.cube');
    File(dialogs.lut!).writeAsStringSync('LUT_3D_SIZE 2\n${'1 1 1\n' * 8}');
    await choose('Your own LUT file');
    // The file is read in the background.
    await tester.runAsync(() async {
      for (var i = 0; i < 100 && controller.settings.look != Look.custom; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
    });
    await tester.pumpAndSettle();
    expect(controller.settings.look, Look.custom);
    expect(controller.settings.customLut, dialogs.lut);
    expect(find.text('mine.cube'), findsOneWidget);
    expect(find.text('Change file'), findsOneWidget);
  });

  testWidgets('explains that a silent movie has no sound to clean', (
    tester,
  ) async {
    await pumpApp(tester, analysis: filmAnalysis);
    await openTape(tester);
    await tester.pumpAndSettle();
    await openSound(tester);

    expect(find.textContaining('This movie has no sound'), findsOneWidget);
    expect(find.text('Hiss'), findsNothing);
  });

  testWidgets('mentions the simpler stabilization of plain ffmpeg', (
    tester,
  ) async {
    runner = FakeRunner(filters: const {'deshake'});
    await pumpApp(tester);
    await openTape(tester);

    expect(find.textContaining('Simpler stabilization'), findsOneWidget);
  });

  testWidgets('limits the export to a part of the movie', (tester) async {
    await pumpApp(tester);
    await openTape(tester);

    await tester.tap(find.text('Start here'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Exporting 1:00 to 10:00'), findsOneWidget);

    await tester.tap(find.byTooltip('Export the whole movie'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Exporting the whole movie'), findsOneWidget);
  });

  testWidgets('exports to the chosen location', (tester) async {
    await pumpApp(tester);
    await openTape(tester);
    runner.completesRuns = false;
    dialogs.saveLocation = p.join(directory.path, 'result');

    await tester.tap(find.text('Export enhanced movie'));
    await tester.pump();
    await tester.pump();
    expect(dialogs.suggestedName, 'tape enhanced.mp4');
    expect(find.text('Exporting result.mp4'), findsOneWidget);

    runner.runs.last.report(0.5);
    await tester.pump();
    await tester.pump();
    expect(find.text('50.0%, 50 frames per second, 0:25 left'), findsOneWidget);

    await tester.runAsync(() async => runner.runs.last.complete());
    await tester.pump();
    expect(find.textContaining('Saved '), findsOneWidget);

    await tester.tap(find.text(revealLabel(englishLocalizations)));
    expect(dialogs.revealed, [p.join(directory.path, 'result.mp4')]);
  });

  testWidgets('queues exports in a queue tab', (tester) async {
    await pumpApp(tester);
    await openTape(tester);
    runner.completesRuns = false;
    expect(find.text('Queue'), findsNothing);

    dialogs.saveLocation = p.join(directory.path, 'first.mp4');
    await tester.tap(find.text('Export enhanced movie'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Queue'), findsOneWidget);
    expect(find.text('Add to export queue'), findsOneWidget);

    dialogs.saveLocation = p.join(directory.path, 'second.mp4');
    await tester.tap(find.text('Add to export queue'));
    await tester.pump();
    await tester.pump();
    expect(
      runner.runs.where((run) => run.arguments.last.endsWith('.mp4')),
      hasLength(1),
    );

    await tester.tap(find.text('Queue'));
    await tester.pump();
    expect(find.text('first.mp4'), findsOneWidget);
    expect(find.text('second.mp4'), findsOneWidget);
    expect(find.textContaining('Waiting, number 1 in line'), findsOneWidget);

    await tester.tap(find.byTooltip('Pause'));
    await tester.pump();
    expect(runner.runs.last.isPaused, isTrue);
    expect(find.textContaining('Paused'), findsOneWidget);
    await tester.tap(find.byTooltip('Resume'));
    await tester.pump();
    expect(runner.runs.last.isPaused, isFalse);

    await tester.runAsync(() async => runner.runs.last.complete());
    await tester.pump();
    await tester.pump();
    expect(find.text('Done'), findsOneWidget);

    await tester.tap(find.text(revealLabel(englishLocalizations)));
    expect(dialogs.revealed, [p.join(directory.path, 'first.mp4')]);

    await tester.tap(find.text('Clear finished'));
    await tester.pump();
    expect(find.text('first.mp4'), findsNothing);

    await tester.tap(find.byTooltip('Cancel and remove'));
    await tester.pump();
    await tester.pump();
    expect(runner.runs.last.isCancelled, isTrue);
    expect(find.text('Queue'), findsNothing);
    expect(find.text('Export enhanced movie'), findsOneWidget);
  });

  testWidgets('says that the export goes on while another movie is opened', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTape(tester);
    runner.completesRuns = false;
    dialogs.saveLocation = p.join(directory.path, 'first.mp4');
    await tester.tap(find.text('Export enhanced movie'));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('in the background'), findsNothing);
    expect(find.text('You can open another movie meanwhile'), findsOneWidget);

    dialogs.movie = '/movies/other.mov';
    await tester.tap(find.text('Open another movie'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
    expect(find.text('Exporting first.mp4 in the background'), findsOneWidget);
    expect(find.text('You can open another movie meanwhile'), findsNothing);
  });

  testWidgets('shows problems until they are dismissed', (tester) async {
    await pumpApp(tester);
    await openTape(tester);

    await tester.runAsync(() => controller.exportTo('/movies/tape.mov'));
    await tester.pump();
    expect(find.textContaining('never overwritten'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pump();
    expect(find.textContaining('never overwritten'), findsNothing);
  });

  testWidgets('switches the language at once and remembers it', (tester) async {
    await pumpApp(tester);
    expect(find.text('Drop a movie here'), findsOneWidget);

    await tester.tap(find.byTooltip('Language'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Svenska'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Svenska'));
    await tester.pumpAndSettle();

    final swedish = lookupAppLocalizations(const Locale('sv'));
    expect(find.text(swedish.welcomeTitle), findsOneWidget);
    final preferences = AppPreferences(
      File(p.join(directory.path, 'preferences.json')),
    );
    expect(preferences.language, 'sv');

    await tester.tap(find.byTooltip(swedish.language));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(swedish.languageSystemDefault));
    await tester.pumpAndSettle();
    await tester.tap(find.text(swedish.languageSystemDefault));
    await tester.pumpAndSettle();

    expect(find.text('Drop a movie here'), findsOneWidget);
    expect(preferences.language, isNull);
  });

  for (final language in appLanguages.keys) {
    testWidgets('lays out an open movie in $language', (tester) async {
      await pumpApp(tester, language: language);
      // The narrowest window the application supports.
      tester.view.physicalSize = const Size(1100, 700);
      await tester.pump();
      final l10n = lookupAppLocalizations(appLocale(language));
      dialogs.movie = '/movies/tape.mov';
      await tester.tap(find.text(l10n.openMovie).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1));
      await tester.pump();

      expect(find.text(l10n.sectionCleanup), findsOneWidget);
      expect(find.text(l10n.presets), findsOneWidget);
    });
  }
}
