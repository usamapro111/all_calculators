import '../../data/models/calculator_result.dart';

class CalculatorInputField {
  const CalculatorInputField({
    required this.key,
    required this.label,
    this.suffix,
    this.defaultValue = '',
  });

  final String key;
  final String label;
  final String? suffix;
  final String defaultValue;
}

abstract class CalculatorContract {
  String get id;
  String get name;
  List<CalculatorInputField> get fields;
  CalculatorResult calculate(Map<String, String> rawInputs);
}
