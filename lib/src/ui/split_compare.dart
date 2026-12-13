import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';

/// Shows [before] and [after] on top of each other, divided by a vertical
/// line that can be dragged. The picture can be zoomed with a pinch or the
/// scroll wheel and moved by dragging, and the divider stays where it is on
/// screen while the picture moves underneath.
class SplitCompare extends StatefulWidget {
  const SplitCompare({
    required this.before,
    required this.after,
    required this.aspectRatio,
    super.key,
  });

  final Widget before;
  final Widget after;
  final double aspectRatio;

  @override
  State<SplitCompare> createState() => _SplitCompareState();
}

class _SplitCompareState extends State<SplitCompare> {
  static const _handleWidth = 44.0;

  final _transformation = TransformationController();
  var _split = 0.5;

  @override
  void dispose() {
    _transformation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewport = constraints.biggest;
        final picture = _pictureRect(viewport);
        final dividerX = _split * viewport.width;
        return Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                transformationController: _transformation,
                maxScale: 12,
                child: Center(
                  child: AspectRatio(
                    aspectRatio: widget.aspectRatio,
                    child: ListenableBuilder(
                      listenable: _transformation,
                      builder: (context, _) {
                        final sceneX = _transformation
                            .toScene(Offset(dividerX, 0))
                            .dx;
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            widget.before,
                            ClipRect(
                              clipper: _RightOf(sceneX - picture.left),
                              child: widget.after,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            // The original is on the left and the enhanced picture on the
            // right in every language, like the picture they label.
            Positioned(
              left: 12,
              bottom: 12,
              child: _SideLabel(context.l10n.original),
            ),
            Positioned(
              right: 12,
              bottom: 12,
              child: _SideLabel(context.l10n.enhanced),
            ),
            Positioned(
              left: dividerX - _handleWidth / 2,
              top: 0,
              bottom: 0,
              width: _handleWidth,
              child: _Divider(
                onDrag: (delta) => setState(() {
                  _split = (_split + delta / viewport.width).clamp(0, 1);
                }),
              ),
            ),
          ],
        );
      },
    );
  }

  Rect _pictureRect(Size viewport) {
    final fitted = viewport.aspectRatio > widget.aspectRatio
        ? Size(viewport.height * widget.aspectRatio, viewport.height)
        : Size(viewport.width, viewport.width / widget.aspectRatio);
    return Alignment.center.inscribe(fitted, Offset.zero & viewport);
  }
}

class _RightOf extends CustomClipper<Rect> {
  const _RightOf(this.x);

  final double x;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(x.clamp(0, size.width), 0, size.width, size.height);

  @override
  bool shouldReclip(_RightOf oldClipper) => oldClipper.x != x;
}

class _Divider extends StatelessWidget {
  const _Divider({required this.onDrag});

  final ValueChanged<double> onDrag;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.resizeLeftRight,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragUpdate: (details) => onDrag(details.delta.dx),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 2,
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(blurRadius: 4)],
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(blurRadius: 6)],
              ),
              child: const Icon(
                Icons.compare_arrows,
                size: 20,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideLabel extends StatelessWidget {
  const _SideLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
