import 'package:all_calculators/domain/calculators/implementations/bmi_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final calculator = BmiCalculator();

  test('bmi typical case', () {
    final result = calculator.calculate({
      'weightKg': '70',
      'heightCm': '175',
    });

    expect(result.primaryValue, '22.86');
    expect(result.metadata['category'], 'Normal');
  });

  test('bmi edge zero height', () {
    final result = calculator.calculate({
      'weightKg': '70',
      'heightCm': '0',
    });

    expect(result.primaryValue, '0.00');
  });

  test('bmi boundary underweight', () {
    final result = calculator.calculate({
      'weightKg': '40',
      'heightCm': '170',
    });

    expect(result.metadata['category'], 'Underweight');
  });
}
