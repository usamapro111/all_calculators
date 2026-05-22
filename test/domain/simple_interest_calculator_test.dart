import 'package:all_calculators/domain/calculators/implementations/simple_interest_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final calculator = SimpleInterestCalculator();

  test('simple interest typical case', () {
    final result = calculator.calculate({
      'principal': '1000',
      'rate': '10',
      'time': '2',
    });

    expect(result.primaryValue, '1200.0000');
  });

  test('simple interest edge zero values', () {
    final result = calculator.calculate({
      'principal': '0',
      'rate': '0',
      'time': '5',
    });

    expect(result.primaryValue, '0.0000');
  });

  test('simple interest boundary invalid input fallback', () {
    final result = calculator.calculate({
      'principal': 'abc',
      'rate': '10',
      'time': '1',
    });

    expect(result.primaryValue, '0.0000');
  });
}
