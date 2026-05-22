import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData light({Color seed = Colors.indigo}) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
    );
  }

  static ThemeData dark({Color seed = Colors.indigo}) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
    );
  }
}
