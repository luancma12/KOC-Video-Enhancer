import 'dart:math' as math;

import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/ffmpeg_plan.dart';
import 'package:open_video_enhancer/src/engine/sound_analysis.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';

/// Translates the sound settings into ffmpeg filters that fit what was
/// measured in the sound of the movie.
///
/// The filters run in this order: keep the chosen channels, remove rumble,
/// notch out mains hum, reduce
/// hiss with a noise profile sampled from the quietest stretch, notch out the
/// line whistle, quiet the pauses, optionally even out the volume and finally
/// shift the loudness by one fixed gain. The gain is measured in a pass of
/// its own, because a loudness filter that adapts while it plays boosts hum
/// at the start and raises the pauses again. When the film plays at the
/// frame rate it was shot at, the sound is slowed down or sped up last, with
/// its pitch, the way it was recorded together with the film.
class SoundCleanup {
  const SoundCleanup({
    required this.settings,
    required this.info,
    this.sound,
    this.speed = 1,
  });

  final EnhanceSettings settings;
  final VideoInfo info;
  final SoundAnalysis? sound;

  /// How many times longer the sound plays than it is stored.
  final double speed;

  /// The sample rate the sound is changed in speed at and written with.
  static const _sampleRate = 48000;

  static const rumbleFilter = 'highpass=f=80:poles=2';
  static const evenOutFilter = 'dynaudnorm=f=500:g=31:p=0.9:m=4:t=0.01';

  /// The loudness the sound is brought to when its peaks allow it, in LUFS.
  static const loudnessTarget = -16.0;

  /// The highest true peak after the loudness is matched, in dBFS.
  static const truePeakLimit = -1.5;

  /// Lets a loudness range of up to 50 LU through untouched, which keeps
  /// `loudnorm` from compressing.
  static const loudnessRange = 50;

  static const loudnessMeasureFilter =
      'loudnorm=I=-16:TP=-1.5:LRA=50:print_format=json';

  /// The noise floor that is assumed when the sound could not be measured.
  static const assumedNoiseFloor = -50.0;

  static const profileLabel = 'Sampling the noise';
  static const loudnessLabel = 'Measuring the loudness';

  /// The name of the captured noise profile in the values of a plan.
  static const profileKey = 'noiseProfile';

  /// The names of the loudness measurements that `loudnorm` prints, which
  /// are captured under the same names.
  static const loudnessKeys = [
    'input_i',
    'input_tp',
    'input_lra',
    'input_thresh',
    'target_offset',
  ];

  static const _globalArguments = ['-hide_banner', '-y', '-nostdin'];

  /// Whether any sound setting changes the sound, which then has to be
  /// encoded again.
  bool get isActive =>
      info.hasAudio &&
      (_cleaningFilters(null).isNotEmpty ||
          settings.loudness != .off ||
          _changesSpeed);

  bool get _changesSpeed => speed != 1;

  /// Keeps the chosen channels of a sound with two or more, on both sides.
  /// Null when every channel is kept.
  String? get channelFilter {
    if ((info.audioChannels ?? 1) < 2) {
      return null;
    }
    return switch (settings.channels) {
      .asRecorded => null,
      .left => 'pan=stereo|c0=c0|c1=c0',
      .right => 'pan=stereo|c0=c1|c1=c1',
      .mix => 'pan=stereo|c0=0.5*c0+0.5*c1|c1=0.5*c0+0.5*c1',
    };
  }

  /// The frequency of the mains hum that is notched out, null when none is.
  int? get humFrequency => switch (settings.mainsHum) {
    .off => null,
    .automatic => sound?.humFrequency,
    .hz50 || .hz60 => settings.mainsHum.frequency,
  };

  /// The frequency of the whistle that the line scanning of a television or
  /// camera leaks into the sound: 15625 Hz in 50 Hz countries and 15734 Hz
  /// in 60 Hz countries. Without a known grid the frame rate tells.
  int get whistleFrequency {
    final grid = settings.mainsHum.frequency ?? sound?.humFrequency;
    if (grid != null) {
      return grid == 60 ? 15734 : 15625;
    }
    final rate = info.frameRate;
    final ntsc = [29.97, 59.94].any((n) => (rate - n).abs() < 0.01);
    return ntsc ? 15734 : 15625;
  }

