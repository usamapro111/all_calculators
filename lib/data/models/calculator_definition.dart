import 'package:flutter/material.dart';

enum CalculatorCategory {
  finance,
  health,
  math,
  unitConverter,
  scienceEngineering,
  construction,
  education,
  dateTime,
  cooking,
  environment,
}

extension CalculatorCategoryX on CalculatorCategory {
  String get id => name;

  String get title {
    switch (this) {
      case CalculatorCategory.finance:
        return 'Finance & Money';
      case CalculatorCategory.health:
        return 'Health & Fitness';
      case CalculatorCategory.math:
        return 'Math';
      case CalculatorCategory.unitConverter:
        return 'Unit Converter';
      case CalculatorCategory.scienceEngineering:
        return 'Science & Engineering';
      case CalculatorCategory.construction:
        return 'Construction & Civil';
      case CalculatorCategory.education:
        return 'Education & Academic';
      case CalculatorCategory.dateTime:
        return 'Date & Time';
      case CalculatorCategory.cooking:
        return 'Cooking & Kitchen';
      case CalculatorCategory.environment:
        return 'Environment & Energy';
    }
  }

  IconData get icon {
    switch (this) {
      case CalculatorCategory.finance:
        return Icons.account_balance_wallet_rounded;
      case CalculatorCategory.health:
        return Icons.favorite_rounded;
      case CalculatorCategory.math:
        return Icons.functions_rounded;
      case CalculatorCategory.unitConverter:
        return Icons.swap_horiz_rounded;
      case CalculatorCategory.scienceEngineering:
        return Icons.science_rounded;
      case CalculatorCategory.construction:
        return Icons.construction_rounded;
      case CalculatorCategory.education:
        return Icons.school_rounded;
      case CalculatorCategory.dateTime:
        return Icons.calendar_month_rounded;
      case CalculatorCategory.cooking:
        return Icons.restaurant_menu_rounded;
      case CalculatorCategory.environment:
        return Icons.eco_rounded;
    }
  }

  Color get seedColor {
    switch (this) {
      case CalculatorCategory.finance:
        return Colors.green;
      case CalculatorCategory.health:
        return Colors.red;
      case CalculatorCategory.math:
        return Colors.deepPurple;
      case CalculatorCategory.unitConverter:
        return Colors.teal;
      case CalculatorCategory.scienceEngineering:
        return Colors.blue;
      case CalculatorCategory.construction:
        return Colors.brown;
      case CalculatorCategory.education:
        return Colors.orange;
      case CalculatorCategory.dateTime:
        return Colors.indigo;
      case CalculatorCategory.cooking:
        return Colors.pink;
      case CalculatorCategory.environment:
        return Colors.lightGreen;
    }
  }
}

@immutable
class CalculatorDefinition {
  const CalculatorDefinition({
    required this.id,
    required this.name,
    required this.category,
    this.description,
  });

  final String id;
  final String name;
  final CalculatorCategory category;
  final String? description;
}

CalculatorCategory? calculatorCategoryFromId(String id) {
  for (final category in CalculatorCategory.values) {
    if (category.id == id) {
      return category;
    }
  }
  return null;
}
