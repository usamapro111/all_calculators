import '../../../data/models/calculator_result.dart';
import '../calculator_contract.dart';

class BmiCalculator implements CalculatorContract {
  @override
  String get id => 'health_bmi';

  @override
  String get name => 'BMI (Body Mass Index)';

  @override
  List<CalculatorInputField> get fields => const [
        CalculatorInputField(key: 'weightKg', label: 'Weight', suffix: 'kg'),
        CalculatorInputField(key: 'heightCm', label: 'Height', suffix: 'cm'),
      ];

  @override
  CalculatorResult calculate(Map<String, String> rawInputs) {
    final weight = double.tryParse(rawInputs['weightKg'] ?? '') ?? 0;
    final heightCm = double.tryParse(rawInputs['heightCm'] ?? '') ?? 0;
    final heightM = heightCm / 100;
    final bmi = heightM <= 0 ? 0 : weight / (heightM * heightM);

    String category;
    if (bmi < 18.5) {
      category = 'Underweight';
    } else if (bmi < 25) {
      category = 'Normal';
    } else if (bmi < 30) {
      category = 'Overweight';
    } else {
      category = 'Obese';
    }

    return CalculatorResult(
      primaryValue: bmi.toStringAsFixed(2),
      formula: 'BMI = weight(kg) / height(m)^2',
      steps: [
        'Height in meters = ${heightCm.toStringAsFixed(2)} / 100 = ${heightM.toStringAsFixed(2)}',
        'BMI = ${weight.toStringAsFixed(2)} / (${heightM.toStringAsFixed(2)}²) = ${bmi.toStringAsFixed(2)}',
      ],
      metadata: {'category': category},
    );
  }
}