  double get noiseFloor => sound?.noiseFloor ?? assumedNoiseFloor;

  /// Whether a plan samples the noise profile before it cleans the sound.
  bool get samplesProfile =>
      isActive && settings.hissReduction > 0 && sound?.quietStretch != null;

  /// Whether a plan measures the loudness of the cleaned sound before it
  /// writes it.
  bool get measuresLoudness => isActive && settings.loudness != .off;

  /// The complete sound filter chain with the noise profile and loudness in
  /// [values], or null when the sound is left untouched. Without a loudness
  /// measurement the loudness is left as it is.
  String? chain(PlanValues values) {
    if (!isActive) {
      return null;
    }
    final filters = [
      ..._cleaningFilters(profileOf(values)),
      if (settings.loudness != .off) ?linearLoudnessFilter(values),
      if (_changesSpeed) ...[
        'aresample=$_sampleRate',
        'asetrate=${(_sampleRate / speed).round()}',
        'aresample=$_sampleRate',
      ],
    ];
    return filters.isEmpty ? null : filters.join(',');
  }

  /// Samples the noise in the quietest stretch of the movie with the same
  /// filters in front that the hiss reduction has in front of it.
  FfmpegStep profileStep() {
    final stretch = sound!.quietStretch!;
    final stop = stretch.length - SoundAnalysis.window;
    return FfmpegStep(
      label: profileLabel,
      duration: stretch.length,
      weight: 0.1,
      arguments: [
        ..._globalArguments,
        '-v',
        'debug',
        if (stretch.start > Duration.zero) ...['-ss', _seconds(stretch.start)],
        '-t',
        _seconds(stretch.length),
        '-i',
        info.path,
        '-map',
        '0:a:0',
        '-af',
        [
          ..._beforeHiss,
          "asendcmd=c='0 afftdn sn start; ${_seconds(stop)} afftdn sn stop'",
          'afftdn',
        ].join(','),
        ..._nullOutput,
      ],
      capture: (log) => {
        if (SoundAnalysis.parseNoiseProfile(log) case final profile?)
          profileKey: profile.map((band) => band.toStringAsFixed(6)).join(' '),
      },
    );
  }

  /// Measures the loudness of the cleaned sound of [input], which lasts
  /// [length].
  FfmpegStep loudnessStep(List<String> input, Duration length) {
    return FfmpegStep.dependent(
      label: loudnessLabel,
      duration: length,
      weight: 0.05,
      arguments: (values) => [
        ..._globalArguments,
        ...input,
        '-map',
        '0:a:0',
        '-af',
        [
          ..._cleaningFilters(profileOf(values)),
          loudnessMeasureFilter,
        ].join(','),
        ..._nullOutput,
      ],
      capture: parseLoudness,
    );
  }

  /// The noise profile that a plan captured, null when it has none.
  static List<double>? profileOf(PlanValues values) {
    final text = values[profileKey];
    if (text == null) {
      return null;
    }
    final bands = text.trim().split(' ').map(double.tryParse).toList();
    if (bands.length != SoundAnalysis.profileBands ||
        bands.any((band) => band == null)) {
      return null;
    }
    return bands.cast<double>();
  }

  /// Reads the measurements from the summary that `loudnorm` prints with
  /// `print_format=json`.
  static PlanValues parseLoudness(String log) => {
    for (final match in _loudnessPattern.allMatches(log)) match[1]!: match[2]!,
  };

  static final _loudnessPattern = RegExp(
    '"(${loudnessKeys.join('|')})"\\s*:\\s*"([^"]*)"',
  );

  static List<String> humFilters(int frequency) => [
    for (var overtone = 1; overtone <= 10; overtone++)
      'bandreject=f=${overtone * frequency}:width_type=q:w=25',
  ];

