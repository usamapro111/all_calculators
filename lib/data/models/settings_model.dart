import 'package:flutter/material.dart';

@immutable
class SettingsModel {
  const SettingsModel({
    this.themeMode = ThemeMode.system,
    this.themeSeedColorValue = 0xFF4F46E5,
    this.decimalPrecision = 4,
    this.useMetricSystem = true,
    this.onboardingCompleted = false,
  });

  final ThemeMode themeMode;
  final int themeSeedColorValue;
  final int decimalPrecision;
  final bool useMetricSystem;
  final bool onboardingCompleted;

  SettingsModel copyWith({
    ThemeMode? themeMode,
    int? themeSeedColorValue,
    int? decimalPrecision,
    bool? useMetricSystem,
    bool? onboardingCompleted,
  }) {
    return SettingsModel(
      themeMode: themeMode ?? this.themeMode,
      themeSeedColorValue: themeSeedColorValue ?? this.themeSeedColorValue,
      decimalPrecision: decimalPrecision ?? this.decimalPrecision,
      useMetricSystem: useMetricSystem ?? this.useMetricSystem,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'themeMode': themeMode.name,
      'themeSeedColorValue': themeSeedColorValue,
      'decimalPrecision': decimalPrecision,
      'useMetricSystem': useMetricSystem,
      'onboardingCompleted': onboardingCompleted,
    };
  }

  factory SettingsModel.fromMap(Map<dynamic, dynamic> map) {
    ThemeMode parseThemeMode(Object? value) {
      switch (value) {
        case 'light':
          return ThemeMode.light;
        case 'dark':
          return ThemeMode.dark;
        default:
          return ThemeMode.system;
      }
    }

    return SettingsModel(
      themeMode: parseThemeMode(map['themeMode']),
      themeSeedColorValue: (map['themeSeedColorValue'] as int?) ?? 0xFF4F46E5,
      decimalPrecision: (map['decimalPrecision'] as int?)?.clamp(0, 10) ?? 4,
      useMetricSystem: map['useMetricSystem'] as bool? ?? true,
      onboardingCompleted: map['onboardingCompleted'] as bool? ?? false,
    );
  }
}
