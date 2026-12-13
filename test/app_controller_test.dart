import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/app_preferences.dart';
import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_plan.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/sound_cleanup.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:open_video_enhancer/src/export_queue.dart';
import 'package:path/path.dart' as p;

import 'fakes.dart';

void main() {
  late Directory directory;
  late FakeAnalyzer analyzer;
  late FakeRunner runner;
  late AppController controller;

  /// Lets timers and the futures that follow them run.
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 40));

  setUp(() {
    directory = Directory.systemTemp.createTempSync('controller_test');
    analyzer = FakeAnalyzer(tapeAnalysis);
    runner = FakeRunner();
    controller = AppController(
      workDirectory: directory,
      analyzer: analyzer,
      runner: runner,
      previewDelay: const Duration(milliseconds: 10),
      playsClipsAsFrames: false,
    );
  });

  tearDown(() {
    controller.dispose();
    directory.deleteSync(recursive: true);
  });

  group('opening a movie', () {
    test('measures it, applies a preset and renders a preview', () async {
      await controller.openVideo('/movies/tape.mov');
      await settle();

      expect(controller.analysis!.info, tapeAnalysis.info);
      expect(controller.analysis!.sound, tapeSound);
      expect(controller.isMeasuringSound, isFalse);
      expect(controller.medium, Medium.vhs);
      expect(controller.settings, EnhanceSettings.preset(.vhs, .balanced));
      expect(controller.isCustomized, isFalse);
      expect(controller.position, const Duration(minutes: 1));
      expect(runner.runs, hasLength(1));
      expect(File(controller.frame!.beforePath).existsSync(), isTrue);
      expect(File(controller.frame!.afterPath).existsSync(), isTrue);
      expect(controller.isRenderingFrame, isFalse);
    });

    test('suggests the film preset for silent, slow footage', () async {
      analyzer.analysis = filmAnalysis;
      await controller.openVideo('/movies/film.mp4');
      expect(controller.medium, Medium.film);
    });

    test('suggests the DV and recent presets from the file', () async {
      analyzer.analysis = VideoAnalysis(
        info: _infoLike(tapeAnalysis.info, videoCodec: 'dvvideo'),
      );
      await controller.openVideo('/movies/tape.mov');
      expect(controller.medium, Medium.dv);
      expect(controller.suggestion?.reason, 'The file holds DV video.');

      analyzer.analysis = VideoAnalysis(
        info: _infoLike(tapeAnalysis.info, width: 1920, height: 1080),
      );
      await controller.openVideo('/movies/tape.mov');
      expect(controller.medium, Medium.recent);
      expect(controller.suggestion?.medium, Medium.recent);
    });

    test('keeps a saved preset for the next movie', () async {
      await controller.openVideo('/movies/tape.mov');
      controller
        ..updateSettings(controller.settings.copyWith(warmth: 30))
        ..savePreset('Warm');

      analyzer.analysis = filmAnalysis;
      await controller.openVideo('/movies/film.mp4');

      expect(controller.savedPreset?.name, 'Warm');
      expect(controller.suggestion?.medium, Medium.film);
      expect(controller.medium, isNull);
      expect(controller.settings.warmth, 30);
      expect(controller.isCustomized, isFalse);
    });

    test('picks motion compensation for film when it is available', () async {
      final fake = FakeRunner(motionCompensation: true);
      final film = AppController(
        workDirectory: directory,
        analyzer: FakeAnalyzer(filmAnalysis),
        runner: fake,
        previewDelay: const Duration(milliseconds: 10),
      );
      addTearDown(film.dispose);
      expect(film.motionCompensation, isTrue);
      await film.openVideo('/movies/film.mp4');
      await settle();

      expect(
        film.settings,
        EnhanceSettings.preset(.film, .balanced, motionCompensation: true),
      );
      expect(film.isCustomized, isFalse);
      expect(film.builder!.vspipe, fake.tools.vspipe);
      expect(film.builder!.degrainsWithMotion, isTrue);
      expect(fake.runs.single.plan.steps.last.producer, isNotNull);
    });

    test('keeps the ffmpeg presets without motion compensation', () async {
      analyzer.analysis = filmAnalysis;
      await controller.openVideo('/movies/film.mp4');
      expect(controller.motionCompensation, isFalse);
      expect(controller.settings, EnhanceSettings.preset(.film, .balanced));
      expect(controller.builder!.vspipe, isNull);
    });

    test('reports files that cannot be read', () async {
      analyzer.failure = const FormatException('The file has no video stream.');
      await controller.openVideo('/movies/song.mp3');

      expect(controller.sourcePath, isNull);
      expect(controller.errorMessage, contains('song.mp3'));
      expect(controller.errorMessage, contains('no video stream'));

      controller.dismissError();
      expect(controller.errorMessage, isNull);
    });

    test('does nothing without ffmpeg', () async {
      final bare = AppController(workDirectory: directory);
      await bare.openVideo('/movies/tape.mov');
      expect(bare.hasTools, isFalse);
      expect(bare.sourcePath, isNull);
      bare.dispose();
    });
  });

  group('changing settings', () {
    setUp(() async {
      await controller.openVideo('/movies/tape.mov');
      await settle();
      runner.runs.clear();
    });

    test('renders one preview for a burst of changes', () async {
      for (final amount in [10, 20, 30]) {
        controller.updateSettings(controller.settings.copyWith(grain: amount));
      }
      await settle();

      expect(runner.runs, hasLength(1));
      expect(runner.runs.single.arguments.join(' '), contains('noise=c0s=21'));
      expect(controller.isCustomized, isTrue);
    });

    test('replaces the pictures of the previous preview', () async {
      final first = controller.frame!;
      controller.updateSettings(controller.settings.copyWith(grain: 50));
      await settle();

      expect(controller.frame!.afterPath, isNot(first.afterPath));
      expect(File(first.afterPath).existsSync(), isFalse);
      expect(File(controller.frame!.afterPath).existsSync(), isTrue);
    });

    test('abandons a preview that is out of date', () async {
      runner.completesRuns = false;
      controller.updateSettings(controller.settings.copyWith(grain: 10));
      await settle();
      controller.updateSettings(controller.settings.copyWith(grain: 20));
      await settle();

      expect(runner.runs, hasLength(2));
      expect(runner.runs.first.isCancelled, isTrue);
      expect(runner.runs.last.isCancelled, isFalse);
      expect(controller.isRenderingFrame, isTrue);

      final before = controller.frame;
      runner.runs.last.complete();
      await settle();
      expect(controller.frame, isNot(before));
      expect(controller.isRenderingFrame, isFalse);
    });

    test('a filter renders a new preview with it', () async {
      final runs = runner.runs.length;
      controller.selectLook(Look.goldenHour);
      await settle();
      expect(runner.runs, hasLength(runs + 1));
      expect(
        runner.runs.last.plan.preparedFiles.keys.single,
        endsWith('.cube'),
      );
    });

    test('does not render again when only the export format changes', () async {
      controller.updateSettings(
        controller.settings.copyWith(codec: VideoCodec.hevc, quality: 80),
      );
      await settle();

      expect(runner.runs, isEmpty);
      expect(controller.isCustomized, isFalse);
    });

    test('presets keep the export format', () async {
      controller
        ..updateSettings(controller.settings.copyWith(codec: VideoCodec.proRes))
        ..selectPreset(Medium.dv, Strength.strong);

      expect(controller.medium, Medium.dv);
      expect(controller.strength, Strength.strong);
      expect(
        controller.settings,
        EnhanceSettings.preset(.dv, .strong).copyWith(codec: VideoCodec.proRes),
      );
      expect(controller.isCustomized, isFalse);
    });

    test('seeking renders the new position', () async {
      controller.seek(const Duration(seconds: 200));
      await settle();

      final arguments = runner.runs.single.arguments;
      expect(arguments[arguments.indexOf('-ss') + 1], '198.750');
    });

    test('reports a preview that fails', () async {
      runner.completesRuns = false;
      controller.updateSettings(controller.settings.copyWith(grain: 10));
      await settle();
      runner.runs.single.fail('No such filter');
      await settle();

      expect(controller.errorMessage, contains('No such filter'));
      expect(controller.isRenderingFrame, isFalse);
    });
  });

  group('undo and redo', () {
    late DateTime now;

    setUp(() {
      controller.dispose();
      now = DateTime(2026, 12, 13);
      controller = AppController(
        workDirectory: directory,
        analyzer: analyzer,
        runner: runner,
        previewDelay: const Duration(milliseconds: 10),
        playsClipsAsFrames: false,
        clock: () => now,
      );
    });

    test('undoes and redoes changes one after the other', () async {
      await controller.openVideo('/movies/tape.mov');
      final opened = controller.settings;
      expect(controller.canUndo, isTrue);
      controller.undo();
      expect(controller.settings, const EnhanceSettings());
      controller.redo();
      expect(controller.settings, opened);

      controller.updateSettings(opened.copyWith(grain: 30));
      now = now.add(const Duration(seconds: 5));
      controller.updateSettings(controller.settings.copyWith(mirror: true));
      controller.undo();
      expect(controller.settings, opened.copyWith(grain: 30));
      expect(controller.canRedo, isTrue);
      controller.undo();
      expect(controller.settings, opened);
      controller.redo();
      controller.redo();
      expect(controller.settings, opened.copyWith(grain: 30, mirror: true));
      expect(controller.canRedo, isFalse);
    });

    test('undoes the dragging of a slider in one step', () async {
      await controller.openVideo('/movies/tape.mov');
      final opened = controller.settings;
      for (final grain in [10, 20, 30, 40]) {
        now = now.add(const Duration(milliseconds: 100));
        controller.updateSettings(controller.settings.copyWith(grain: grain));
      }
      // Another setting soon after is a step of its own.
      now = now.add(const Duration(milliseconds: 100));
      controller.updateSettings(controller.settings.copyWith(sharpen: 50));
      controller.undo();
      expect(controller.settings, opened.copyWith(grain: 40));
      controller.undo();
      expect(controller.settings, opened);

      // So is the same setting once a moment has passed.
      controller.updateSettings(opened.copyWith(grain: 10));
      now = now.add(AppController.changeMergeTime);
      controller.updateSettings(opened.copyWith(grain: 20));
      controller.undo();
      expect(controller.settings, opened.copyWith(grain: 10));
    });

    test('undoes the choice of a preset with its settings', () async {
      await controller.openVideo('/movies/tape.mov');
      controller.selectPreset(Medium.film, Strength.strong);
      expect(controller.medium, Medium.film);
      controller.undo();
      expect(controller.medium, Medium.vhs);
      expect(controller.strength, Strength.balanced);
      expect(controller.settings, EnhanceSettings.preset(.vhs, .balanced));
      expect(controller.isCustomized, isFalse);
      controller.redo();
      expect(controller.medium, Medium.film);
      expect(controller.strength, Strength.strong);
    });

    test('drops the changes that were undone once another is made', () async {
      await controller.openVideo('/movies/tape.mov');
      controller.updateSettings(controller.settings.copyWith(grain: 30));
      controller.undo();
      controller.updateSettings(controller.settings.copyWith(mirror: true));
      expect(controller.canRedo, isFalse);
      controller.undo();
      expect(controller.settings.grain, isNot(30));
    });

    test('keeps a limited number of changes', () async {
      for (var grain = 1; grain <= AppController.historyLength + 5; grain++) {
        now = now.add(const Duration(seconds: 2));
        controller.updateSettings(controller.settings.copyWith(grain: grain));
      }
      var steps = 0;
      while (controller.canUndo) {
        controller.undo();
        steps++;
      }
      expect(steps, AppController.historyLength);
      expect(controller.settings.grain, 5);
    });
  });

  group('stabilizing', () {
    test('measures the camera motion first when ffmpeg can', () async {
      await controller.openVideo('/movies/tape.mov');
      await settle();

      expect(controller.stabilizer, Stabilizer.vidStab);
      final plan = runner.runs.single.plan;
      expect(plan.steps.map((step) => step.label), [
        FfmpegCommandBuilder.analyzingLabel,
        FfmpegCommandBuilder.previewLabel,
      ]);
      expect(p.dirname(plan.temporaryFiles.single), directory.path);
    });

    test('falls back to a single pass without libvidstab', () async {
      final fallback = AppController(
        workDirectory: directory,
        analyzer: analyzer,
        runner: FakeRunner(filters: const {'deshake'}),
        previewDelay: Duration.zero,
      );
      addTearDown(fallback.dispose);
      await fallback.openVideo('/movies/tape.mov');
      await settle();

      expect(fallback.stabilizer, Stabilizer.deshake);
      expect(
        fallback.builder!.exportPlan('out.mp4').steps.map((step) => step.label),
        isNot(contains(FfmpegCommandBuilder.analyzingLabel)),
      );
    });

    test('runs the whole export as one run', () async {
      await controller.openVideo('/movies/tape.mov');
      await settle();
      runner.runs.clear();
      await controller.exportTo(p.join(directory.path, 'out.mp4'));

      expect(runner.runs.single.plan.steps.map((step) => step.label), [
        FfmpegCommandBuilder.analyzingLabel,
        SoundCleanup.profileLabel,
        SoundCleanup.loudnessLabel,
        FfmpegCommandBuilder.enhancingLabel,
      ]);
      expect(controller.export, isA<ExportFinished>());
    });
  });

  group('measuring the sound', () {
    test('happens in the background after the movie opens', () async {
      analyzer.soundGate = Completer<void>();
      await controller.openVideo('/movies/tape.mov');
      await settle();

      expect(controller.analysis, isNotNull);
      expect(controller.analysis!.sound, isNull);
      expect(controller.isMeasuringSound, isTrue);
      expect(controller.frame, isNotNull);

      analyzer.soundGate!.complete();
      await settle();
      expect(controller.isMeasuringSound, isFalse);
      expect(controller.analysis!.sound, tapeSound);
      expect(controller.builder!.soundCleanup.humFrequency, 50);
    });

    test('lets an export wait for it', () async {
      analyzer.soundGate = Completer<void>();
      await controller.openVideo('/movies/tape.mov');
      await settle();
      runner.runs.clear();

      final exporting = controller.exportTo(p.join(directory.path, 'o.mp4'));
      await settle();
      expect(runner.runs, isEmpty);
      expect(
        (controller.export as ExportRunning).progress.label,
        AppController.soundMeasurementLabel,
      );

      analyzer.soundGate!.complete();
      await exporting;
      expect(
        runner.runs.single.plan.steps.map((step) => step.label),
        contains(SoundCleanup.profileLabel),
      );
      expect(controller.export, isA<ExportFinished>());
    });

    test('lets an export be cancelled while it waits', () async {
      analyzer.soundGate = Completer<void>();
      await controller.openVideo('/movies/tape.mov');
      await settle();
      runner.runs.clear();

      final exporting = controller.exportTo(p.join(directory.path, 'o.mp4'));
      await settle();
      controller.cancelExport();
      expect(controller.export, isA<ExportIdle>());

      analyzer.soundGate!.complete();
      await exporting;
      expect(runner.runs, isEmpty);
      expect(controller.export, isA<ExportIdle>());
    });

    test('is skipped for a silent movie', () async {
      analyzer.analysis = filmAnalysis;
      await controller.openVideo('/movies/film.mp4');
      await settle();

      expect(analyzer.soundMeasurements, 0);
      expect(controller.isMeasuringSound, isFalse);
      expect(controller.analysis!.sound, isNull);
    });

    test('survives a failure and is kept when a part is selected', () async {
      analyzer.sound = null;
      await controller.openVideo('/movies/tape.mov');
      await settle();
      expect(controller.isMeasuringSound, isFalse);
      expect(controller.analysis!.sound, isNull);

      analyzer.sound = tapeSound;
      await controller.openVideo('/movies/tape.mov');
      await settle();
      await controller.setRange(const TimeRange(start: Duration(minutes: 2)));
      expect(controller.analysis!.sound, tapeSound);
      expect(analyzer.soundMeasurements, 2);
    });

    test('a change of sound settings closes the clip only', () async {
      await controller.openVideo('/movies/tape.mov');
      await settle();
      await controller.renderClip();
      runner.runs.clear();

      controller.updateSettings(
        controller.settings.copyWith(loudness: Loudness.evenOut),
      );
      await settle();
      expect(controller.clip, isNull);
      expect(runner.runs, isEmpty);
      expect(controller.isCustomized, isTrue);
    });
  });

  group('selecting a part', () {
    test('measures the picture again inside it', () async {
      await controller.openVideo('/movies/tape.mov');
      const range = TimeRange(start: Duration(minutes: 2));
      analyzer.analysis = const VideoAnalysis(
        info: VideoInfo(
          path: '/movies/tape.mov',
          duration: Duration(minutes: 10),
          width: 852,
          height: 480,
          frameRateNumerator: 30,
          frameRateDenominator: 1,
        ),
        crop: CropRect(width: 640, height: 480, x: 0, y: 0),
      );
      await controller.setRange(range);

      expect(analyzer.ranges, [const TimeRange(), range]);
      expect(controller.builder!.geometry.crop!.width, 640);
      expect(controller.builder!.outputDuration, const Duration(minutes: 8));
    });
  });

  group('the preview clip', () {
    setUp(() async {
      await controller.openVideo('/movies/tape.mov');
      await settle();
      runner.runs.clear();
    });

    test('is rendered from the current position', () async {
      runner.completesRuns = false;
      final rendering = controller.renderClip();
      await settle();
      final run = runner.runs.single..report(0.5);
      await settle();
      expect(controller.clipProgress!.fraction, 0.5);
      expect(controller.clip, isNull);

      run.complete();
      await rendering;
      expect(controller.clipProgress, isNull);
      expect(controller.clip!.aspectRatio, closeTo(1524 / 1080, 0.001));
      expect(
        run.arguments,
        containsAllInOrder(['-ss', '58.750', '-t', '6.250', '-ss', '1.250']),
      );
    });

    test('is closed when the settings change', () async {
      await controller.renderClip();
      final path = controller.clip!.path;
      expect(File(path).existsSync(), isTrue);

      controller.updateSettings(controller.settings.copyWith(sharpen: 80));
      expect(controller.clip, isNull);
      expect(File(path).existsSync(), isFalse);
    });

    test('is turned into pictures where no video player exists', () async {
      final framePlayer = AppController(
        workDirectory: directory,
        analyzer: analyzer,
        runner: runner,
        previewDelay: const Duration(milliseconds: 10),
        playsClipsAsFrames: true,
      );
      addTearDown(framePlayer.dispose);
      await framePlayer.openVideo('/movies/tape.mov');
      await settle();
      runner.runs.clear();

      await framePlayer.renderClip();
      final clip = framePlayer.clip!;
      final framesStep = runner.runs.single.plan.steps.last.arguments;
      expect(
        framesStep,
        containsAllInOrder(['-i', clip.path, '-vf', 'fps=25']),
      );
      expect(clip.frames, isNotEmpty);
      final frames = Directory(p.dirname(clip.frames.first));
      expect(frames.existsSync(), isTrue);

      framePlayer.closeClip();
      expect(frames.existsSync(), isFalse);
    });

    test('can be abandoned while it renders', () async {
      runner.completesRuns = false;
      final rendering = controller.renderClip();
      await settle();
      controller.closeClip();
      await rendering;

      expect(runner.runs.single.isCancelled, isTrue);
      expect(controller.clip, isNull);
      expect(controller.clipProgress, isNull);
    });
  });

  group('learned upscaling', () {
    late FakeRunner upscaling;
    late AppController upscaled;

    setUp(() {
      upscaling = FakeRunner(learnedUpscaling: true);
      upscaled = AppController(
        workDirectory: directory,
        analyzer: FakeAnalyzer(tapeAnalysis),
        runner: upscaling,
        previewDelay: const Duration(milliseconds: 10),
      );
      addTearDown(upscaled.dispose);
    });

    bool runsUpscaler(FakeRun run) => run.plan.steps.any(
      (step) =>
          step.executable == fakeUpscaler.executable ||
          (step.chunks
                  ?.commands(_chunk)
                  .any(
                    (command) =>
                        command.command.executable == fakeUpscaler.executable,
                  ) ??
              false),
    );

    test('is off in the presets and upscales once it is chosen', () async {
      expect(upscaled.learnedUpscaling, isTrue);
      await upscaled.openVideo('/movies/tape.mov');
      await settle();
      expect(upscaled.settings.learnedUpscale, 0);
      expect(runsUpscaler(upscaling.runs.last), isFalse);
      expect(upscaled.previewClipLength, AppController.clipLength);

      upscaled.updateSettings(upscaled.settings.copyWith(learnedUpscale: 50));
      await settle();
      expect(upscaled.builder!.upscalesLearned, isTrue);
      expect(runsUpscaler(upscaling.runs.last), isTrue);
      expect(upscaled.previewClipLength, AppController.upscaledClipLength);

      await upscaled.renderClip();
      final clip = upscaling.runs.last;
      expect(runsUpscaler(clip), isTrue);
      expect(clip.plan.total, AppController.upscaledClipLength);

      await upscaled.exportTo(p.join(directory.path, 'out.mp4'));
      expect(runsUpscaler(upscaling.runs.last), isTrue);

      upscaled.selectPreset(.vhs, .strong);
      expect(upscaled.settings.learnedUpscale, 0);
    });

    test('uses the ordinary enlargement when it cannot run', () async {
      final fake = FakeRunner(hasUpscaler: true);
      final plain = AppController(
        workDirectory: directory,
        analyzer: FakeAnalyzer(tapeAnalysis),
        runner: fake,
        previewDelay: const Duration(milliseconds: 10),
      );
      addTearDown(plain.dispose);
      expect(plain.hasUpscaler, isTrue);
      expect(plain.learnedUpscaling, isFalse);
      await plain.openVideo('/movies/tape.mov');
      plain.updateSettings(plain.settings.copyWith(learnedUpscale: 50));
      await settle();

      expect(plain.builder!.upscalesLearned, isFalse);
      expect(runsUpscaler(fake.runs.last), isFalse);
      expect(plain.previewClipLength, AppController.clipLength);
    });

    test('is found out in the background', () async {
      final fake = FakeRunner(hasUpscaler: true, learnedUpscaling: null);
      final probing = AppController(
        workDirectory: directory,
        analyzer: FakeAnalyzer(tapeAnalysis),
        runner: fake,
      );
      addTearDown(probing.dispose);
      expect(probing.learnedUpscaling, isNull);
      await fake.tools.learnedUpscaling;
      await settle();
      expect(probing.learnedUpscaling, isFalse);
    });
  });

  group('exporting', () {
    late String output;

    setUp(() async {
      output = p.join(directory.path, 'tape enhanced.mp4');
      await controller.openVideo('/movies/tape.mov');
      await settle();
      runner.runs.clear();
      runner.completesRuns = false;
    });

    test('reports progress and the finished file', () async {
      final exporting = controller.exportTo(output);
      await settle();
      final run = runner.runs.single..report(0.25);
      await settle();

      final running = controller.export as ExportRunning;
      expect(running.outputPath, output);
      expect(running.progress.fraction, 0.25);
      expect(run.arguments.last, output);

      run.complete();
      await exporting;
      expect((controller.export as ExportFinished).outputPath, output);

      controller.dismissExport();
      expect(controller.export, isA<ExportIdle>());
    });

    test('removes the partial file when cancelled', () async {
      final exporting = controller.exportTo(output);
      await settle();
      File(output).writeAsStringSync('partial');
      controller.cancelExport();
      await exporting;

      expect(controller.export, isA<ExportIdle>());
      expect(controller.errorMessage, isNull);
      expect(File(output).existsSync(), isFalse);
    });

    test('reports a failure with the ffmpeg log', () async {
      final exporting = controller.exportTo(output);
      await settle();
      runner.runs.single.fail('Disk full');
      await exporting;

      expect(controller.export, isA<ExportIdle>());
      expect(controller.errorMessage, contains('Disk full'));
    });

    test('never overwrites the original', () async {
      await controller.exportTo('/movies/tape.mov');

      expect(runner.runs, isEmpty);
      expect(controller.export, isA<ExportIdle>());
      expect(controller.errorMessage, contains('never overwritten'));
    });

    test('queues exports and runs them one at a time', () async {
      final first = controller.exportTo(output);
      await settle();
      expect(controller.exportsToQueue, isTrue);
      final second = controller.exportTo(p.join(directory.path, 'second.mp4'));
      await settle();
      expect(runner.runs, hasLength(1));
      expect(controller.queue.items.map((item) => item.status), [
        ExportStatus.running,
        ExportStatus.waiting,
      ]);
      expect((controller.export as ExportRunning).waiting, 1);

      runner.runs.single.complete();
      await first;
      await settle();
      expect(runner.runs, hasLength(2));
      expect(runner.runs.last.arguments.last, endsWith('second.mp4'));

      runner.runs.last.complete();
      await second;
      expect(controller.queue.items.map((item) => item.status), [
        ExportStatus.done,
        ExportStatus.done,
      ]);
      expect(controller.exportsToQueue, isFalse);

      controller.queue.clearFinished();
      expect(controller.queue.items, isEmpty);
    });

    test('runs the queue in the order it was arranged in', () async {
      unawaited(controller.exportTo(output));
      await settle();
      unawaited(controller.exportTo(p.join(directory.path, 'second.mp4')));
      unawaited(controller.exportTo(p.join(directory.path, 'third.mp4')));
      controller.queue.move(2, 1);

      runner.runs.single.complete();
      await settle();
      expect(runner.runs.last.arguments.last, endsWith('third.mp4'));
    });

    test('keeps the settings an export was queued with', () async {
      unawaited(controller.exportTo(output));
      await settle();
      unawaited(controller.exportTo(p.join(directory.path, 'second.mp4')));
      controller.updateSettings(
        controller.settings.copyWith(codec: VideoCodec.hevc),
      );

      runner.runs.single.complete();
      await settle();
      expect(runner.runs.last.arguments, isNot(contains('libx265')));
      expect(
        controller.builder!.exportPlan('x.mp4').arguments,
        contains('libx265'),
      );
    });

    test('removes a waiting or a running export', () async {
      final first = controller.exportTo(output);
      await settle();
      final second = controller.exportTo(p.join(directory.path, 'second.mp4'));
      final third = controller.exportTo(p.join(directory.path, 'third.mp4'));

      controller.queue.remove(controller.queue.items[1]);
      await second;
      controller.queue.remove(controller.queue.items.first);
      await first;
      await settle();

      expect(runner.runs.first.isCancelled, isTrue);
      expect(runner.runs.last.arguments.last, endsWith('third.mp4'));
      expect(controller.queue.items, hasLength(1));
      runner.runs.last.complete();
      await third;
    });

    test('pauses and resumes the running export', () async {
      unawaited(controller.exportTo(output));
      await settle();
      final run = runner.runs.single;

      controller.pauseExport();
      expect(run.isPaused, isTrue);
      expect((controller.export as ExportRunning).isPaused, isTrue);

      controller.resumeExport();
      expect(run.isPaused, isFalse);
      expect((controller.export as ExportRunning).isPaused, isFalse);
      run.complete();
    });

    test('goes on with the queue after a failure', () async {
      final first = controller.exportTo(output);
      await settle();
      unawaited(controller.exportTo(p.join(directory.path, 'second.mp4')));
      runner.runs.single.fail('Disk full');
      await first;
      await settle();

      expect(controller.queue.items.first.status, ExportStatus.failed);
      expect(controller.queue.items.first.error, contains('Disk full'));
      expect(runner.runs, hasLength(2));
      runner.runs.last.complete();
    });

    test('refuses two exports to the same file', () async {
      unawaited(controller.exportTo(output));
      await settle();
      await controller.exportTo(output);

      expect(controller.queue.items, hasLength(1));
      expect(controller.errorMessage, contains('already writes'));
      runner.runs.single.complete();
    });
  });

  group('saved presets', () {
    late AppPreferences preferences;

    AppController withPreferences() => AppController(
      workDirectory: directory,
      analyzer: analyzer,
      runner: runner,
      preferences: preferences,
      previewDelay: const Duration(milliseconds: 10),
    );

    setUp(() async {
      preferences = AppPreferences(
        File(p.join(directory.path, 'preferences.json')),
      );
      controller.dispose();
      controller = withPreferences();
      await controller.openVideo('/movies/tape.mov');
    });

    test('save the settings without the output format', () {
      controller.updateSettings(
        controller.settings.copyWith(
          denoise: 77,
          codec: VideoCodec.proRes,
          quality: 90,
        ),
      );
      expect(controller.isCustomized, isTrue);

      final preset = controller.savePreset('  Noisy tapes ');

      expect(preset.name, 'Noisy tapes');
      expect(preset.settings.denoise, 77);
      expect(preset.settings.codec, const EnhanceSettings().codec);
      expect(preset.settings.quality, const EnhanceSettings().quality);
      expect(controller.savedPreset, preset);
      expect(controller.medium, isNull);
      expect(controller.isCustomized, isFalse);
      expect(preferences.presets, [preset]);
    });

    test('are loaded when the application starts', () {
      final preset = controller.savePreset('Kept');
      final restarted = withPreferences();
      addTearDown(restarted.dispose);
      expect(restarted.savedPresets, [preset]);
    });

    test('overwrite a saved preset with the same name in its place', () {
      controller
        ..savePreset('First')
        ..updateSettings(controller.settings.copyWith(grain: 1))
        ..savePreset('Second')
        ..updateSettings(controller.settings.copyWith(grain: 40));

      expect(controller.isCustomized, isTrue);
      controller.savePreset('first');

      expect(
        [for (final p in controller.savedPresets) p.name],
        ['first', 'Second'],
      );
      expect(controller.savedPresets.first.settings.grain, 40);
      expect(controller.savedPreset, controller.savedPresets.first);
      expect(preferences.presets, controller.savedPresets);
    });

    test('never overwrite a built-in preset', () {
      expect(AppController.isBuiltInPresetName('vhs '), isTrue);
      expect(AppController.isBuiltInPresetName('My VHS'), isFalse);
      expect(() => controller.savePreset('VHS'), throwsArgumentError);
      expect(() => controller.savePreset('  '), throwsArgumentError);
      expect(controller.savedPresets, isEmpty);
      expect(controller.settings, EnhanceSettings.preset(.vhs, .balanced));
    });

    test('can be applied, adjusted and reverted', () {
      final preset = controller.savePreset('Mine');
      controller.selectPreset(.dv, .gentle);
      expect(controller.savedPreset, isNull);
      expect(controller.settings, EnhanceSettings.preset(.dv, .gentle));

      controller.selectSavedPreset(preset);
      expect(controller.settings, EnhanceSettings.preset(.vhs, .balanced));
      controller.updateSettings(controller.settings.copyWith(contrast: 20));
      expect(controller.isCustomized, isTrue);

      controller.revertToPreset();
      expect(controller.settings, preset.settings);
      expect(controller.isCustomized, isFalse);
    });

    test('keep the filter for a built-in preset', () {
      controller
        ..selectLook(Look.sepia)
        ..updateSettings(controller.settings.copyWith(lookStrength: 40));
      expect(controller.isCustomized, isFalse);
      expect(controller.canSavePreset, isTrue);

      controller.selectPreset(.dv, .strong);
      expect(controller.settings.look, Look.sepia);
      expect(controller.settings.lookStrength, 40);
      expect(controller.isCustomized, isFalse);

      controller.updateSettings(controller.settings.copyWith(denoise: 3));
      controller.revertToPreset();
      expect(controller.settings.look, Look.sepia);
      expect(controller.settings.denoise, isNot(3));
    });

    test('save the filter and apply it with the preset', () {
      controller.selectLook(Look.noir);
      final noir = controller.savePreset('Noir tapes');
      expect(noir.settings.look, Look.noir);
      expect(preferences.presets.single.settings.look, Look.noir);

      controller.selectLook(Look.none);
      expect(controller.isCustomized, isTrue);
      controller.selectSavedPreset(noir);
      expect(controller.settings.look, Look.noir);
      expect(controller.isCustomized, isFalse);
    });

    String cube(String name, [String text = '']) {
      final path = p.join(directory.path, name);
      File(path).writeAsStringSync(
        text.isEmpty ? 'LUT_3D_SIZE 2\n${'1 1 1\n' * 8}' : text,
      );
      return path;
    }

    test('keep the .cube file of the custom filter until closed', () async {
      final first = cube('first.cube');
      await controller.useCustomLut(first);
      controller.selectLook(Look.punchy);
      final punchy = controller.savePreset('Punchy');
      expect(punchy.settings.customLut, isEmpty);

      final mine = cube('mine.cube');
      await controller.useCustomLut(mine);
      expect(controller.settings.look, Look.custom);
      expect(controller.settings.customLut, mine);

      controller.selectSavedPreset(punchy);
      expect(controller.settings.look, Look.punchy);
      expect(controller.settings.customLut, mine, reason: 'Chosen last');
      expect(controller.isCustomized, isFalse);

      final restarted = withPreferences();
      addTearDown(restarted.dispose);
      expect(restarted.settings.customLut, isEmpty);
      expect(restarted.settings.look, Look.none);
    });

    test('save the .cube file of a preset that applies it', () async {
      final own = cube('own.cube');
      await controller.useCustomLut(own);
      final preset = controller.savePreset('Own');
      await controller.useCustomLut(cube('other.cube'));

      controller.selectSavedPreset(preset);
      expect(controller.settings.look, Look.custom);
      expect(controller.settings.customLut, own);
    });

    test('refuse a file that holds no 3D LUT', () async {
      final broken = cube('broken.cube', 'LUT_1D_SIZE 2\n0 0 0\n1 1 1\n');
      await controller.useCustomLut(broken);
      expect(controller.settings.look, isNot(Look.custom));
      expect(controller.errorMessage, contains('broken.cube'));
      expect(controller.errorMessage, contains('1D LUT'));

      await controller.useCustomLut(p.join(directory.path, 'gone.cube'));
      expect(controller.errorMessage, contains('gone.cube'));
    });

    test('can be deleted, which keeps the settings', () {
      final preset = controller.savePreset('Gone');
      final settings = controller.settings;

      controller.deleteSavedPreset(preset);

      expect(controller.savedPresets, isEmpty);
      expect(controller.savedPreset, isNull);
      expect(controller.settings, settings);
      expect(preferences.presets, isEmpty);
    });
  });
}

const _chunk = FrameChunk(
  index: 0,
  firstFrame: 0,
  frameCount: 10,
  directory: '/scratch/chunk_0',
);

VideoInfo _infoLike(
  VideoInfo info, {
  int? width,
  int? height,
  String? videoCodec,
}) => VideoInfo(
  path: info.path,
  duration: info.duration,
  width: width ?? info.width,
  height: height ?? info.height,
  frameRateNumerator: info.frameRateNumerator,
  frameRateDenominator: info.frameRateDenominator,
  videoCodec: videoCodec ?? info.videoCodec,
  audioCodec: info.audioCodec,
  audioSampleRate: info.audioSampleRate,
);