  /// Reduces hiss by `4 + 0.2 a` dB where the noise stands `4 + 0.14 a` dB
  /// above [noiseFloor], for an [amount] `a` from 0 to 100. Without a
  /// [profile] `afftdn` assumes white noise.
  static String hissFilter(
    int amount,
    double noiseFloor, [
    List<double>? profile,
  ]) {
    final clamped = amount.clamp(0, 100);
    final reduction = 4 + 0.2 * clamped;
    final floor = (noiseFloor + 4 + 0.14 * clamped).clamp(-80.0, -20.0);
    final noise = profile == null
        ? 'nt=w'
        : "nt=c:bn='${profile.map((band) => band.toStringAsFixed(6)).join(' ')}'";
    return 'afftdn=nr=${reduction.toStringAsFixed(1)}'
        ':nf=${floor.toStringAsFixed(1)}:$noise';
  }

  static String whistleFilter(int frequency) =>
      'bandreject=f=$frequency:width_type=q:w=30';

  /// Halves the level of everything below [noiseFloor], by at most 10 dB.
  static String gateFilter(double noiseFloor) =>
      'agate=threshold=${math.pow(10, noiseFloor / 20).toStringAsFixed(5)}'
      ':ratio=2:range=0.3:attack=10:release=400:knee=4';

  /// The loudness that a single gain can reach without pushing the true
  /// peak above [truePeakLimit]: [loudnessTarget] when the peaks allow it
  /// and less otherwise. Rounded down to a tenth, so that rounding never
  /// crosses the limit and makes `loudnorm` fall back to adapting.
  static double reachableLoudness(double inputLoudness, double inputPeak) {
    final limit = inputLoudness - inputPeak + truePeakLimit;
    return (math.min(loudnessTarget, limit) * 10).floor() / 10;
  }

  /// Shifts the loudness by one gain, from the measurements in [values].
  /// Null when they are missing or the sound is silent.
  static String? linearLoudnessFilter(PlanValues values) {
    final measured = [for (final key in loudnessKeys) values[key]];
    if (measured.any((value) => value == null)) {
      return null;
    }
    final loudness = double.tryParse(values['input_i']!);
    final peak = double.tryParse(values['input_tp']!);
    if (loudness == null ||
        peak == null ||
        !loudness.isFinite ||
        !peak.isFinite) {
      return null;
    }
    final target = reachableLoudness(loudness, peak);
    final targetText = target == target.roundToDouble()
        ? '${target.round()}'
        : target.toStringAsFixed(1);
    return 'loudnorm=I=$targetText:TP=$truePeakLimit:LRA=$loudnessRange'
        ':measured_I=${values['input_i']}:measured_TP=${values['input_tp']}'
        ':measured_LRA=${values['input_lra']}'
        ':measured_thresh=${values['input_thresh']}'
        ':offset=${values['target_offset']}:linear=true,aresample=48000';
  }

  List<String> get _beforeHiss => [
    ?channelFilter,
    if (settings.removeRumble) rumbleFilter,
    if (humFrequency case final frequency?) ...humFilters(frequency),
  ];

  bool get _whistleFits =>
      (info.audioSampleRate ?? 48000) > 2 * whistleFrequency;

  /// Every filter in front of the loudness filter.
  List<String> _cleaningFilters(List<double>? profile) => [
    ..._beforeHiss,
    if (settings.hissReduction > 0)
      hissFilter(settings.hissReduction, noiseFloor, profile),
    if (settings.removeLineWhistle && _whistleFits)
      whistleFilter(whistleFrequency),
    if (settings.quietPauses) gateFilter(noiseFloor),
    if (settings.loudness == .evenOut) evenOutFilter,
  ];

  static const _nullOutput = [
    '-progress',
    'pipe:1',
    '-nostats',
    '-f',
    'null',
    '-',
  ];

  static String _seconds(Duration duration) =>
      (duration.inMicroseconds / 1e6).toStringAsFixed(3);
}
