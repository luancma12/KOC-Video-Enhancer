import 'package:open_video_enhancer/src/engine/video_analyzer.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:test/test.dart';

const _info = VideoInfo(
  path: 'tape.mov',
  duration: Duration(minutes: 10),
  width: 852,
  height: 480,
  frameRateNumerator: 30,
  frameRateDenominator: 1,
);

const _log = '''
[Parsed_cropdetect_0 @ 0x1] x1:0 x2:451 y1:0 y2:355 w:452 h:356 x:0 y:0 pts:1 t:0.03 limit:0.094118 crop=452:356:0:0
[Parsed_cropdetect_0 @ 0x1] x1:0 x2:473 y1:0 y2:355 w:474 h:356 x:0 y:0 pts:2 t:0.06 limit:0.094118 crop=474:356:0:0
[Parsed_idet_1 @ 0x2] Repeated Fields: Neither:   120 Top:     0 Bottom:     0
[Parsed_idet_1 @ 0x2] Single frame detection: TFF:     0 BFF:     0 Progressive:   110 Undetermined:    10
[Parsed_idet_1 @ 0x2] Multi frame detection: TFF:     1 BFF:     0 Progressive:   117 Undetermined:     2
''';

SampleMeasurement _sample({
  CropRect? crop,
  int interlaced = 0,
  int progressive = 120,
  int unique = 120,
}) {
  return SampleMeasurement(
    crop: crop,
    interlacedFrames: interlaced,
    progressiveFrames: progressive,
    totalFrames: interlaced + progressive,
    uniqueFrames: unique,
  );
}

