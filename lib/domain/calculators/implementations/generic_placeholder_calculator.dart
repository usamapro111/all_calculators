import 'dart:convert';

import '../../../data/models/calculator_result.dart';
import '../calculator_contract.dart';

class GenericPlaceholderCalculator implements CalculatorContract {
  GenericPlaceholderCalculator({
    required this.id,
    required this.name,
  });

  @override
  final String id;

  @override
  final String name;

  @override
  List<CalculatorInputField> get fields => const [
        CalculatorInputField(key: 'inputA', label: 'Input A'),
        CalculatorInputField(key: 'inputB', label: 'Input B'),
      ];

  @override
  CalculatorResult calculate(Map<String, String> rawInputs) {
    final a = double.tryParse(rawInputs['inputA'] ?? '') ?? 0;
    final b = double.tryParse(rawInputs['inputB'] ?? '') ?? 0;
    final result = a + b;

    return CalculatorResult(
      primaryValue: result.toStringAsFixed(4),
      formula: 'placeholder_result = inputA + inputB',
      steps: [
        'This calculator is scaffolded for full-phase architecture.',
        'Inputs: ${jsonEncode(rawInputs)}',
      ],
      metadata: {'placeholder': true},
    );
  }
}
