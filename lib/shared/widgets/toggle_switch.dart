import 'package:flutter/material.dart';

class ToggleSwitch extends StatelessWidget {
  const ToggleSwitch({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.trueLabel = 'On',
    this.falseLabel = 'Off',
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final String trueLabel;
  final String falseLabel;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(label),
      subtitle: Text(value ? trueLabel : falseLabel),
      value: value,
      onChanged: onChanged,
    );
  }
}
