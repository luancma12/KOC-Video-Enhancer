import 'dart:io';

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/ui/split_compare.dart';
import 'package:video_player/video_player.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';

/// The large area that compares the original with the enhanced picture, as a
/// still frame or as a short moving clip.
class PreviewPane extends StatelessWidget {
  const PreviewPane({required this.controller, super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final geometry = controller.builder?.geometry;
    final frame = controller.frame;
    final clip = controller.clip;
    final clipProgress = controller.clipProgress;
    final l10n = context.l10n;
    return ColoredBox(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (controller.isAnalyzing)
            _BusyMessage(l10n.measuringMovie)
          else if (clip != null && clip.frames.isNotEmpty)
            FrameClipPreview(key: ValueKey(clip.path), clip: clip)
          else if (clip != null)
            ClipPreview(key: ValueKey(clip.path), clip: clip)
          else if (frame != null && geometry != null)
            SplitCompare(
              aspectRatio: geometry.width / geometry.height,
              before: _FramePicture(frame.beforePath),
              after: _FramePicture(frame.afterPath),
            )
          else
            _BusyMessage(l10n.renderingFirstPreview),
          if (clipProgress != null)
            _ClipProgress(
              fraction: clipProgress.fraction,
              label: progressLabel(l10n, clipProgress.label),
            )
          else if (controller.isRenderingFrame && frame != null)
            const Positioned(top: 12, right: 12, child: _Spinner()),
        ],
      ),
    );
  }
}

/// Plays a [PreviewClip] in a loop behind a [SplitCompare].
class ClipPreview extends StatefulWidget {
  const ClipPreview({required this.clip, super.key});

  final PreviewClip clip;

  @override
  State<ClipPreview> createState() => _ClipPreviewState();
}

class _ClipPreviewState extends State<ClipPreview> {
  late final VideoPlayerController _player;

  @override
  void initState() {
    super.initState();
    _player = VideoPlayerController.file(File(widget.clip.path));
    _start();
  }

  Future<void> _start() async {
    await _player.initialize();
    if (!mounted) {
      return;
    }
    await _player.setLooping(true);
    await _player.play();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _player,
      builder: (context, value, _) {
        if (!value.isInitialized) {
          return _BusyMessage(context.l10n.loadingClip);
        }
        return Stack(
          fit: StackFit.expand,
          children: [
            SplitCompare(
              aspectRatio: widget.clip.aspectRatio,
              before: _ClipHalf(Alignment.centerLeft, VideoPlayer(_player)),
              after: _ClipHalf(Alignment.centerRight, VideoPlayer(_player)),
            ),
            _PlayButton(
              isPlaying: value.isPlaying,
              onPressed: value.isPlaying ? _player.pause : _player.play,
            ),
          ],
        );
      },
    );
  }
}

/// Plays the pictures of a [PreviewClip] in a loop behind a [SplitCompare],
/// without sound, where no video player is available.
class FrameClipPreview extends StatefulWidget {
  const FrameClipPreview({required this.clip, super.key});

  final PreviewClip clip;

  @override
  State<FrameClipPreview> createState() => _FrameClipPreviewState();
}

class _FrameClipPreviewState extends State<FrameClipPreview>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_tick);
  var _index = 0;
  var _played = Duration.zero;
  var _elapsed = Duration.zero;
  var _precached = false;

  @override
  void initState() {
    super.initState();
    _ticker.start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precached) {
      _precached = true;
      for (final frame in widget.clip.frames) {
        precacheImage(FileImage(File(frame)), context);
      }
    }
  }

  void _tick(Duration elapsed) {
    _elapsed = elapsed;
    final frames = widget.clip.frames.length;
    final index =
        ((_played + elapsed).inMicroseconds *
            PreviewClip.frameRate ~/
            Duration.microsecondsPerSecond) %
        frames;
    if (index != _index) {
      setState(() => _index = index);
    }
  }

  void _toggle() {
    setState(() {
      if (_ticker.isActive) {
        _ticker.stop();
        _played += _elapsed;
        _elapsed = Duration.zero;
      } else {
        _ticker.start();
      }
    });
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final frame = _FramePicture(widget.clip.frames[_index]);
    return Stack(
      fit: StackFit.expand,
      children: [
        SplitCompare(
          aspectRatio: widget.clip.aspectRatio,
          before: _ClipHalf(Alignment.centerLeft, frame),
          after: _ClipHalf(Alignment.centerRight, frame),
        ),
        _PlayButton(isPlaying: _ticker.isActive, onPressed: _toggle),
      ],
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton({required this.isPlaying, required this.onPressed});

  final bool isPlaying;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 12,
      left: 12,
      child: IconButton.filledTonal(
        tooltip: isPlaying ? context.l10n.pause : context.l10n.play,
        onPressed: onPressed,
        icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
      ),
    );
  }
}

/// Shows the left or the right half of a side by side clip, stretched over
/// the whole available area.
class _ClipHalf extends StatelessWidget {
  const _ClipHalf(this.alignment, this.child);

  final Alignment alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        return ClipRect(
          child: OverflowBox(
            alignment: alignment,
            minWidth: size.width * 2,
            maxWidth: size.width * 2,
            minHeight: size.height,
            maxHeight: size.height,
            child: child,
          ),
        );
      },
    );
  }
}

class _FramePicture extends StatelessWidget {
  const _FramePicture(this.path);

  final String path;

  @override
  Widget build(BuildContext context) {
    return Image.file(
      File(path),
      fit: BoxFit.fill,
      gaplessPlayback: true,
      filterQuality: FilterQuality.medium,
      errorBuilder: (context, error, stackTrace) => const SizedBox.expand(),
    );
  }
}

class _BusyMessage extends StatelessWidget {
  const _BusyMessage(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          const _Spinner(),
          Text(message, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _ClipProgress extends StatelessWidget {
  const _ClipProgress({required this.fraction, this.label});

  final double fraction;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black54,
      child: Center(
        child: SizedBox(
          width: 280,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Text(
                label ?? context.l10n.renderingPreviewClip,
                style: const TextStyle(color: Colors.white),
              ),
              LinearProgressIndicator(value: fraction),
            ],
          ),
        ),
      ),
    );
  }
}

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: 24,
      child: CircularProgressIndicator(strokeWidth: 3),
    );
  }
}
