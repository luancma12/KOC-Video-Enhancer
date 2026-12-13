import 'package:open_video_enhancer/src/engine/enhance_settings.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';

/// The built-in preset that most likely fits a movie, and why.
class PresetSuggestion {
  const PresetSuggestion(
    this.medium,
    this.sign, {
    this.frameRate = 0,
    this.height = 0,
    this.codec = '',
  });

  /// Looks at the file and at the measured picture of [analysis].
  ///
  /// Signs that only one medium leaves, such as DV video or the torn bottom
  /// rows of a tape, come before signs that several media share. Color
  /// noise only counts in standard definition, because film grain has as
  /// much of it as a tape.
  factory PresetSuggestion.forMovie(VideoAnalysis analysis) {
    final info = analysis.info;
    final tape = analysis.tape;
    final height = analysis.pictureHeight;
    final frameRate = info.frameRate.round();
    final cameraCodec = _cameraCodecs[info.videoCodec];
    if (info.videoCodec == 'dvvideo') {
      return const PresetSuggestion(.dv, .dvVideo);
    }
    if (info.frameRate < 24.5 && !info.hasAudio) {
      return PresetSuggestion(.film, .silentFilm, frameRate: frameRate);
    }
    if (info.frameRate > 15.5 && info.frameRate < 23.5) {
      return PresetSuggestion(.film, .soundFilm, frameRate: frameRate);
    }
    if (tape != null && tape.hasHeadSwitching) {
      return const PresetSuggestion(.vhs, .headSwitching);
    }
    if (height <= 480 && info.frameRate <= 15.5) {
      return PresetSuggestion(
        .digitalCamera,
        .slowCamera,
        frameRate: frameRate,
      );
    }
    if (height <= 480 && cameraCodec != null) {
      return PresetSuggestion(.digitalCamera, .cameraCodec, codec: cameraCodec);
    }
    if (height <= 576 && tape != null && tape.hasTapeColorNoise) {
      return const PresetSuggestion(.vhs, .tapeColorNoise);
    }
    if (info.videoCodec == 'mpeg2video') {
      return const PresetSuggestion(.dvd, .mpeg2);
    }
    if (height >= 720) {
      return PresetSuggestion(.recent, .sharp, height: height);
    }
    if (tape == null) {
      return const PresetSuggestion(.vhs, .standardDefinition);
    }
    return const PresetSuggestion(.dv, .standardDefinitionWithoutTape);
  }

  /// The codecs that early digital cameras and phones stored their movies
  /// in, by the name ffprobe gives them.
  static const _cameraCodecs = {
    'mjpeg': 'Motion JPEG',
    'mpeg4': 'MPEG-4',
    'msmpeg4v2': 'MPEG-4',
    'msmpeg4v3': 'MPEG-4',
    'h263': 'H.263',
  };

  final Medium medium;

  /// What gave the medium away.
  final SuggestionSign sign;

  /// The frame rate of the movie, for the signs that name it.
  final int frameRate;

  /// The height of the picture, for [SuggestionSign.sharp].
  final int height;

  /// The name of the codec, for [SuggestionSign.cameraCodec].
  final String codec;

  /// One sentence in English that tells the user what gave the medium away.
  String get reason => switch (sign) {
    .dvVideo => 'The file holds DV video.',
    .silentFilm => 'Silent at $frameRate frames per second, like a film scan.',
    .soundFilm => 'Runs at $frameRate frames per second, like sound film.',
    .headSwitching =>
      'The bottom rows tear like the head switching of a video tape.',
    .slowCamera =>
      'A small picture at $frameRate frames per second, like an early '
          'digital camera.',
    .cameraCodec =>
      'A small picture stored as $codec, like an early digital camera.',
    .tapeColorNoise =>
      'The colors are as noisy as those of an analog video tape.',
    .mpeg2 => 'The file holds MPEG-2 video, like a DVD.',
    .sharp => 'A sharp picture of $height lines without signs of tape.',
    .standardDefinition =>
      'A standard definition picture, which most often comes from VHS.',
    .standardDefinitionWithoutTape =>
      'A standard definition picture without signs of tape, like DV.',
  };
}

/// The sign in a movie that a [PresetSuggestion] is based on.
enum SuggestionSign {
  dvVideo,
  silentFilm,
  soundFilm,
  headSwitching,
  slowCamera,
  cameraCodec,
  tapeColorNoise,
  mpeg2,
  sharp,
  standardDefinition,
  standardDefinitionWithoutTape,
}
