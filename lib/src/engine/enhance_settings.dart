import 'package:open_video_enhancer/src/engine/looks.dart';

/// The medium a movie was originally recorded on, which names one of the
/// built-in presets.
enum Medium {
  film('8 mm film'),
  film16('16 mm film'),
  vhs('VHS'),
  video8('Video8 and Hi8'),
  dv('DV'),
  dvd('DVD'),
  digitalCamera('Early digital camera'),
  recent('Phone or recent camera');

  const Medium(this.label);

  final String label;

  bool get isFilm => this == film || this == film16;
}

/// How far a preset is allowed to move away from the source material.
enum Strength {
  gentle('Gentle'),
  balanced('Balanced'),
  strong('Strong');

  const Strength(this.label);

  final String label;
}

enum DenoiseQuality {
  fast('Fast'),
  balanced('Balanced'),
  best('Best'),

  /// Follows the movement between frames with VapourSynth, which removes
  /// much more grain without smearing what moves.
  motion('Motion compensated');

  const DenoiseQuality(this.label);

  final String label;
}

enum DeinterlaceMode {
  auto('Automatic'),
  on('Always'),
  off('Never');

  const DeinterlaceMode(this.label);

  final String label;
}

/// What fills the edges that a steadied picture moves away from.
enum StabilizeEdges {
  zoom('Zoom in'),
  fill('Fill in'),
  black('Leave black');

  const StabilizeEdges(this.label);

  final String label;
}

/// How far the picture is turned, clockwise.
enum Rotation {
  none('None', 0),
  clockwise('90° clockwise', 90),
  upsideDown('180°', 180),
  counterclockwise('90° counterclockwise', 270);

  const Rotation(this.label, this.degrees);

  final String label;
  final int degrees;

  /// Whether the picture turns on its side, which swaps its width and
  /// height.
  bool get turnsSideways => degrees == 90 || degrees == 270;
}

/// The shape the whole frame is shown in, which corrects a movie whose
/// pixels are stored with the wrong shape.
enum DisplayAspect {
  original('As stored', null),
  ratio4x3('4:3', 4 / 3),
  ratio16x9('16:9', 16 / 9);

  const DisplayAspect(this.label, this.ratio);

  final String label;

  /// The width of the frame divided by its height, null to keep the shape
  /// the movie is stored with.
  final double? ratio;
}

/// The frame rate a film was shot at, which plays it back at the speed it
/// was recorded with when it was scanned at another frame rate.
enum FilmSpeed {
  asStored('As stored', null),
  fps16('16 frames per second', 16),
  fps18('18 frames per second', 18),
  fps24('24 frames per second', 24);

  const FilmSpeed(this.label, this.framesPerSecond);

  final String label;

  /// The frame rate the film was shot at, null to keep the frame rate the
  /// movie is stored with.
  final int? framesPerSecond;
}

/// Which channels of the sound are kept, for a recording with one silent or
/// noisy channel.
enum SoundChannels {
  asRecorded('As recorded'),
  left('Left only'),
  right('Right only'),
  mix('Mix both');

  const SoundChannels(this.label);

  final String label;
}

/// Which notches remove the hum of the power grid and its overtones.
enum MainsHum {
  off('Off', null),
  automatic('Automatic', null),
  hz50('50 Hz', 50),
  hz60('60 Hz', 60);

  const MainsHum(this.label, this.frequency);

  final String label;

  /// The frequency of the grid, null when it is not chosen by hand.
  final int? frequency;
}

/// How the volume of the sound is adjusted.
enum Loudness {
  off('Off'),
  match('Match'),
  evenOut('Even out');

  const Loudness(this.label);

  final String label;
}

enum OutputHeight {
  original('Original', null),
  h720('720p', 720),
  h1080('1080p', 1080),
  h1440('1440p', 1440),
  h2160('2160p', 2160);

  const OutputHeight(this.label, this.pixels);

  final String label;
  final int? pixels;
}

enum VideoCodec {
  h264('H.264', 'mp4'),
  hevc('HEVC', 'mp4'),
  h264Hardware('H.264 (hardware)', 'mp4'),
  hevcHardware('HEVC (hardware)', 'mp4'),
  proRes('ProRes 422 HQ', 'mov');

