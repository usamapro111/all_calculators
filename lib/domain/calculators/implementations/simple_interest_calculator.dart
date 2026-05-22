import '../../../data/models/calculator_result.dart';
import '../calculator_contract.dart';

class SimpleInterestCalculator implements CalculatorContract {
  @override
  String get id => 'finance_simple_interest';

  @override
  String get name => 'Simple Interest';

  @override
  List<CalculatorInputField> get fields => const [
        CalculatorInputField(key: 'principal', label: 'Principal', suffix: r'$'),
        CalculatorInputField(key: 'rate', label: 'Annual Rate', suffix: '%'),
        CalculatorInputField(key: 'time', label: 'Time', suffix: 'years'),
      ];

  @override
  CalculatorResult calculate(Map<String, String> rawInputs) {
    final principal = double.tryParse(rawInputs['principal'] ?? '') ?? 0;
    final rate = double.tryParse(rawInputs['rate'] ?? '') ?? 0;
    final time = double.tryParse(rawInputs['time'] ?? '') ?? 0;

    final interest = principal * (rate / 100) * time;
    final total = principal + interest;

    return CalculatorResult(
      primaryValue: total.toStringAsFixed(4),
      formula: 'A = P + (P × r × t)',
      steps: [
        'Interest = $principal × ${rate / 100} × $time = ${interest.toStringAsFixed(4)}',
        'Total = $principal + ${interest.toStringAsFixed(4)} = ${total.toStringAsFixed(4)}',
      ],
      metadata: {'interest': interest},
    );
  }
}