void main() {
  group('VideoInfo.fromProbeJson', () {
    test('reads the video and audio streams', () {
      final info = VideoInfo.fromProbeJson('tape.mov', {
        'streams': [
          {
            'codec_type': 'video',
            'codec_name': 'h264',
            'width': 720,
            'height': 576,
            'avg_frame_rate': '25/1',
            'sample_aspect_ratio': '16:15',
            'field_order': 'tt',
            'color_space': 'bt470bg',
          },
          {'codec_type': 'audio', 'codec_name': 'pcm_s16le'},
        ],
        'format': {'duration': '61.5'},
      });
      expect(info.width, 720);
      expect(info.height, 576);
      expect(info.frameRate, 25);
      expect(info.sampleAspectRatio, closeTo(1.0667, 0.001));
      expect(info.duration, const Duration(seconds: 61, milliseconds: 500));
      expect(info.audioCodec, 'pcm_s16le');
      expect(info.colorSpace, 'bt470bg');
    });

    test('reads the size of a frame that is stored on its side', () {
      VideoInfo info(Map<String, Object?> rotation) =>
          VideoInfo.fromProbeJson('phone.mov', {
            'streams': [
              {
                'codec_type': 'video',
                'width': 1920,
                'height': 1080,
                'avg_frame_rate': '30/1',
                'sample_aspect_ratio': '4:3',
                ...rotation,
              },
              {'codec_type': 'audio', 'codec_name': 'aac', 'channels': 2},
            ],
            'format': {'duration': '10'},
          });
      final upright = info({
        'side_data_list': [
          {'side_data_type': 'Display Matrix', 'rotation': -90},
        ],
      });
      expect((upright.width, upright.height), (1080, 1920));
      expect(upright.sampleAspectRatio, closeTo(0.75, 0.001));
      expect(upright.audioChannels, 2);
      final tagged = info({
        'tags': {'rotate': '270'},
      });
      expect((tagged.width, tagged.height), (1080, 1920));
      final upsideDown = info({
        'side_data_list': [
          {'rotation': 180},
        ],
      });
      expect((upsideDown.width, upsideDown.height), (1920, 1080));
    });

    test('ignores cover art and unknown values', () {
      final info = VideoInfo.fromProbeJson('film.mp4', {
        'streams': [
          {
            'codec_type': 'video',
            'width': 100,
            'height': 100,
            'disposition': {'attached_pic': 1},
          },
          {
            'codec_type': 'video',
            'width': 1440,
            'height': 1080,
            'avg_frame_rate': '0/0',
            'r_frame_rate': '20/1',
            'sample_aspect_ratio': 'N/A',
            'color_space': 'unknown',
          },
        ],
        'format': {'duration': '10'},
      });
      expect(info.width, 1440);
      expect(info.frameRate, 20);
      expect(info.sampleAspectRatio, 1);
      expect(info.colorSpace, isNull);
      expect(info.hasAudio, isFalse);
    });

    test('rejects files without video', () {
      expect(
        () => VideoInfo.fromProbeJson('song.mp3', {
          'streams': [
            {'codec_type': 'audio', 'codec_name': 'mp3'},
          ],
        }),
        throwsFormatException,
      );
    });
  });

  group('SampleMeasurement.fromLog', () {
    test('takes the last crop and the multi frame field statistics', () {
      final sample = SampleMeasurement.fromLog(_log, uniqueFrames: 100);
      expect(sample.crop, const CropRect(width: 474, height: 356, x: 0, y: 0));
      expect(sample.interlacedFrames, 1);
      expect(sample.progressiveFrames, 117);
      expect(sample.totalFrames, 120);
      expect(sample.uniqueFrames, 100);
    });

    test('has no crop when the sample is black', () {
      final sample = SampleMeasurement.fromLog(
        'w:-852 h:-480 x:0 y:0 crop=-852:-480:852:480',
        uniqueFrames: 1,
      );
      expect(sample.crop, isNull);
    });
  });

  group('VideoAnalyzer.combine', () {
    test('joins the picture areas of all samples', () {
      final analysis = VideoAnalyzer.combine(_info, [
        _sample(crop: const CropRect(width: 218, height: 356, x: 238, y: 0)),
        _sample(crop: const CropRect(width: 474, height: 300, x: 0, y: 20)),
        _sample(),
      ]);
      expect(
        analysis.crop,
        const CropRect(width: 474, height: 356, x: 0, y: 0),
      );
    });

    test('reports no crop when the picture fills the frame', () {
      final analysis = VideoAnalyzer.combine(_info, [
        _sample(crop: const CropRect(width: 848, height: 480, x: 2, y: 0)),
      ]);
      expect(analysis.crop, isNull);
    });

    test('finds the cadence of repeated frames', () {
      final analysis = VideoAnalyzer.combine(_info, [
        _sample(unique: 100),
        _sample(unique: 101),
        _sample(unique: 100),
        _sample(unique: 12),
      ]);
      expect(analysis.duplicateCycle, 6);
    });

    test('does not mistake still pictures for a cadence', () {
      final analysis = VideoAnalyzer.combine(_info, [
        _sample(),
        _sample(unique: 100),
        _sample(unique: 3),
        _sample(),
      ]);
      expect(analysis.duplicateCycle, isNull);
    });

    test('detects interlacing by majority', () {
      final interlaced = VideoAnalyzer.combine(_info, [
        _sample(interlaced: 100, progressive: 20),
        _sample(interlaced: 10, progressive: 110),
        _sample(interlaced: 110, progressive: 10),
      ]);
      final progressive = VideoAnalyzer.combine(_info, [_sample()]);
      final noisy = VideoAnalyzer.combine(_info, [
        const SampleMeasurement(interlacedFrames: 20, totalFrames: 120),
      ]);
      expect(interlaced.interlaced, isTrue);
      expect(progressive.interlaced, isFalse);
      expect(noisy.interlaced, isFalse);
    });
  });

  group('TapeSample', () {
    TapeSample sample({
      double picture = 10,
      double color = 1,
      double bottom = 5,
      double level = 100,
      double middle = 10,
    }) => TapeSample(
      pictureLuma: picture,
      pictureColor: color,
      bottomLuma: bottom,
      bottomLevel: level,
      middleLuma: middle,
    );

    test('averages the statistics of every region over the frames', () {
      final tape = TapeSample.fromLog('''
[metadata@picture @ 0x1] lavfi.signalstats.YDIF=8
[metadata@picture @ 0x1] lavfi.signalstats.UDIF=1
[metadata@picture @ 0x1] lavfi.signalstats.VDIF=3
[metadata@bottom @ 0x2] lavfi.signalstats.YAVG=90.5
[metadata@bottom @ 0x2] lavfi.signalstats.YDIF=12
[metadata@middle @ 0x3] lavfi.signalstats.YDIF=4
[metadata@picture @ 0x1] lavfi.signalstats.YDIF=10
[metadata@picture @ 0x1] lavfi.signalstats.UDIF=2
[metadata@picture @ 0x1] lavfi.signalstats.VDIF=2
[metadata@bottom @ 0x2] lavfi.signalstats.YAVG=89.5
[metadata@bottom @ 0x2] lavfi.signalstats.YDIF=14
[metadata@middle @ 0x3] lavfi.signalstats.YDIF=6
[Parsed_signalstats_1 @ 0x4] lavfi.signalstats.YDIF=99
''');
      expect(tape.pictureLuma, 9);
      expect(tape.pictureColor, 2);
      expect(tape.bottomLuma, 13);
      expect(tape.bottomLevel, 90);
      expect(tape.middleLuma, 5);
    });

    test('takes the median ratios of the samples', () {
      final signs = TapeSample.combine([
        sample(color: 2, bottom: 12),
        sample(color: 3, bottom: 15),
        sample(color: 0.5, bottom: 4),
      ])!;
      expect(signs.colorNoise, 0.2);
      expect(signs.bottomUnrest, 1.2);
      expect(signs.hasTapeColorNoise, isTrue);
      expect(signs.hasHeadSwitching, isTrue);
    });

    test('leaves out still samples and black bottom bands', () {
      final signs = TapeSample.combine([
        sample(picture: 0.2, color: 0.2, middle: 0.5, bottom: 3),
        sample(color: 0.7, bottom: 30, level: 16),
        sample(color: 0.7, bottom: 6),
      ])!;
      expect(signs.colorNoise, closeTo(0.07, 1e-9));
      expect(signs.bottomUnrest, closeTo(0.6, 1e-9));
      expect(signs.hasTapeColorNoise, isFalse);
      expect(signs.hasHeadSwitching, isFalse);
    });

    test('tells nothing when every sample is still', () {
      expect(TapeSample.combine([sample(picture: 0, middle: 0)]), isNull);
      expect(TapeSample.combine(const []), isNull);
    });
  });
}
