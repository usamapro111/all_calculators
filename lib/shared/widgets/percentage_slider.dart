import 'package:flutter/material.dart';

class PercentageSlider extends StatelessWidget {
  const PercentageSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 100,
  });

  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Rate: ${value.toStringAsFixed(1)}%'),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          divisions: ((max - min) * 10).toInt(),
          label: '${value.toStringAsFixed(1)}%',
          onChanged: onChanged,
        ),
      ],
    );
  }
}
