import 'dart:math' as math;
import 'dart:typed_data';

import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_command_builder.dart';
import 'package:open_video_enhancer/src/engine/sound_analysis.dart';
import 'package:open_video_enhancer/src/engine/sound_cleanup.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:test/test.dart';

const _info = VideoInfo(
  path: 'tape.mov',
  duration: Duration(minutes: 10),
  width: 852,
  height: 480,
  frameRateNumerator: 30,
  frameRateDenominator: 1,
  audioCodec: 'aac',
  audioSampleRate: 48000,
);

const _sound = SoundAnalysis(
  noiseFloor: -41,
  quietStretch: (start: Duration(seconds: 2824), length: Duration(seconds: 4)),
  humFrequency: 50,
);

const _profile = [
  10.310496,
  10.158037,
  8.300114,
  5.701756,
  3.101577,
  1.011775,
  -0.28187,
  -0.719996,
  -0.469654,
  0.075686,
  0.296137,
  -0.654603,
  -3.849254,
  -10.586952,
  -22.39325,
];

const _profileText =
    '10.310496 10.158037 8.300114 5.701756 3.101577 1.011775 -0.281870 '
    '-0.719996 -0.469654 0.075686 0.296137 -0.654603 -3.849254 -10.586952 '
    '-22.393250';

const _loudness = {
  'input_i': '-12.32',
  'input_tp': '0.48',
  'input_lra': '21.50',
  'input_thresh': '-25.22',
  'target_offset': '-0.12',
};

/// The chain the owner listened to and approved for the VHS tape.
const _approvedChain =
    'highpass=f=80:poles=2,'
    'bandreject=f=50:width_type=q:w=25,bandreject=f=100:width_type=q:w=25,'
    'bandreject=f=150:width_type=q:w=25,bandreject=f=200:width_type=q:w=25,'
    'bandreject=f=250:width_type=q:w=25,bandreject=f=300:width_type=q:w=25,'
    'bandreject=f=350:width_type=q:w=25,bandreject=f=400:width_type=q:w=25,'
    'bandreject=f=450:width_type=q:w=25,bandreject=f=500:width_type=q:w=25,'
    "afftdn=nr=16.0:nf=-28.6:nt=c:bn='$_profileText',"
    'bandreject=f=15625:width_type=q:w=30,'
    'loudnorm=I=-16:TP=-1.5:LRA=50:measured_I=-12.32:measured_TP=0.48'
    ':measured_LRA=21.50:measured_thresh=-25.22:offset=-0.12:linear=true,'
    'aresample=48000';

SoundCleanup _cleanup(
  EnhanceSettings settings, {
  VideoInfo info = _info,
  SoundAnalysis? sound = _sound,
}) => SoundCleanup(settings: settings, info: info, sound: sound);

String _valueAfter(List<String> arguments, String option) =>
    arguments[arguments.indexOf(option) + 1];

/// A second of a comb of sines at the multiples of [grid] up to [highest],
/// over white noise, sampled at [rate].
Float32List _stretch({
  required int seed,
  int? grid,
  int highest = 250,
  double toneAmplitude = 0.005,
  double noiseAmplitude = 0.01,
  List<double> extraTones = const [],
  int rate = SoundAnalysis.humSampleRate,
}) {
  final random = math.Random(seed);
  return Float32List.fromList([
    for (var k = 0; k < rate; k++)
      noiseAmplitude * (2 * random.nextDouble() - 1) +
          [
            if (grid != null)
              for (var f = grid; f <= highest; f += grid) f.toDouble(),
            ...extraTones,
          ].fold(
            0.0,
            (sum, f) =>
                sum + toneAmplitude * math.sin(2 * math.pi * f * k / rate),
          ),
  ]);
}

