@Tags(['ffmpeg'])
@Timeout(Duration(minutes: 3))
library;

import 'dart:io';

import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_runner.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_tools.dart';
import 'package:open_video_enhancer/src/engine/looks.dart';
import 'package:open_video_enhancer/src/engine/video_analyzer.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// Runs the real ffmpeg on small synthetic movies, so that every filter and
/// encoder option the builder can produce is known to be accepted.
void main() {
  final tools = FfmpegTools.locate();
  if (tools == null) {
    test('needs ffmpeg', () {}, skip: 'ffmpeg is not installed');
    return;
  }

  final analyzer = VideoAnalyzer(tools);
  final runner = FfmpegRunner(tools);
  final stabilizer = Stabilizer.available(tools.filters);
  late Directory directory;
  late String tape;
  late VideoAnalysis tapeAnalysis;

  Future<void> ffmpeg(List<String> arguments) async {
    final result = await Process.run(tools.ffmpeg, [
      '-hide_banner',
      '-y',
      '-v',
      'error',
      ...arguments,
    ]);
    expect(result.exitCode, 0, reason: '${result.stderr}');
  }

  Future<VideoInfo> export(
    VideoAnalysis analysis,
    EnhanceSettings settings, {
    TimeRange range = const TimeRange(),
    Stabilizer? stabilizer,
    String? temporaryDirectory,
  }) async {
    final builder = FfmpegCommandBuilder(
      analysis: analysis,
      settings: settings,
      range: range,
      stabilizer: stabilizer ?? Stabilizer.available(tools.filters),
      hardwareEncoders: await tools.hardwareEncoders,
      temporaryDirectory: temporaryDirectory ?? directory.path,
    );
    final output = p.join(
      directory.path,
      'out.${settings.codec.fileExtension}',
    );
    final plan = builder.exportPlan(output);
    final run = await runner.run(plan);
    final progress = run.progress.toList();
    await run.done;
    expect((await progress).last.fraction, 1);
    for (final path in plan.temporaryFiles) {
      expect(File(path).existsSync(), isFalse);
    }
    final info = await analyzer.probe(output);
    expect(
      (info.width, info.height),
      (builder.geometry.width, builder.geometry.height),
    );
    expect(
      info.frameRate,
      closeTo(builder.recordedFrameRate ?? builder.geometry.frameRate, 0.01),
    );
    expect(
      info.duration.inMilliseconds,
      closeTo(builder.outputDuration.inMilliseconds, 120),
    );
    return info;
  }

  setUpAll(() async {
    directory = Directory.systemTemp.createTempSync('enhancer_test');
    tape = p.join(directory.path, 'tape.mp4');
    // A noisy 320 x 240 picture in the corner of a black 480 x 300 frame,
    // recorded at 25 and stored at 30 frames per second, like a tape transfer.
    await ffmpeg([
      '-f',
      'lavfi',
      '-i',
      'testsrc2=size=320x240:rate=25:duration=4',
      '-f',
      'lavfi',
      '-i',
      'sine=frequency=440:duration=4',
      '-vf',
      'noise=alls=12:allf=t,pad=480:300:0:0:black,fps=30',
      '-c:v',
      'libx264',
      '-preset',
      'ultrafast',
      '-crf',
      '10',
      '-pix_fmt',
      'yuv420p',
      '-c:a',
      'aac',
      tape,
    ]);
    tapeAnalysis = await analyzer.analyze(tape);
  });

  tearDownAll(() => directory.deleteSync(recursive: true));

  test('measures borders and repeated frames', () {
    expect(
      tapeAnalysis.crop,
      const CropRect(width: 320, height: 240, x: 0, y: 0),
    );
    expect(tapeAnalysis.duplicateCycle, 6);
    expect(tapeAnalysis.interlaced, isFalse);
    expect(tapeAnalysis.info.hasAudio, isTrue);
  });

  test('measures how the picture changes for the preset suggestion', () {
    final tape = tapeAnalysis.tape!;
    expect(tape.colorNoise, greaterThan(0));
    expect(tape.bottomUnrest, greaterThan(0));
  });

  test('measures interlacing', () async {
    final interlaced = p.join(directory.path, 'interlaced.mp4');
    await ffmpeg([
      '-f',
      'lavfi',
      '-i',
      'testsrc2=size=320x240:rate=50:duration=4',
      '-vf',
      'interlace',
      '-c:v',
      'libx264',
      '-preset',
      'ultrafast',
      '-flags',
      '+ildct+ilme',
      '-pix_fmt',
      'yuv420p',
      interlaced,
    ]);
    final analysis = await analyzer.analyze(interlaced);
    expect(analysis.interlaced, isTrue);
    final info = await export(analysis, const EnhanceSettings());
    expect(info.frameRate, closeTo(50, 0.01));
  });

  for (final medium in Medium.values) {
    for (final strength in Strength.values) {
      test('exports the ${strength.name} ${medium.name} preset', () async {
        final info = await export(tapeAnalysis, .preset(medium, strength));
        expect(info.duration.inMilliseconds, closeTo(4000, 200));
        expect(info.hasAudio, isTrue);
      });
    }
  }

  const single = <String, EnhanceSettings>{
    'neutral settings': EnhanceSettings(),
    'no cropping and no cadence change': EnhanceSettings(
      autoCrop: false,
      removeDuplicateFrames: false,
    ),
    'trims on every side': EnhanceSettings(
      trimLeft: 5,
      trimTop: 2.5,
      trimRight: 5,
      trimBottom: 10,
    ),
    'forced deinterlacing': EnhanceSettings(deinterlace: DeinterlaceMode.on),
    'fast denoising': EnhanceSettings(
      denoise: 100,
      denoiseQuality: DenoiseQuality.fast,
    ),
    'balanced denoising': EnhanceSettings(denoise: 1),
    'best denoising': EnhanceSettings(
      denoise: 100,
      denoiseQuality: DenoiseQuality.best,
    ),
    'denoising with all texture kept': EnhanceSettings(
      denoise: 50,
      keepTexture: 100,
    ),
    'weak color denoising': EnhanceSettings(chromaDenoise: 1),
    'full color denoising': EnhanceSettings(chromaDenoise: 100),
    'weak deblocking': EnhanceSettings(deblock: 1),
    'full deblocking': EnhanceSettings(deblock: 100),
    'weak dust removal': EnhanceSettings(dustRemoval: 1),
    'full dust removal': EnhanceSettings(dustRemoval: 100),
    'deflicker': EnhanceSettings(deflicker: true),
    'weakly restored colors': EnhanceSettings(restoreColors: 1),
    'fully restored colors': EnhanceSettings(restoreColors: 100),
    'white balance': EnhanceSettings(autoWhiteBalance: 100),
    'levels': EnhanceSettings(autoLevels: 100),
    'warm': EnhanceSettings(warmth: 100),
    'cool': EnhanceSettings(warmth: -100),
    'low manual color': EnhanceSettings(
      brightness: -100,
      contrast: -100,
      saturation: -100,
      midtones: -100,
    ),
    'high manual color': EnhanceSettings(
      brightness: 100,
      contrast: 100,
      saturation: 100,
      midtones: 100,
    ),
    'clarity': EnhanceSettings(clarity: 100),
    'sharpening': EnhanceSettings(sharpen: 100),
    'weak grain': EnhanceSettings(grain: 1),
    'full grain': EnhanceSettings(grain: 100),
    'sound cleanup': EnhanceSettings(
      removeRumble: true,
      mainsHum: MainsHum.hz60,
      hissReduction: 100,
      removeLineWhistle: true,
      quietPauses: true,
      loudness: Loudness.evenOut,
    ),
    'lowest quality fast': EnhanceSettings(quality: 0, speed: EncodeSpeed.fast),
    'highest quality slow': EnhanceSettings(
      quality: 100,
      speed: EncodeSpeed.slow,
    ),
  };
  for (final MapEntry(key: name, value: settings) in single.entries) {
    test('exports with $name', () => export(tapeAnalysis, settings));
  }

  for (final backEnd in {stabilizer, Stabilizer.deshake}) {
    for (final edges in StabilizeEdges.values) {
      for (final amount in [1, 100]) {
        test(
          'stabilizes with ${backEnd.name}, edges ${edges.name} '
          'and amount $amount',
          () => export(
            tapeAnalysis,
            EnhanceSettings(stabilize: amount, stabilizeEdges: edges),
            stabilizer: backEnd,
          ),
        );
      }
    }
  }

  test('falls back to the single pass stabilizer', () async {
    final builder = FfmpegCommandBuilder(
      analysis: tapeAnalysis,
      settings: const EnhanceSettings(stabilize: 50),
    );
    expect(builder.exportPlan('out.mp4').steps, hasLength(1));
    await export(tapeAnalysis, const EnhanceSettings(stabilize: 50));
  });

  test(
    'finds the camera motion in a directory with an awkward name',
    () async {
      final awkward = Directory(p.join(directory.path, "work dir: it's"))
        ..createSync();
      await export(
        tapeAnalysis,
        const EnhanceSettings(stabilize: 50),
        stabilizer: Stabilizer.vidStab,
        temporaryDirectory: awkward.path,
      );
      expect(awkward.listSync(), isEmpty);
    },
    skip: stabilizer == Stabilizer.vidStab ? false : 'ffmpeg has no libvidstab',
  );

  test('restores colors from a directory with an awkward name', () async {
    final awkward = Directory(p.join(directory.path, "color dir: it's"))
      ..createSync();
    await export(
      tapeAnalysis,
      const EnhanceSettings(restoreColors: 60),
      temporaryDirectory: awkward.path,
    );
    expect(awkward.listSync(), isEmpty);
  });

  for (final height in OutputHeight.values) {
    test('exports at ${height.label}', () async {
      await export(
        tapeAnalysis,
        EnhanceSettings(outputHeight: height, grain: 10),
      );
    });
  }

  // A hardware codec is encoded with the encoder found on this computer,
  // or in software when none works here.
  for (final codec in VideoCodec.values) {
    test('exports ${codec.label}', () async {
      await export(tapeAnalysis, EnhanceSettings(codec: codec, grain: 10));
    });
  }

  for (final container in ['mp4', 'mov', 'mkv']) {
    test(
      'keeps the other tracks, subtitles and chapters in $container',
      () async {
        final source = p.join(directory.path, 'tracks.mkv');
        final subtitles = p.join(directory.path, 'tracks.srt');
        final chapters = p.join(directory.path, 'chapters.txt');
        File(subtitles)
            .writeAsStringSync('1\n00:00:00,500 --> 00:00:01,500\nHello\n');
        File(chapters).writeAsStringSync(
          ';FFMETADATA1\n[CHAPTER]\nTIMEBASE=1/1000\nSTART=0\nEND=1000\n'
          'title=One\n[CHAPTER]\nTIMEBASE=1/1000\nSTART=1000\nEND=2000\n'
          'title=Two\n',
        );
        await ffmpeg([
          '-f',
          'lavfi',
          '-i',
          'testsrc2=size=160x120:rate=25:duration=2',
          '-f',
          'lavfi',
          '-i',
          'sine=frequency=440:duration=2',
          '-f',
          'lavfi',
          '-i',
          'sine=frequency=660:duration=2',
          '-i',
          subtitles,
          '-i',
          chapters,
          '-map',
          '0:v',
          '-map',
          '1:a',
          '-map',
          '2:a',
          '-map',
          '3:s',
          '-map_chapters',
          '4',
          '-c:v',
          'libx264',
          '-preset',
          'ultrafast',
          '-pix_fmt',
          'yuv420p',
          '-c:a:0',
          'aac',
          '-c:a:1',
          'flac',
          '-c:s',
          'subrip',
          '-metadata:s:a:1',
          'language=swe',
          source,
        ]);
        final builder = FfmpegCommandBuilder(
          analysis: VideoAnalysis(info: await analyzer.probe(source)),
          settings: const EnhanceSettings(hissReduction: 40),
        );
        final output = p.join(directory.path, 'tracks_out.$container');
        final run = await runner.run(builder.exportPlan(output));
        await run.done;

        final probe = await Process.run(tools.ffprobe, [
          '-v',
          'error',
          '-show_entries',
          'stream=codec_type,codec_name:stream_tags=language',
          '-show_chapters',
          '-of',
          'json',
          output,
        ]);
        final json = probe.stdout as String;
        expect(RegExp('"codec_type": "audio"').allMatches(json), hasLength(2));
        // The MOV muxer of ffmpeg writes no language, whatever is asked.
        if (container != 'mov') {
          expect(json, contains('"language": "swe"'));
        }
        expect(
          RegExp('"codec_type": "subtitle"').allMatches(json),
          hasLength(1),
        );
        expect(json, contains('"title": "Two"'));
      },
    );
  }

  test('turns, mirrors and plays at the frame rate it was shot at', () async {
    final info = await export(
      tapeAnalysis,
      const EnhanceSettings(
        rotation: Rotation.clockwise,
        mirror: true,
        recordedAt: FilmSpeed.fps18,
        stabilize: 30,
        hissReduction: 30,
      ),
    );
    // The 320 x 240 picture is upright, and the four seconds at 25 frames
    // per second play for 25 / 18 times as long.
    expect((info.width, info.height), (240, 320));
    expect(info.frameRate, 18);
  });

  test('dust removal repairs a speck on the frame it is on', () async {
    // Ten frames that brighten step by step, with a flash on the sixth.
    final speck = p.join(directory.path, 'speck.mp4');
    await ffmpeg([
      '-f',
      'lavfi',
      '-i',
      'color=black:size=64x64:rate=20:duration=0.5,format=yuv420p,'
          "geq=lum='if(eq(N,5),220,40+N*6)':cb=128:cr=128",
      '-c:v',
      'libx264',
      '-qp',
      '0',
      speck,
    ]);
    final output = p.join(directory.path, 'speck_out.mp4');
    final run = await runner.run(
      FfmpegCommandBuilder(
        analysis: VideoAnalysis(info: await analyzer.probe(speck)),
        settings: const EnhanceSettings(dustRemoval: 50, quality: 100),
      ).exportPlan(output),
    );
    await run.done;

    final result = await Process.run(tools.ffmpeg, [
      '-v',
      'error',
      '-i',
      output,
      '-vf',
      'signalstats,metadata=print:key=lavfi.signalstats.YAVG:file=-',
      '-f',
      'null',
      '-',
    ]);
    final brightness = [
      for (final match in RegExp(
        r'YAVG=([\d.]+)',
      ).allMatches('${result.stdout}'))
        double.parse(match[1]!),
    ];
    expect(brightness, hasLength(10));
    for (final (frame, level) in brightness.indexed) {
      expect(level, closeTo(frame == 5 ? 76 : 40 + frame * 6, 3));
    }
  });

  test(
    'restoring the colors removes a blue cast that grows with the light',
    () async {
      // A gray ramp whose chroma leans toward blue and cyan the brighter it is,
      // like film shot in daylight on film made for lamps.
      final tinted = p.join(directory.path, 'tinted.mp4');
      await ffmpeg([
        '-f',
        'lavfi',
        '-i',
        'color=black:size=128x96:rate=20:duration=1,format=yuv444p,'
            "geq=lum='30+X*1.4':cb='128+0.15*(30+X*1.4)':cr='128-0.12*(30+X*1.4)',"
            'format=yuv420p',
        '-c:v',
        'libx264',
        '-qp',
        '0',
        tinted,
      ]);
      final output = p.join(directory.path, 'tinted_out.mp4');
      final run = await runner.run(
        FfmpegCommandBuilder(
          analysis: VideoAnalysis(info: await analyzer.probe(tinted)),
          settings: const EnhanceSettings(restoreColors: 100, quality: 100),
          temporaryDirectory: directory.path,
        ).exportPlan(output),
      );
      await run.done;

      Future<({double u, double v})> chroma(String path) async {
        final result = await Process.run(tools.ffmpeg, [
          '-v',
          'error',
          '-i',
          path,
          '-vf',
          'signalstats,metadata=print:file=-',
          '-frames:v',
          '1',
          '-f',
          'null',
          '-',
        ]);
        double average(String key) => double.parse(
          RegExp('$key=([\\d.]+)').firstMatch('${result.stdout}')![1]!,
        );
        return (u: average('UAVG'), v: average('VAVG'));
      }

      final before = await chroma(tinted);
      expect(before.u, greaterThan(140));
      expect(before.v, lessThan(118));
      final after = await chroma(output);
      expect(after.u, closeTo(128, 4));
      expect(after.v, closeTo(128, 4));
    },
  );

  group('filters', () {
    late String colorful;

    setUp(() async {
      // Bars of strong colors over a gray ramp.
      colorful = p.join(directory.path, 'colorful.mp4');
      await ffmpeg([
        '-f',
        'lavfi',
        '-i',
        'smptebars=size=160x120:rate=20:duration=1',
        '-c:v',
        'libx264',
        '-qp',
        '0',
        colorful,
      ]);
    });

    Future<({double y, double u, double v, double saturation})> stats(
      String path,
    ) async {
      final result = await Process.run(tools.ffmpeg, [
        '-v',
        'error',
        '-i',
        path,
        '-vf',
        'signalstats,metadata=print:file=-',
        '-frames:v',
        '1',
        '-f',
        'null',
        '-',
      ]);
      double value(String key) => double.parse(
        RegExp('$key=([\\d.]+)').firstMatch('${result.stdout}')![1]!,
      );
      return (
        y: value('YAVG'),
        u: value('UAVG'),
        v: value('VAVG'),
        saturation: value('SATAVG'),
      );
    }

    Future<String> exportWith(EnhanceSettings settings, String name) async {
      final output = p.join(directory.path, '$name.mp4');
      final run = await runner.run(
        FfmpegCommandBuilder(
          analysis: VideoAnalysis(info: await analyzer.probe(colorful)),
          settings: settings,
          temporaryDirectory: directory.path,
        ).exportPlan(output),
      );
      await run.done;
      return output;
    }

    test('every filter is accepted and leaves no file behind', () async {
      final before = await stats(colorful);
      for (final look in Look.values.where(
        (look) => look.usesLut && look != Look.custom,
      )) {
        final output = await exportWith(
          EnhanceSettings(look: look, quality: 100),
          look.name,
        );
        final after = await stats(output);
        expect(
          (after.y - before.y).abs() +
              (after.saturation - before.saturation).abs(),
          greaterThan(1),
          reason: '${look.name} changes the picture',
        );
      }
      expect(
        directory.listSync().where((entry) => entry.path.endsWith('.cube')),
        isEmpty,
      );
    });

    test('black and white leaves no color, and sepia a warm tone', () async {
      final gray = await stats(
        await exportWith(
          const EnhanceSettings(look: Look.neutralBlackAndWhite, quality: 100),
          'gray',
        ),
      );
      expect(gray.saturation, lessThan(2));
      final sepia = await stats(
        await exportWith(
          const EnhanceSettings(look: Look.sepia, quality: 100),
          'sepia',
        ),
      );
      expect(sepia.u, lessThan(128));
      expect(sepia.v, greaterThan(128));
    });

    test('the strength mixes the filter with the picture', () async {
      final before = await stats(colorful);
      Future<double> saturation(int strength) async => (await stats(
        await exportWith(
          EnhanceSettings(
            look: Look.neutralBlackAndWhite,
            lookStrength: strength,
            quality: 100,
          ),
          'strength_$strength',
        ),
      )).saturation;
      final half = await saturation(50);
      expect(half, closeTo(before.saturation / 2, before.saturation * 0.1));
    });

    test('applies a .cube file of the user', () async {
      final file = File(p.join(directory.path, 'invert.cube'))
        ..writeAsStringSync(
          'TITLE "Invert"\nLUT_3D_SIZE 2\n'
          '1 1 1\n0 1 1\n1 0 1\n0 0 1\n'
          '1 1 0\n0 1 0\n1 0 0\n0 0 0\n',
        );
      final before = await stats(colorful);
      final inverted = await stats(
        await exportWith(
          EnhanceSettings(
            look: Look.custom,
            customLut: file.path,
            quality: 100,
          ),
          'inverted',
        ),
      );
      expect(inverted.y, closeTo(235 + 16 - before.y, 6));

      final half = await stats(
        await exportWith(
          EnhanceSettings(
            look: Look.custom,
            customLut: file.path,
            lookStrength: 50,
            quality: 100,
          ),
          'half_inverted',
        ),
      );
      expect(half.y, closeTo((235 + 16) / 2, 6));
    });
  });

  test('exports only the selected range', () async {
    final info = await export(
      tapeAnalysis,
      EnhanceSettings.preset(Medium.vhs, Strength.gentle),
      range: const TimeRange(
        start: Duration(seconds: 1),
        end: Duration(seconds: 3),
      ),
    );
    expect(info.duration.inMilliseconds, closeTo(2000, 200));
  });

  test('renders a still preview as two pictures of the same size', () async {
    final before = p.join(directory.path, 'before.png');
    final after = p.join(directory.path, 'after.png');
    final builder = FfmpegCommandBuilder(
      analysis: tapeAnalysis,
      settings: .preset(Medium.film, Strength.strong),
      stabilizer: stabilizer,
      temporaryDirectory: directory.path,
    );
    final run = await runner.run(
      builder.previewFramePlan(
        position: const Duration(seconds: 2),
        beforePath: before,
        afterPath: after,
      ),
    );
    await run.done;
    for (final path in [before, after]) {
      final info = await analyzer.probe(path);
      expect(
        (info.width, info.height),
        (builder.geometry.width, builder.geometry.height),
      );
    }
  });

  test('renders a still preview at the very start of the movie', () async {
    final before = p.join(directory.path, 'before.png');
    final after = p.join(directory.path, 'after.png');
    final run = await runner.run(
      FfmpegCommandBuilder(
        analysis: tapeAnalysis,
        settings: .preset(Medium.vhs, Strength.balanced),
        stabilizer: stabilizer,
        temporaryDirectory: directory.path,
      ).previewFramePlan(
        position: Duration.zero,
        beforePath: before,
        afterPath: after,
      ),
    );
    await run.done;
    expect(File(after).existsSync(), isTrue);
  });

  test('renders a side by side preview clip with sound', () async {
    final clip = p.join(directory.path, 'clip.mp4');
    final builder = FfmpegCommandBuilder(
      analysis: tapeAnalysis,
      settings: .preset(Medium.vhs, Strength.strong),
      stabilizer: stabilizer,
      temporaryDirectory: directory.path,
    );
    final run = await runner.run(
      builder.previewClipPlan(
        position: const Duration(seconds: 1),
        length: const Duration(seconds: 2),
        outputPath: clip,
      ),
    );
    await run.done;
    final info = await analyzer.probe(clip);
    expect(info.duration.inMilliseconds, closeTo(2000, 150));
    expect(
      (info.width, info.height),
      (builder.geometry.width * 2, builder.geometry.height),
    );
    expect(info.hasAudio, isTrue);
  });

  test('reports the ffmpeg log when a run fails', () async {
    final run = await runner.start(['-i', 'missing.mp4', '-f', 'null', '-']);
    await expectLater(
      run.done,
      throwsA(
        isA<FfmpegException>().having(
          (error) => error.log,
          'log',
          contains('missing.mp4'),
        ),
      ),
    );
  });

  test('can be cancelled', () async {
    final run = await runner.start([
      '-f',
      'lavfi',
      '-i',
      'testsrc2=size=1920x1080:rate=30',
      '-f',
      'null',
      '-',
    ]);
    run.cancel();
    await expectLater(run.done, throwsA(isA<FfmpegCancelledException>()));
  });
}