  const VideoCodec(this.label, this.fileExtension);

  final String label;
  final String fileExtension;
}

enum EncodeSpeed {
  fast('Fast'),
  balanced('Balanced'),
  slow('Smallest file');

  const EncodeSpeed(this.label);

  final String label;
}

/// Every knob of the enhancement pipeline.
///
/// Amounts are integers from 0 to 100, adjustments are integers from -100 to
/// 100 and trims are percentages of the picture size.
class EnhanceSettings {
  const EnhanceSettings({
    this.autoCrop = true,
    this.trimLeft = 0,
    this.trimTop = 0,
    this.trimRight = 0,
    this.trimBottom = 0,
    this.deinterlace = DeinterlaceMode.auto,
    this.rotation = Rotation.none,
    this.mirror = false,
    this.displayAspect = DisplayAspect.original,
    this.removeDuplicateFrames = true,
    this.recordedAt = FilmSpeed.asStored,
    this.stabilize = 0,
    this.stabilizeEdges = StabilizeEdges.zoom,
    this.denoise = 0,
    this.denoiseQuality = DenoiseQuality.balanced,
    this.chromaDenoise = 0,
    this.deblock = 0,
    this.dustRemoval = 0,
    this.deflicker = false,
    this.restoreColors = 0,
    this.autoWhiteBalance = 0,
    this.autoLevels = 0,
    this.brightness = 0,
    this.contrast = 0,
    this.saturation = 0,
    this.midtones = 0,
    this.warmth = 0,
    this.outputHeight = OutputHeight.original,
    this.learnedUpscale = 0,
    this.sharpen = 0,
    this.clarity = 0,
    this.keepTexture = 0,
    this.grain = 0,
    this.look = Look.none,
    this.lookStrength = 100,
    this.customLut = '',
    this.channels = SoundChannels.asRecorded,
    this.removeRumble = false,
    this.mainsHum = MainsHum.off,
    this.hissReduction = 0,
    this.removeLineWhistle = false,
    this.quietPauses = false,
    this.loudness = Loudness.off,
    this.codec = VideoCodec.h264,
    this.quality = 50,
    this.speed = EncodeSpeed.balanced,
  });

  /// A starting point tuned for [medium].
  ///
  /// The presets clean up what the medium added by accident (noise, chroma
  /// smear, compression blocks) and keep what makes it recognizable (grain,
  /// frame rate, softness, color palette). For the sound they remove rumble,
  /// hum and hiss and match the loudness, and the strong presets also quiet
  /// the pauses.
  ///
  /// With [motionCompensation] available the presets that benefit from it
  /// remove the noise with [DenoiseQuality.motion], which needs less help
  /// from texture, color noise removal and added grain.
  factory EnhanceSettings.preset(
    Medium medium,
    Strength strength, {
    bool motionCompensation = false,
  }) {
    final picture =
        (motionCompensation ? _motionPicturePreset(medium, strength) : null) ??
        _picturePreset(medium, strength);
    return picture.copyWith(
      removeRumble: true,
      mainsHum: MainsHum.automatic,
      hissReduction: switch (medium) {
        .film || .film16 => [20, 40, 60],
        .vhs => [25, 60, 80],
        .video8 => [20, 50, 70],
        .dv => [15, 35, 60],
        .dvd => [10, 30, 50],
        .digitalCamera => [15, 35, 55],
        .recent => [5, 20, 40],
      }[strength.index],
      removeLineWhistle: medium == .vhs || medium == .video8,
      quietPauses: !medium.isFilm && strength == .strong,
      loudness: Loudness.match,
    );
  }

