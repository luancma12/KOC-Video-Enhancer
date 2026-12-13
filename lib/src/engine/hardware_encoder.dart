import 'dart:async';
import 'dart:io';

import 'package:open_video_enhancer/src/engine/enhance_settings.dart';

/// The families of encoders that run on a graphics processor, in the order
/// they are tried. Which one works depends on the computer and on how ffmpeg
/// was built: VideoToolbox on macOS, NVENC on NVIDIA, Quick Sync on Intel
/// and AMF on AMD graphics.
enum HardwareEncoder {
  videoToolbox('videotoolbox'),
  nvenc('nvenc'),
  qsv('qsv'),
  amf('amf');

  const HardwareEncoder(this.suffix);

  /// What ffmpeg puts after `h264_` and `hevc_` in the name of the encoder.
  final String suffix;

  /// How long one encoder may take to encode the probe frames, which
  /// includes starting the driver for the first time.
  static const probeTimeout = Duration(seconds: 15);

  /// Whether [codec] is one of the codecs that are encoded in hardware.
  static bool encodes(VideoCodec codec) =>
      codec == VideoCodec.h264Hardware || codec == VideoCodec.hevcHardware;

  /// The ffmpeg name of the encoder of this family for [codec], which is
  /// [VideoCodec.h264Hardware] or [VideoCodec.hevcHardware].
  String encoderFor(VideoCodec codec) =>
      '${codec == VideoCodec.hevcHardware ? 'hevc' : 'h264'}_$suffix';

  /// The encoder arguments for [codec]. [quality] goes from 0 to 100 like
  /// the quality setting, and [crf] is the constant rate factor that the
  /// software encoder would get for it.
  List<String> arguments(
    VideoCodec codec, {
    required int quality,
    required int crf,
    required EncodeSpeed speed,
  }) {
    final hevc = codec == VideoCodec.hevcHardware;
    final level = hevc ? crf + 3 : crf;
    return [
      '-c:v',
      encoderFor(codec),
      ...switch (this) {
        videoToolbox => [
          '-q:v',
          '${(35 + quality * 0.5).round()}',
          '-allow_sw',
          '1',
        ],
        nvenc => [
          '-preset',
          switch (speed) {
            .fast => 'p3',
            .balanced => 'p5',
            .slow => 'p7',
          },
          '-tune',
          'hq',
          '-rc',
          'vbr',
          '-cq',
          '$level',
          '-b:v',
          '0',
        ],
        qsv => [
          '-preset',
          switch (speed) {
            .fast => 'veryfast',
            .balanced => 'medium',
            .slow => 'veryslow',
          },
          '-global_quality',
          '$level',
        ],
        amf => [
          '-quality',
          switch (speed) {
            .fast => 'speed',
            .balanced => 'balanced',
            .slow => 'quality',
          },
          '-rc',
          'cqp',
          '-qp_i',
          '$level',
          '-qp_p',
          '$level',
          if (!hevc) ...['-qp_b', '$level'],
        ],
      },
      if (hevc) ...['-tag:v', 'hvc1'] else ...['-profile:v', 'high'],
    ];
  }

  /// Finds, for [VideoCodec.h264Hardware] and [VideoCodec.hevcHardware],
  /// the first family whose encoder encodes a few frames with [ffmpeg] on
  /// this computer. A codec that no family encodes is left out.
  static Future<Map<VideoCodec, HardwareEncoder>> probe(
    String ffmpeg, {
    Duration timeout = probeTimeout,
  }) async {
    final found = <VideoCodec, HardwareEncoder>{};
    for (final codec in const [
      VideoCodec.h264Hardware,
      VideoCodec.hevcHardware,
    ]) {
      for (final family in values) {
        if (await family._encodes(ffmpeg, codec, timeout)) {
          found[codec] = family;
          break;
        }
      }
    }
    return found;
  }

  Future<bool> _encodes(
    String ffmpeg,
    VideoCodec codec,
    Duration timeout,
  ) async {
    try {
      final process = await Process.start(ffmpeg, [
        '-hide_banner',
        '-loglevel',
        'error',
        '-f',
        'lavfi',
        '-i',
        'color=c=gray:s=256x256:r=25',
        '-frames:v',
        '5',
        // Like the exports, which end their filters in this format and
        // leave converting it to what the encoder takes to ffmpeg.
        '-vf',
        'format=yuv420p',
        ...arguments(codec, quality: 50, crf: 21, speed: EncodeSpeed.balanced),
        '-f',
        'null',
        '-',
      ]);
      unawaited(process.stdout.drain<void>());
      unawaited(process.stderr.drain<void>());
      final exitCode = await process.exitCode.timeout(
        timeout,
        onTimeout: () {
          process.kill(ProcessSignal.sigkill);
          return -1;
        },
      );
      return exitCode == 0;
    } on ProcessException {
      return false;
    }
  }
}
