import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/app_controller.dart';
import 'package:open_video_enhancer/src/engine/video_info.dart';
import 'package:open_video_enhancer/src/ui/format.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';

/// Picks the moment that is previewed and the part of the movie that is
/// exported.
class TimelineBar extends StatelessWidget {
  const TimelineBar({required this.controller, super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final duration = controller.analysis?.info.duration ?? Duration.zero;
    final position = controller.position;
    final range = controller.range;
    final last = math.max(0, duration.inMilliseconds - 1000).toDouble();
    final isRenderingClip = controller.clipProgress != null;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(formatDuration(position)),
              Expanded(
                child: Slider(
                  value: position.inMilliseconds.toDouble().clamp(0, last),
                  max: math.max(last, 1),
                  onChanged: (value) =>
                      controller.seek(Duration(milliseconds: value.round())),
                ),
              ),
              Text(formatDuration(duration)),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              _Limited(
                maxWidth: 220,
                child: controller.clip == null
                    ? FilledButton.tonalIcon(
                        onPressed: isRenderingClip
                            ? null
                            : controller.renderClip,
                        icon: const Icon(Icons.play_arrow),
                        label: _Label(
                          l10n.playPreview(
                            controller.previewClipLength.inSeconds,
                          ),
                        ),
                      )
                    : FilledButton.tonalIcon(
                        onPressed: controller.closeClip,
                        icon: const Icon(Icons.image_outlined),
                        label: _Label(l10n.backToStillFrame),
                      ),
              ),
              Expanded(
                child: Text(
                  range.isEmpty
                      ? l10n.exportingWholeMovie
                      : l10n.exportingRange(
                          formatDuration(range.startOr(Duration.zero)),
                          formatDuration(range.end ?? duration),
                        ),
                  textAlign: TextAlign.end,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              _Limited(
                child: OutlinedButton(
                  onPressed: () => controller.setRange(
                    TimeRange(
                      start: position,
                      end: range.end != null && range.end! > position
                          ? range.end
                          : null,
                    ),
                  ),
                  child: _Label(l10n.startHere),
                ),
              ),
              _Limited(
                child: OutlinedButton(
                  onPressed: () => controller.setRange(
                    TimeRange(
                      start: range.start != null && range.start! < position
                          ? range.start
                          : null,
                      end: position,
                    ),
                  ),
                  child: _Label(l10n.endHere),
                ),
              ),
              IconButton(
                tooltip: l10n.exportWholeMovie,
                onPressed: range.isEmpty
                    ? null
                    : () => controller.setRange(const TimeRange()),
                icon: const Icon(Icons.clear),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Keeps a button from taking more than [maxWidth], so that long
/// translations shorten its label instead of overflowing the row.
class _Limited extends StatelessWidget {
  const _Limited({required this.child, this.maxWidth = 150});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: maxWidth),
    child: child,
  );
}

/// A button label on one line, shortened with an ellipsis when it is too
/// long.
class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, maxLines: 1, overflow: TextOverflow.ellipsis);
}