  static EnhanceSettings? _motionPicturePreset(
    Medium medium,
    Strength strength,
  ) {
    return switch (medium) {
      .film => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 20,
          denoise: 35,
          denoiseQuality: DenoiseQuality.motion,
          deflicker: true,
          keepTexture: 10,
          restoreColors: 50,
          grain: 4,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 40,
          denoise: 55,
          denoiseQuality: DenoiseQuality.motion,
          deflicker: true,
          restoreColors: 85,
          clarity: 10,
          sharpen: 20,
          grain: 3,
        ),
        .strong => const EnhanceSettings(
          stabilize: 70,
          denoise: 90,
          denoiseQuality: DenoiseQuality.motion,
          deflicker: true,
          restoreColors: 100,
          clarity: 25,
          sharpen: 30,
          grain: 3,
          outputHeight: OutputHeight.h1440,
        ),
      },
      .film16 => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 15,
          denoise: 25,
          denoiseQuality: DenoiseQuality.motion,
          deflicker: true,
          keepTexture: 15,
          restoreColors: 50,
          grain: 3,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 30,
          denoise: 45,
          denoiseQuality: DenoiseQuality.motion,
          deflicker: true,
          keepTexture: 5,
          restoreColors: 85,
          clarity: 10,
          sharpen: 15,
          grain: 2,
        ),
        .strong => const EnhanceSettings(
          stabilize: 55,
          denoise: 75,
          denoiseQuality: DenoiseQuality.motion,
          deflicker: true,
          restoreColors: 100,
          clarity: 20,
          sharpen: 25,
          grain: 2,
          outputHeight: OutputHeight.h1440,
        ),
      },
      .vhs || .video8 || .dv || .dvd || .digitalCamera || .recent => null,
    };
  }

  static EnhanceSettings _picturePreset(Medium medium, Strength strength) {
    return switch (medium) {
      .film => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 20,
          denoise: 30,
          deflicker: true,
          keepTexture: 30,
          restoreColors: 50,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 40,
          denoise: 55,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 30,
          deflicker: true,
          keepTexture: 15,
          restoreColors: 85,
          clarity: 10,
          sharpen: 20,
          grain: 6,
        ),
        .strong => const EnhanceSettings(
          stabilize: 70,
          denoise: 80,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 50,
          deflicker: true,
          restoreColors: 100,
          clarity: 25,
          sharpen: 30,
          grain: 10,
          outputHeight: OutputHeight.h1440,
        ),
      },
      .film16 => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 15,
          denoise: 20,
          deflicker: true,
          keepTexture: 35,
          restoreColors: 50,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 30,
          denoise: 40,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 20,
          deflicker: true,
          keepTexture: 20,
          restoreColors: 85,
          clarity: 10,
          sharpen: 15,
          grain: 4,
        ),
        .strong => const EnhanceSettings(
          stabilize: 55,
          denoise: 65,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 40,
          deflicker: true,
          keepTexture: 5,
          restoreColors: 100,
          clarity: 20,
          sharpen: 25,
          grain: 6,
          outputHeight: OutputHeight.h1440,
        ),
      },
      .vhs => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 20,
          trimBottom: 6,
          denoise: 15,
          chromaDenoise: 30,
          deblock: 20,
          keepTexture: 30,
          autoLevels: 10,
          outputHeight: OutputHeight.h720,
          sharpen: 10,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 35,
          trimBottom: 6,
          denoise: 30,
          chromaDenoise: 55,
          deblock: 35,
          keepTexture: 15,
          autoLevels: 20,
          saturation: 5,
          outputHeight: OutputHeight.h1080,
          clarity: 10,
          sharpen: 25,
          grain: 6,
        ),
        .strong => const EnhanceSettings(
          stabilize: 60,
          trimBottom: 6,
          denoise: 45,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 80,
          deblock: 55,
          keepTexture: 5,
          autoWhiteBalance: 15,
          autoLevels: 35,
          saturation: 8,
          outputHeight: OutputHeight.h1080,
          clarity: 25,
          sharpen: 40,
          grain: 10,
        ),
      },
      .dv => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 20,
          denoise: 10,
          deblock: 20,
          keepTexture: 30,
          outputHeight: OutputHeight.h720,
          sharpen: 10,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 40,
          denoise: 20,
          chromaDenoise: 25,
          deblock: 35,
          keepTexture: 15,
          autoLevels: 10,
          outputHeight: OutputHeight.h1080,
          clarity: 10,
          sharpen: 25,
          grain: 4,
        ),
        .strong => const EnhanceSettings(
          stabilize: 70,
          denoise: 35,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 45,
          deblock: 55,
          keepTexture: 5,
          autoLevels: 25,
          outputHeight: OutputHeight.h1080,
          clarity: 20,
          sharpen: 40,
          grain: 6,
        ),
      },
      .video8 => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 20,
          trimBottom: 5,
          denoise: 12,
          chromaDenoise: 25,
          deblock: 15,
          keepTexture: 30,
          autoLevels: 10,
          outputHeight: OutputHeight.h720,
          sharpen: 8,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 35,
          trimBottom: 5,
          denoise: 25,
          chromaDenoise: 45,
          deblock: 30,
          keepTexture: 15,
          autoLevels: 15,
          saturation: 5,
          outputHeight: OutputHeight.h1080,
          clarity: 10,
          sharpen: 20,
          grain: 5,
        ),
        .strong => const EnhanceSettings(
          stabilize: 60,
          trimBottom: 5,
          denoise: 40,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 70,
          deblock: 50,
          keepTexture: 5,
          autoWhiteBalance: 10,
          autoLevels: 30,
          saturation: 8,
          outputHeight: OutputHeight.h1080,
          clarity: 20,
          sharpen: 35,
          grain: 8,
        ),
      },
      .dvd => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 15,
          denoise: 8,
          deblock: 30,
          keepTexture: 30,
          outputHeight: OutputHeight.h720,
          sharpen: 5,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 30,
          denoise: 15,
          chromaDenoise: 15,
          deblock: 50,
          keepTexture: 15,
          autoLevels: 10,
          outputHeight: OutputHeight.h1080,
          clarity: 10,
          sharpen: 20,
          grain: 3,
        ),
        .strong => const EnhanceSettings(
          stabilize: 55,
          denoise: 30,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 30,
          deblock: 70,
          keepTexture: 5,
          autoLevels: 20,
          outputHeight: OutputHeight.h1080,
          clarity: 20,
          sharpen: 30,
          grain: 5,
        ),
      },
      .digitalCamera => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 25,
          denoise: 15,
          chromaDenoise: 35,
          deblock: 30,
          keepTexture: 25,
          autoWhiteBalance: 10,
          autoLevels: 10,
          outputHeight: OutputHeight.h720,
          sharpen: 5,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 45,
          denoise: 30,
          chromaDenoise: 60,
          deblock: 50,
          keepTexture: 10,
          autoWhiteBalance: 20,
          autoLevels: 20,
          outputHeight: OutputHeight.h720,
          clarity: 10,
          sharpen: 15,
          grain: 3,
        ),
        .strong => const EnhanceSettings(
          stabilize: 75,
          denoise: 50,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 85,
          deblock: 70,
          autoWhiteBalance: 30,
          autoLevels: 30,
          outputHeight: OutputHeight.h1080,
          clarity: 15,
          sharpen: 25,
          grain: 4,
        ),
      },
      .recent => switch (strength) {
        .gentle => const EnhanceSettings(
          stabilize: 20,
          denoise: 5,
          keepTexture: 20,
        ),
        .balanced => const EnhanceSettings(
          stabilize: 40,
          denoise: 12,
          chromaDenoise: 10,
          keepTexture: 10,
          sharpen: 5,
        ),
        .strong => const EnhanceSettings(
          stabilize: 65,
          denoise: 25,
          denoiseQuality: DenoiseQuality.best,
          chromaDenoise: 20,
          autoLevels: 10,
          clarity: 10,
          sharpen: 10,
        ),
      },
    };
  }

  factory EnhanceSettings.fromJson(Map<String, Object?> json) {
    const defaults = EnhanceSettings();
    T pick<T extends Enum>(String key, List<T> values, T fallback) {
      final name = json[key];
      return values.firstWhere((v) => v.name == name, orElse: () => fallback);
    }

    int integer(String key, int fallback) =>
        (json[key] as num?)?.round() ?? fallback;
    double decimal(String key, double fallback) =>
        (json[key] as num?)?.toDouble() ?? fallback;
    bool flag(String key, bool fallback) => json[key] as bool? ?? fallback;

    return EnhanceSettings(
      autoCrop: flag('autoCrop', defaults.autoCrop),
      trimLeft: decimal('trimLeft', defaults.trimLeft),
      trimTop: decimal('trimTop', defaults.trimTop),
      trimRight: decimal('trimRight', defaults.trimRight),
      trimBottom: decimal('trimBottom', defaults.trimBottom),
      deinterlace: pick(
        'deinterlace',
        DeinterlaceMode.values,
        defaults.deinterlace,
      ),
      rotation: pick('rotation', Rotation.values, defaults.rotation),
      mirror: flag('mirror', defaults.mirror),
      displayAspect: pick(
        'displayAspect',
        DisplayAspect.values,
        defaults.displayAspect,
      ),
      removeDuplicateFrames: flag(
        'removeDuplicateFrames',
        defaults.removeDuplicateFrames,
      ),
      recordedAt: pick('recordedAt', FilmSpeed.values, defaults.recordedAt),
      stabilize: integer('stabilize', defaults.stabilize),
      stabilizeEdges: pick(
        'stabilizeEdges',
        StabilizeEdges.values,
        defaults.stabilizeEdges,
      ),
      denoise: integer('denoise', defaults.denoise),
      denoiseQuality: pick(
        'denoiseQuality',
        DenoiseQuality.values,
        defaults.denoiseQuality,
      ),
      chromaDenoise: integer('chromaDenoise', defaults.chromaDenoise),
      deblock: integer('deblock', defaults.deblock),
      dustRemoval: integer('dustRemoval', defaults.dustRemoval),
      deflicker: flag('deflicker', defaults.deflicker),
      restoreColors: integer('restoreColors', defaults.restoreColors),
      autoWhiteBalance: integer('autoWhiteBalance', defaults.autoWhiteBalance),
      autoLevels: integer('autoLevels', defaults.autoLevels),
      brightness: integer('brightness', defaults.brightness),
      contrast: integer('contrast', defaults.contrast),
      saturation: integer('saturation', defaults.saturation),
      midtones: integer('midtones', defaults.midtones),
      warmth: integer('warmth', defaults.warmth),
      outputHeight: pick(
        'outputHeight',
        OutputHeight.values,
        defaults.outputHeight,
      ),
      learnedUpscale: integer('learnedUpscale', defaults.learnedUpscale),
      sharpen: integer('sharpen', defaults.sharpen),
      clarity: integer('clarity', defaults.clarity),
      keepTexture: integer('keepTexture', defaults.keepTexture),
      grain: integer('grain', defaults.grain),
      look: pick('look', Look.values, defaults.look),
      lookStrength: integer('lookStrength', defaults.lookStrength),
      customLut: switch (json['customLut']) {
        final String path => path,
        _ => defaults.customLut,
      },
      channels: pick('channels', SoundChannels.values, defaults.channels),
      removeRumble: flag('removeRumble', defaults.removeRumble),
      mainsHum: pick('mainsHum', MainsHum.values, defaults.mainsHum),
      hissReduction: integer('hissReduction', defaults.hissReduction),
      removeLineWhistle: flag('removeLineWhistle', defaults.removeLineWhistle),
      quietPauses: flag('quietPauses', defaults.quietPauses),
      loudness: pick('loudness', Loudness.values, defaults.loudness),
      codec: pick('codec', VideoCodec.values, defaults.codec),
      quality: integer('quality', defaults.quality),
      speed: pick('speed', EncodeSpeed.values, defaults.speed),
    );
  }

  final bool autoCrop;
  final double trimLeft;
  final double trimTop;
  final double trimRight;
  final double trimBottom;
  final DeinterlaceMode deinterlace;

  /// How far the picture is turned, after deinterlacing and before
  /// anything else, so that the black borders and the trims are those of
  /// the turned picture.
  final Rotation rotation;

  /// Whether the turned picture is flipped from left to right.
  final bool mirror;

  /// The shape the whole frame is shown in.
  final DisplayAspect displayAspect;

  final bool removeDuplicateFrames;

  /// The frame rate the film was shot at, which slows down or speeds up the
  /// picture and the sound to the speed they were recorded with.
  final FilmSpeed recordedAt;
  final int stabilize;
  final StabilizeEdges stabilizeEdges;

  final int denoise;
  final DenoiseQuality denoiseQuality;
  final int chromaDenoise;
  final int deblock;
  final int dustRemoval;
  final bool deflicker;

  /// How strongly the colors and the brightness range of every shot are
  /// restored from what was measured in it. 0 turns it off.
  final int restoreColors;

  final int autoWhiteBalance;
  final int autoLevels;
  final int brightness;
  final int contrast;
  final int saturation;
  final int midtones;
  final int warmth;

  final OutputHeight outputHeight;

  /// How much of the enlargement Real-ESRGAN draws, mixed with the ordinary
  /// enlargement. 0 turns it off.
  final int learnedUpscale;

  final int sharpen;
  final int clarity;

  final int keepTexture;
  final int grain;

  /// The filter that gives the finished picture a look.
  final Look look;

  /// How strongly [look] is applied, from 0 to 100.
  final int lookStrength;

  /// The `.cube` file that [Look.custom] applies, empty when none was
  /// chosen. It is kept while another filter is chosen.
  final String customLut;

  /// Which channels of the sound are kept.
  final SoundChannels channels;

  final bool removeRumble;
  final MainsHum mainsHum;
  final int hissReduction;
  final bool removeLineWhistle;
  final bool quietPauses;
  final Loudness loudness;

  final VideoCodec codec;
  final int quality;
  final EncodeSpeed speed;

  EnhanceSettings copyWith({
    bool? autoCrop,
    double? trimLeft,
    double? trimTop,
    double? trimRight,
    double? trimBottom,
    DeinterlaceMode? deinterlace,
    Rotation? rotation,
    bool? mirror,
    DisplayAspect? displayAspect,
    bool? removeDuplicateFrames,
    FilmSpeed? recordedAt,
    int? stabilize,
    StabilizeEdges? stabilizeEdges,
    int? denoise,
    DenoiseQuality? denoiseQuality,
    int? chromaDenoise,
    int? deblock,
    int? dustRemoval,
    bool? deflicker,
    int? restoreColors,
    int? autoWhiteBalance,
    int? autoLevels,
    int? brightness,
    int? contrast,
    int? saturation,
    int? midtones,
    int? warmth,
    OutputHeight? outputHeight,
    int? learnedUpscale,
    int? sharpen,
    int? clarity,
    int? keepTexture,
    int? grain,
    Look? look,
    int? lookStrength,
    String? customLut,
    SoundChannels? channels,
    bool? removeRumble,
    MainsHum? mainsHum,
    int? hissReduction,
    bool? removeLineWhistle,
    bool? quietPauses,
    Loudness? loudness,
    VideoCodec? codec,
    int? quality,
    EncodeSpeed? speed,
  }) {
    return EnhanceSettings(
      autoCrop: autoCrop ?? this.autoCrop,
      trimLeft: trimLeft ?? this.trimLeft,
      trimTop: trimTop ?? this.trimTop,
      trimRight: trimRight ?? this.trimRight,
      trimBottom: trimBottom ?? this.trimBottom,
      deinterlace: deinterlace ?? this.deinterlace,
      rotation: rotation ?? this.rotation,
      mirror: mirror ?? this.mirror,
      displayAspect: displayAspect ?? this.displayAspect,
      removeDuplicateFrames:
          removeDuplicateFrames ?? this.removeDuplicateFrames,
      recordedAt: recordedAt ?? this.recordedAt,
      stabilize: stabilize ?? this.stabilize,
      stabilizeEdges: stabilizeEdges ?? this.stabilizeEdges,
      denoise: denoise ?? this.denoise,
      denoiseQuality: denoiseQuality ?? this.denoiseQuality,
      chromaDenoise: chromaDenoise ?? this.chromaDenoise,
      deblock: deblock ?? this.deblock,
      dustRemoval: dustRemoval ?? this.dustRemoval,
      deflicker: deflicker ?? this.deflicker,
      restoreColors: restoreColors ?? this.restoreColors,
      autoWhiteBalance: autoWhiteBalance ?? this.autoWhiteBalance,
      autoLevels: autoLevels ?? this.autoLevels,
      brightness: brightness ?? this.brightness,
      contrast: contrast ?? this.contrast,
      saturation: saturation ?? this.saturation,
      midtones: midtones ?? this.midtones,
      warmth: warmth ?? this.warmth,
      outputHeight: outputHeight ?? this.outputHeight,
      learnedUpscale: learnedUpscale ?? this.learnedUpscale,
      sharpen: sharpen ?? this.sharpen,
      clarity: clarity ?? this.clarity,
      keepTexture: keepTexture ?? this.keepTexture,
      grain: grain ?? this.grain,
      look: look ?? this.look,
      lookStrength: lookStrength ?? this.lookStrength,
      customLut: customLut ?? this.customLut,
      channels: channels ?? this.channels,
      removeRumble: removeRumble ?? this.removeRumble,
      mainsHum: mainsHum ?? this.mainsHum,
      hissReduction: hissReduction ?? this.hissReduction,
      removeLineWhistle: removeLineWhistle ?? this.removeLineWhistle,
      quietPauses: quietPauses ?? this.quietPauses,
      loudness: loudness ?? this.loudness,
      codec: codec ?? this.codec,
      quality: quality ?? this.quality,
      speed: speed ?? this.speed,
    );
  }

  Map<String, Object?> toJson() => {
    'autoCrop': autoCrop,
    'trimLeft': trimLeft,
    'trimTop': trimTop,
    'trimRight': trimRight,
    'trimBottom': trimBottom,
    'deinterlace': deinterlace.name,
    'rotation': rotation.name,
    'mirror': mirror,
    'displayAspect': displayAspect.name,
    'removeDuplicateFrames': removeDuplicateFrames,
    'recordedAt': recordedAt.name,
    'stabilize': stabilize,
    'stabilizeEdges': stabilizeEdges.name,
    'denoise': denoise,
    'denoiseQuality': denoiseQuality.name,
    'chromaDenoise': chromaDenoise,
    'deblock': deblock,
    'dustRemoval': dustRemoval,
    'deflicker': deflicker,
    'restoreColors': restoreColors,
    'autoWhiteBalance': autoWhiteBalance,
    'autoLevels': autoLevels,
    'brightness': brightness,
    'contrast': contrast,
    'saturation': saturation,
    'midtones': midtones,
    'warmth': warmth,
    'outputHeight': outputHeight.name,
    'learnedUpscale': learnedUpscale,
    'sharpen': sharpen,
    'clarity': clarity,
    'keepTexture': keepTexture,
    'grain': grain,
    'look': look.name,
    'lookStrength': lookStrength,
    'customLut': customLut,
    'channels': channels.name,
    'removeRumble': removeRumble,
    'mainsHum': mainsHum.name,
    'hissReduction': hissReduction,
    'removeLineWhistle': removeLineWhistle,
    'quietPauses': quietPauses,
    'loudness': loudness.name,
    'codec': codec.name,
    'quality': quality,
    'speed': speed.name,
  };

  @override
  bool operator ==(Object other) =>
      other is EnhanceSettings &&
      _values(this).indexed.every((e) => e.$2 == _values(other)[e.$1]);

  @override
  int get hashCode => Object.hashAll(_values(this));

  static List<Object?> _values(EnhanceSettings s) => s.toJson().values.toList();
}

/// Settings that the user saved under a name of their own.
class SavedPreset {
  const SavedPreset(this.name, this.settings);

  factory SavedPreset.fromJson(Map<String, Object?> json) => SavedPreset(
    json['name']! as String,
    EnhanceSettings.fromJson(json['settings']! as Map<String, Object?>),
  );

  final String name;
  final EnhanceSettings settings;

  Map<String, Object?> toJson() => {
    'name': name,
    'settings': settings.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      other is SavedPreset && other.name == name && other.settings == settings;

  @override
  int get hashCode => Object.hash(name, settings);
}
