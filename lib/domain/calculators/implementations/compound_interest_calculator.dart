import 'dart:math';

import '../../../data/models/calculator_result.dart';
import '../calculator_contract.dart';

class CompoundInterestCalculator implements CalculatorContract {
  @override
  String get id => 'finance_compound_interest';

  @override
  String get name => 'Compound Interest';

  @override
  List<CalculatorInputField> get fields => const [
        CalculatorInputField(key: 'principal', label: 'Principal', suffix: r'$'),
        CalculatorInputField(key: 'rate', label: 'Annual Rate', suffix: '%'),
        CalculatorInputField(key: 'times', label: 'Times Compounded / Year', defaultValue: '1'),
        CalculatorInputField(key: 'years', label: 'Years'),
      ];

  @override
  CalculatorResult calculate(Map<String, String> rawInputs) {
    final principal = double.tryParse(rawInputs['principal'] ?? '') ?? 0;
    final annualRate = double.tryParse(rawInputs['rate'] ?? '') ?? 0;
    final times = double.tryParse(rawInputs['times'] ?? '') ?? 1;
    final years = double.tryParse(rawInputs['years'] ?? '') ?? 0;

    final r = annualRate / 100;
    final amount = principal * pow(1 + (r / (times == 0 ? 1 : times)), times * years);
    final interest = amount - principal;

    return CalculatorResult(
      primaryValue: amount.toStringAsFixed(4),
      formula: 'A = P(1 + r/n)^(nt)',
      steps: [
        'A = $principal(1 + ${r.toStringAsFixed(4)}/${times.toStringAsFixed(0)})^(${times.toStringAsFixed(0)} × $years)',
        'Interest Earned = ${interest.toStringAsFixed(4)}',
      ],
      metadata: {'interest': interest},
    );
  }
}
