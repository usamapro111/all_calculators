import '../../core/constants/calculator_catalog.dart';
import 'calculator_contract.dart';
import 'implementations/bmi_calculator.dart';
import 'implementations/compound_interest_calculator.dart';
import 'implementations/generic_placeholder_calculator.dart';
import 'implementations/simple_interest_calculator.dart';

class CalculatorRegistry {
  CalculatorRegistry._();

  static Map<String, CalculatorContract> buildRegistry() {
    final implemented = <String, CalculatorContract>{
      'finance_simple_interest': SimpleInterestCalculator(),
      'finance_compound_interest': CompoundInterestCalculator(),
      'health_bmi': BmiCalculator(),
    };

    final registry = <String, CalculatorContract>{};
    for (final definition in calculatorCatalog) {
      registry[definition.id] =
          implemented[definition.id] ??
          GenericPlaceholderCalculator(id: definition.id, name: definition.name);
    }

    return registry;
  }
}
