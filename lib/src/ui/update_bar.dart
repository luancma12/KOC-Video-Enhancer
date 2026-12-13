import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/update_check.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';

/// Looks for a newer release once and tells about it until it is dismissed.
class UpdateBar extends StatefulWidget {
  const UpdateBar({required this.checker, required this.onDownload, super.key});

  final UpdateChecker checker;
  final VoidCallback onDownload;

  @override
  State<UpdateBar> createState() => _UpdateBarState();
}

class _UpdateBarState extends State<UpdateBar> {
  AvailableUpdate? _update;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final update = await widget.checker.check();
    if (mounted && update != null) {
      setState(() => _update = update);
    }
  }

  @override
  Widget build(BuildContext context) {
    final update = _update;
    if (update == null) {
      return const SizedBox.shrink();
    }
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          spacing: 8,
          children: [
            Icon(
              Icons.new_releases_outlined,
              color: colors.onSecondaryContainer,
            ),
            Expanded(
              child: Text(
                context.l10n.updateAvailable('${update.version}'),
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: colors.onSecondaryContainer),
              ),
            ),
            TextButton(
              onPressed: widget.onDownload,
              child: Text(context.l10n.download),
            ),
            IconButton(
              tooltip: context.l10n.close,
              onPressed: () => setState(() => _update = null),
              icon: Icon(Icons.close, color: colors.onSecondaryContainer),
            ),
          ],
        ),
      ),
    );
  }
}
