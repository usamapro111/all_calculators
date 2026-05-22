import 'package:flutter/foundation.dart';

@immutable
class CalculatorResult {
  const CalculatorResult({
    required this.primaryValue,
    required this.formula,
    this.steps,
    this.metadata = const {},
  });

  final String primaryValue;
  final String formula;
  final List<String>? steps;
  final Map<String, dynamic> metadata;
}
