import 'package:flutter/material.dart';

class FormulaExpander extends StatelessWidget {
  const FormulaExpander({
    super.key,
    required this.formula,
    this.steps = const [],
  });

  final String formula;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: const Text('Formula & Steps'),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text('Formula: $formula'),
        ),
        if (steps.isNotEmpty) ...[
          const SizedBox(height: 8),
          for (int i = 0; i < steps.length; i++)
            Align(
              alignment: Alignment.centerLeft,
              child: Text('${i + 1}. ${steps[i]}'),
            ),
        ],
      ],
    );
  }
}
