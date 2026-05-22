import 'package:all_calculators/domain/calculators/implementations/compound_interest_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final calculator = CompoundInterestCalculator();

  test('compound interest typical case', () {
    final result = calculator.calculate({
      'principal': '1000',
      'rate': '10',
      'times': '1',
      'years': '2',
    });

    expect(result.primaryValue, '1210.0000');
  });

  test('compound interest edge zero principal', () {
    final result = calculator.calculate({
      'principal': '0',
      'rate': '12',
      'times': '12',
      'years': '1',
    });

    expect(result.primaryValue, '0.0000');
  });

  test('compound interest boundary times zero handled', () {
    final result = calculator.calculate({
      'principal': '500',
      'rate': '10',
      'times': '0',
      'years': '1',
    });

    expect(result.primaryValue, '500.0000');
  });
}
