import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';

/// A titled, collapsible group of settings.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    required this.title,
    required this.icon,
    required this.children,
    this.initiallyExpanded = true,
    super.key,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        leading: Icon(icon, size: 20),
        title: Text(title),
        shape: const Border(),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 12, 12),
        children: children,
      ),
    );
  }
}

/// A labeled slider for a whole number.
class AmountSetting extends StatelessWidget {
  const AmountSetting({
    required this.label,
    required this.value,
    required this.onChanged,
    this.help,
    this.min = 0,
    this.max = 100,
    this.divisions,
    this.fractionDigits = 0,
    this.unit = '',
    this.enabled = true,
    super.key,
  });

  final String label;
  final double value;
  final ValueChanged<double> onChanged;
  final String? help;
  final bool enabled;
  final double min;
  final double max;
  final int? divisions;
  final int fractionDigits;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final sign = min < 0 && value > 0 ? '+' : '';
    return _SettingRow(
      label: label,
      help: help,
      child: Row(
        children: [
          Expanded(
            child: Slider(
              value: value.clamp(min, max),
              min: min,
              max: max,
              divisions: divisions ?? (max - min).round(),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              onChanged: enabled ? onChanged : null,
            ),
          ),
          SizedBox(
            width: 44,
            child: Text(
              '$sign${formatFixed(context.l10n, value, fractionDigits)}$unit',
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// A labeled switch.
class ToggleSetting extends StatelessWidget {
  const ToggleSetting({
    required this.label,
    required this.value,
    required this.onChanged,
    this.help,
    this.detail,
    super.key,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? help;

  /// A short remark next to the switch, such as what was detected.
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _SettingRow(
      label: label,
      help: help,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                detail ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/// A labeled drop-down list.
class ChoiceSetting<T> extends StatelessWidget {
  const ChoiceSetting({
    required this.label,
    required this.value,
    required this.values,
    required this.labelOf,
    required this.onChanged,
    this.help,
    this.enabled = true,
    this.isAvailable,
    super.key,
  });

  final String label;
  final T value;
  final List<T> values;
  final String Function(T value) labelOf;
  final ValueChanged<T> onChanged;
  final String? help;
  final bool enabled;

  /// Whether a value can be chosen, which every value can when null.
  final bool Function(T value)? isAvailable;

  @override
  Widget build(BuildContext context) {
    return _SettingRow(
      label: label,
      help: help,
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: DropdownButton<T>(
          value: value,
          isDense: true,
          isExpanded: true,
          alignment: AlignmentDirectional.centerEnd,
          underline: const SizedBox.shrink(),
          style: Theme.of(context).textTheme.bodyMedium,
          items: [
            for (final value in values)
              DropdownMenuItem(
                value: value,
                enabled: isAvailable?.call(value) ?? true,
                child: Text(labelOf(value), overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: enabled
              ? (value) {
                  if (value != null) {
                    onChanged(value);
                  }
                }
              : null,
        ),
      ),
    );
  }
}

/// A short remark below the settings of a section.
class SettingNote extends StatelessWidget {
  const SettingNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.label, required this.child, this.help});

  static const _labelWidth = 128.0;

  final String label;
  final String? help;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 40),
      child: Row(
        children: [
          SizedBox(
            width: _labelWidth,
            child: Tooltip(
              message: help ?? '',
              waitDuration: const Duration(milliseconds: 400),
              child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}