void main() {
  group('measuring the noise', () {
    test('reads the window levels in order, with silence as -inf', () {
      const output = '''
frame:0    pts:0       pts_time:0
lavfi.astats.Overall.RMS_level=-55.821462
frame:1    pts:12000   pts_time:0.25
lavfi.astats.Overall.RMS_level=-inf
frame:2    pts:24000   pts_time:0.5
lavfi.astats.Overall.RMS_level=-12.5
''';
      expect(SoundAnalysis.parseLevels(output), [
        -55.821462,
        double.negativeInfinity,
        -12.5,
      ]);
    });

    test('takes the tenth percentile of the finite levels as the floor', () {
      final levels = [
        for (var i = 0; i < 20; i++) -20.0 - i,
        double.negativeInfinity,
        double.negativeInfinity,
      ];
      expect(SoundAnalysis.floorOf(levels), -37);
      expect(SoundAnalysis.floorOf([double.negativeInfinity]), isNull);
      expect(SoundAnalysis.floorOf([]), isNull);
    });

    test('finds the longest quiet run and caps it at four seconds', () {
      final levels = [
        ...List.filled(8, -20.0),
        ...List.filled(6, -40.0),
        -20.0,
        ...List.filled(24, -42.0),
        -10.0,
      ];
      expect(SoundAnalysis.quietRun(levels, -41), (start: 15, count: 16));
    });

    test('accepts a one second run and nothing shorter', () {
      final second = [-20.0, ...List.filled(4, -40.0), -20.0];
      expect(SoundAnalysis.quietRun(second, -41), (start: 1, count: 4));
      final shorter = [-20.0, ...List.filled(3, -40.0), -20.0];
      expect(SoundAnalysis.quietRun(shorter, -41), isNull);
    });

    test('does not count digital silence as quiet', () {
      final levels = [
        ...List.filled(12, double.negativeInfinity),
        ...List.filled(12, -95.0),
        ...List.filled(5, -40.0),
      ];
      expect(SoundAnalysis.quietRun(levels, -41), (start: 24, count: 5));
    });

    test('spreads the hum stretches over pauses across the movie', () {
      final levels = [
        for (var block = 0; block < 40; block++) ...[
          ...List.filled(8, -15.0),
          ...List.filled(4, -41.0),
        ],
      ];
      final runs = SoundAnalysis.humRuns(levels, -41);
      expect(runs, hasLength(SoundAnalysis.humWindowCount));
      for (final run in runs) {
        expect(levels.getRange(run, run + 4), everyElement(-41.0));
      }
      expect(runs.first, lessThan(levels.length / 10));
      expect(runs.last, greaterThan(levels.length * 0.9));
      expect(SoundAnalysis.humRuns(List.filled(20, -15.0), -41), isEmpty);
    });
  });

  group('detecting hum', () {
    test('finds a 50 Hz comb', () {
      final stretches = [
        for (var seed = 0; seed < 6; seed++) _stretch(seed: seed, grid: 50),
      ];
      expect(SoundAnalysis.detectHum(stretches, 2000), 50);
    });

    test('finds a 60 Hz comb', () {
      final stretches = [
        for (var seed = 0; seed < 6; seed++)
          _stretch(seed: seed, grid: 60, highest: 240),
      ];
      expect(SoundAnalysis.detectHum(stretches, 2000), 60);
    });

    test('finds nothing in plain noise', () {
      final stretches = [
        for (var seed = 0; seed < 6; seed++) _stretch(seed: seed),
      ];
      expect(SoundAnalysis.detectHum(stretches, 2000), isNull);
    });

    test('ignores single tones and tones that both grids share', () {
      final stretches = [
        for (var seed = 0; seed < 6; seed++)
          _stretch(seed: seed, extraTones: const [150, 300, 600]),
      ];
      expect(SoundAnalysis.detectHum(stretches, 2000), isNull);
    });

    test('needs a comb that stands out of the noise', () {
      final stretches = [
        for (var seed = 0; seed < 6; seed++)
          _stretch(seed: seed, grid: 50, toneAmplitude: 0.0002),
      ];
      expect(SoundAnalysis.detectHum(stretches, 2000), isNull);
      expect(SoundAnalysis.detectHum([], 2000), isNull);
    });
  });

  group('the noise profile', () {
    test('is read from the last profile in the debug log', () {
      final log =
          '[Parsed_afftdn_1 @ 0x1] bn=1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 \n'
          '[Parsed_afftdn_1 @ 0x1] bn=$_profileText \n'
          '[out_0_0 @ 0x2] EOF on sink link out_0_0:default.\n';
      expect(SoundAnalysis.parseNoiseProfile(log), _profile);
    });

    test('is missing when the log has none or an incomplete one', () {
      expect(
        SoundAnalysis.parseNoiseProfile('size=N/A time=00:00:04.00'),
        isNull,
      );
      expect(
        SoundAnalysis.parseNoiseProfile('[afftdn @ 0x1] bn=1 2 3'),
        isNull,
      );
    });

    test('is captured by the sampling step', () {
      final step = _cleanup(EnhanceSettings.preset(.vhs, .balanced))
          .profileStep();
      expect(step.capture!('[afftdn @ 0x1] bn=$_profileText \n'), {
        SoundCleanup.profileKey: _profileText,
      });
      expect(step.capture!('no profile here'), isEmpty);
    });

    test('is sampled in the quiet stretch behind rumble and hum filters', () {
      final arguments = _cleanup(EnhanceSettings.preset(.vhs, .balanced))
          .profileStep()
          .arguments;
      expect(_valueAfter(arguments, '-ss'), '2824.000');
      expect(_valueAfter(arguments, '-t'), '4.000');
      expect(_valueAfter(arguments, '-v'), 'debug');
      final filters = _valueAfter(arguments, '-af');
      expect(filters, startsWith('highpass=f=80:poles=2,bandreject=f=50:'));
      expect(
        filters,
        endsWith(
          "bandreject=f=500:width_type=q:w=25,"
          "asendcmd=c='0 afftdn sn start; 3.750 afftdn sn stop',afftdn",
        ),
      );
    });
  });

  group('sound filters', () {
    test('remove rumble below 80 Hz', () {
      expect(SoundCleanup.rumbleFilter, 'highpass=f=80:poles=2');
    });

    test('notch out ten overtones of the hum', () {
      final filters = SoundCleanup.humFilters(60);
      expect(filters, hasLength(10));
      expect(filters.first, 'bandreject=f=60:width_type=q:w=25');
      expect(filters.last, 'bandreject=f=600:width_type=q:w=25');
    });

    test('reduce hiss relative to the noise floor', () {
      expect(
        SoundCleanup.hissFilter(60, -41, _profile),
        "afftdn=nr=16.0:nf=-28.6:nt=c:bn='$_profileText'",
      );
      expect(SoundCleanup.hissFilter(0, -41), 'afftdn=nr=4.0:nf=-37.0:nt=w');
      expect(SoundCleanup.hissFilter(100, -41), 'afftdn=nr=24.0:nf=-23.0:nt=w');
    });

    test('keep the hiss floor inside what afftdn accepts', () {
      expect(SoundCleanup.hissFilter(100, -10), contains(':nf=-20.0:'));
      expect(SoundCleanup.hissFilter(0, -120), contains(':nf=-80.0:'));
      expect(SoundCleanup.hissFilter(250, -41), startsWith('afftdn=nr=24.0'));
    });

    test('notch out the line whistle', () {
      expect(
        SoundCleanup.whistleFilter(15734),
        'bandreject=f=15734:width_type=q:w=30',
      );
    });

    test('quiet the pauses below the noise floor', () {
      expect(
        SoundCleanup.gateFilter(-41),
        'agate=threshold=0.00891:ratio=2:range=0.3:attack=10:release=400'
        ':knee=4',
      );
      expect(
        SoundCleanup.gateFilter(-44.4),
        startsWith('agate=threshold=0.00603:'),
      );
    });

    test('aim at -16 LUFS unless the peaks would pass -1.5 dBFS', () {
      expect(SoundCleanup.reachableLoudness(-12.32, 0.48), -16);
      expect(SoundCleanup.reachableLoudness(-22, -0.55), -23);
      expect(SoundCleanup.reachableLoudness(-21.97, -0.49), -23);
      expect(SoundCleanup.reachableLoudness(-22.0, -1.0), closeTo(-22.5, 1e-9));
      expect(SoundCleanup.reachableLoudness(-30, -20), -16);
    });

    test('shift the loudness by one gain from a measurement', () {
      expect(
        SoundCleanup.linearLoudnessFilter(_loudness),
        'loudnorm=I=-16:TP=-1.5:LRA=50:measured_I=-12.32:measured_TP=0.48'
        ':measured_LRA=21.50:measured_thresh=-25.22:offset=-0.12'
        ':linear=true,aresample=48000',
      );
      expect(
        SoundCleanup.linearLoudnessFilter({
          ..._loudness,
          'input_i': '-22.00',
          'input_tp': '-1.00',
        }),
        startsWith('loudnorm=I=-22.5:TP=-1.5:'),
      );
    });

    test('leave the loudness alone without a usable measurement', () {
      expect(SoundCleanup.linearLoudnessFilter({}), isNull);
      expect(
        SoundCleanup.linearLoudnessFilter({..._loudness}..remove('input_lra')),
        isNull,
      );
      expect(
        SoundCleanup.linearLoudnessFilter({..._loudness, 'input_i': '-inf'}),
        isNull,
      );
    });

    test('read the loudness summary of loudnorm', () {
      const log = '''
[Parsed_loudnorm_15 @ 0x600000a8c000]
{
	"input_i" : "-12.32",
	"input_tp" : "0.48",
	"input_lra" : "21.50",
	"input_thresh" : "-25.22",
	"output_i" : "-15.95",
	"output_tp" : "-3.20",
	"output_lra" : "20.10",
	"output_thresh" : "-28.85",
	"normalization_type" : "dynamic",
	"target_offset" : "-0.12"
}
''';
      expect(SoundCleanup.parseLoudness(log), _loudness);
    });
  });

  group('the sound cleanup', () {
    test('keeps the chosen channel on both sides, first', () {
      const stereo = VideoInfo(
        path: 'tape.mov',
        duration: Duration(minutes: 10),
        width: 852,
        height: 480,
        frameRateNumerator: 25,
        frameRateDenominator: 1,
        audioCodec: 'aac',
        audioSampleRate: 48000,
        audioChannels: 2,
      );
      final left = _cleanup(
        const EnhanceSettings(channels: SoundChannels.left, removeRumble: true),
        info: stereo,
      );
      expect(left.isActive, isTrue);
      expect(
        left.chain(const {}),
        'pan=stereo|c0=c0|c1=c0,${SoundCleanup.rumbleFilter}',
      );
      expect(
        _cleanup(
          const EnhanceSettings(channels: SoundChannels.mix),
          info: stereo,
        ).chain(const {}),
        'pan=stereo|c0=0.5*c0+0.5*c1|c1=0.5*c0+0.5*c1',
      );
      final sampled = _cleanup(
        const EnhanceSettings(channels: SoundChannels.right, hissReduction: 50),
        info: stereo,
      ).profileStep().arguments;
      expect(
        _valueAfter(sampled, '-af'),
        startsWith('pan=stereo|c0=c1|c1=c1,'),
      );
      // A sound with one channel, or an unknown number, is left alone.
      final mono = _cleanup(
        const EnhanceSettings(channels: SoundChannels.left),
      );
      expect(mono.isActive, isFalse);
    });

    test('changes the speed and the pitch last', () {
      final slower = SoundCleanup(
        settings: const EnhanceSettings(removeRumble: true),
        info: _info,
        speed: 25 / 18,
      );
      expect(
        slower.chain(const {}),
        '${SoundCleanup.rumbleFilter},'
        'aresample=48000,asetrate=34560,aresample=48000',
      );
      expect(
        SoundCleanup(
          settings: const EnhanceSettings(),
          info: _info,
          speed: 25 / 18,
        ).isActive,
        isTrue,
      );
    });

    test('reproduces the approved chain for the VHS balanced preset', () {
      expect(
        _cleanup(EnhanceSettings.preset(.vhs, .balanced))
            .chain({SoundCleanup.profileKey: _profileText, ..._loudness}),
        _approvedChain,
      );
    });

    test('evens out the volume before the loudness and gates before both', () {
      final chain = _cleanup(
        const EnhanceSettings(quietPauses: true, loudness: Loudness.evenOut),
      ).chain(_loudness)!;
      expect(
        chain,
        startsWith(
          'agate=threshold=0.00891:ratio=2:range=0.3:attack=10:release=400'
          ':knee=4,dynaudnorm=f=500:g=31:p=0.9:m=4:t=0.01,loudnorm=I=-16:',
        ),
      );
    });

    test('falls back to white noise without a profile', () {
      expect(
        _cleanup(EnhanceSettings.preset(.vhs, .balanced)).chain(_loudness),
        contains('afftdn=nr=16.0:nf=-28.6:nt=w,'),
      );
    });

    test('assumes a noise floor when the sound was not measured', () {
      final cleanup = _cleanup(
        const EnhanceSettings(hissReduction: 50, quietPauses: true),
        sound: null,
      );
      expect(cleanup.noiseFloor, SoundCleanup.assumedNoiseFloor);
      expect(cleanup.samplesProfile, isFalse);
      expect(cleanup.chain({}), startsWith('afftdn=nr=14.0:nf=-39.0:nt=w,'));
    });

    test('notches the detected or the chosen hum', () {
      expect(_cleanup(const EnhanceSettings()).humFrequency, isNull);
      expect(
        _cleanup(const EnhanceSettings(mainsHum: .automatic)).humFrequency,
        50,
      );
      expect(
        _cleanup(
          const EnhanceSettings(mainsHum: .automatic),
          sound: const SoundAnalysis(noiseFloor: -44),
        ).humFrequency,
        isNull,
      );
      expect(_cleanup(const EnhanceSettings(mainsHum: .hz60)).humFrequency, 60);
    });

    test('picks the whistle of the grid, or else of the frame rate', () {
      const silentGrid = SoundAnalysis(noiseFloor: -44);
      int whistle(MainsHum hum, SoundAnalysis? sound, (int, int) rate) =>
          _cleanup(
            EnhanceSettings(mainsHum: hum),
            sound: sound,
            info: VideoInfo(
              path: 'tape.mov',
              duration: const Duration(minutes: 1),
              width: 720,
              height: 576,
              frameRateNumerator: rate.$1,
              frameRateDenominator: rate.$2,
              audioCodec: 'aac',
            ),
          ).whistleFrequency;
      expect(whistle(.automatic, _sound, (30000, 1001)), 15625);
      expect(whistle(.hz60, _sound, (25, 1)), 15734);
      expect(whistle(.off, silentGrid, (25, 1)), 15625);
      expect(whistle(.off, silentGrid, (50, 1)), 15625);
      expect(whistle(.off, silentGrid, (30000, 1001)), 15734);
      expect(whistle(.automatic, null, (60000, 1001)), 15734);
    });

    test('leaves out a whistle above what the sample rate holds', () {
      const settings = EnhanceSettings(removeLineWhistle: true);
      expect(_cleanup(settings).chain({}), contains('f=15625'));
      expect(
        _cleanup(
          settings,
          info: const VideoInfo(
            path: 'tape.mov',
            duration: Duration(minutes: 1),
            width: 720,
            height: 576,
            frameRateNumerator: 25,
            frameRateDenominator: 1,
            audioCodec: 'pcm_s16le',
            audioSampleRate: 22050,
          ),
        ).chain({}),
        isNull,
      );
    });

    test('is inactive when nothing touches the sound', () {
      expect(_cleanup(const EnhanceSettings()).isActive, isFalse);
      expect(
        _cleanup(
          const EnhanceSettings(mainsHum: .automatic),
          sound: const SoundAnalysis(noiseFloor: -44),
        ).isActive,
        isFalse,
      );
      expect(
        _cleanup(const EnhanceSettings(loudness: Loudness.match)).isActive,
        isTrue,
      );
      expect(
        _cleanup(
          EnhanceSettings.preset(.film, .balanced),
          info: const VideoInfo(
            path: 'film.mp4',
            duration: Duration(minutes: 1),
            width: 1440,
            height: 1080,
            frameRateNumerator: 20,
            frameRateDenominator: 1,
          ),
        ).isActive,
        isFalse,
      );
    });
  });

  group('plans with sound', () {
    FfmpegCommandBuilder builder(
      EnhanceSettings settings, {
      SoundAnalysis? sound = _sound,
      TimeRange range = const TimeRange(),
    }) => FfmpegCommandBuilder(
      analysis: VideoAnalysis(info: _info, sound: sound),
      settings: settings,
      range: range,
    );

    test('sample the noise and measure the loudness before the export', () {
      final plan = builder(
        EnhanceSettings.preset(.vhs, .balanced).copyWith(stabilize: 0),
        range: const TimeRange(
          start: Duration(seconds: 1985),
          end: Duration(seconds: 2030),
        ),
      ).exportPlan('out.mp4');
      expect(plan.steps.map((step) => step.label), [
        SoundCleanup.profileLabel,
        SoundCleanup.loudnessLabel,
        FfmpegCommandBuilder.enhancingLabel,
      ]);
      expect(plan.total, const Duration(seconds: 45));
      expect(plan.temporaryFiles, isEmpty);

      final [profile, loudness, export] = plan.steps;
      expect(profile.capture, isNotNull);
      expect(loudness.capture, isNotNull);
      expect(export.capture, isNull);

      final measuring = loudness.argumentsWith({
        SoundCleanup.profileKey: _profileText,
      });
      expect(_valueAfter(measuring, '-ss'), '1985.000');
      expect(_valueAfter(measuring, '-t'), '45.000');
      expect(
        _valueAfter(measuring, '-af'),
        allOf(
          contains("nt=c:bn='$_profileText'"),
          endsWith(
            'bandreject=f=15625:width_type=q:w=30,'
            'loudnorm=I=-16:TP=-1.5:LRA=50:print_format=json',
          ),
        ),
      );
      expect(measuring, containsAllInOrder(['-f', 'null', '-']));
      expect(
        loudness.capture!('"input_i" : "-12.32",\n"target_offset" : "-0.12"'),
        {'input_i': '-12.32', 'target_offset': '-0.12'},
      );

      final arguments = export.argumentsWith({
        SoundCleanup.profileKey: _profileText,
        ..._loudness,
      });
      expect(_valueAfter(arguments, '-filter:a:0'), _approvedChain);
      expect(_valueAfter(arguments, '-c:a:0'), 'aac');
      expect(_valueAfter(arguments, '-b:a:0'), '192k');
      expect(_valueAfter(arguments, '-ar:a:0'), '48000');
    });

    test('measure the loudness of the previewed clip itself', () {
      final plan = builder(const EnhanceSettings(loudness: Loudness.evenOut))
          .previewClipPlan(
            position: const Duration(seconds: 60),
            length: const Duration(seconds: 5),
            outputPath: 'clip.mp4',
          );
      expect(plan.steps.map((step) => step.label), [
        SoundCleanup.loudnessLabel,
        FfmpegCommandBuilder.previewLabel,
      ]);
      final measuring = plan.steps.first.arguments;
      expect(_valueAfter(measuring, '-ss'), '60.000');
      expect(_valueAfter(measuring, '-t'), '5.000');
      expect(
        _valueAfter(measuring, '-af'),
        'dynaudnorm=f=500:g=31:p=0.9:m=4:t=0.01,'
        'loudnorm=I=-16:TP=-1.5:LRA=50:print_format=json',
      );
    });

    test('leave out the measuring steps for still previews', () {
      final plan = builder(EnhanceSettings.preset(.vhs, .strong))
          .previewFramePlan(
            position: const Duration(seconds: 60),
            beforePath: 'before.png',
            afterPath: 'after.png',
          );
      expect(
        plan.steps.map((step) => step.label),
        isNot(contains(SoundCleanup.loudnessLabel)),
      );
      expect(plan.steps.last.arguments, contains('-an'));
    });

    test('skip the noise sample without a quiet stretch or hiss reduction', () {
      List<String> labels(EnhanceSettings settings, SoundAnalysis sound) => [
        for (final step in builder(
          settings,
          sound: sound,
        ).exportPlan('o').steps)
          step.label,
      ];
      const noStretch = SoundAnalysis(noiseFloor: -41, humFrequency: 50);
      expect(labels(const EnhanceSettings(hissReduction: 40), noStretch), [
        FfmpegCommandBuilder.enhancingLabel,
      ]);
      expect(labels(const EnhanceSettings(removeRumble: true), _sound), [
        FfmpegCommandBuilder.enhancingLabel,
      ]);
    });

    test('copy the sound only when nothing touches it', () {
      final untouched = builder(
        const EnhanceSettings(mainsHum: .automatic),
        sound: const SoundAnalysis(noiseFloor: -44),
      ).exportPlan('out.mp4').steps.single.arguments;
      expect(_valueAfter(untouched, '-c:a:0'), 'copy');
      expect(untouched, isNot(contains('-filter:a:0')));

      final matched = builder(const EnhanceSettings(loudness: Loudness.match))
          .exportPlan('out.mp4')
          .steps
          .last
          .arguments;
      expect(_valueAfter(matched, '-c:a:0'), 'aac');
      expect(matched, isNot(contains('-filter:a:0')));
    });
  });
}
