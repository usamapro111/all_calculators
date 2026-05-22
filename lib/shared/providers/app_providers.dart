import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/calculator_catalog.dart';
import '../../core/router/app_router.dart';
import '../../data/models/calculator_definition.dart';
import '../../data/models/history_entry.dart';
import '../../data/models/settings_model.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/history_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../domain/calculators/calculator_contract.dart';
import '../../domain/calculators/calculator_registry.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final onboardingCompleted = ref.watch(appSettingsProvider).onboardingCompleted;
  return buildAppRouter(onboardingCompleted: onboardingCompleted);
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return HiveSettingsRepository();
});

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  return HiveHistoryRepository();
});

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return HiveFavoritesRepository();
});

class SettingsNotifier extends StateNotifier<SettingsModel> {
  SettingsNotifier(this._repository) : super(_repository.getSettings());

  final SettingsRepository _repository;

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _repository.saveSettings(state);
  }

  Future<void> setThemeSeedColor(Color color) async {
    state = state.copyWith(themeSeedColorValue: color.toARGB32());
    await _repository.saveSettings(state);
  }

  Future<void> replaceAll(SettingsModel settings) async {
    state = settings;
    await _repository.saveSettings(state);
  }

  Future<void> setDecimalPrecision(int precision) async {
    state = state.copyWith(decimalPrecision: precision.clamp(0, 10));
    await _repository.saveSettings(state);
  }

  Future<void> setUnitSystem(bool useMetric) async {
    state = state.copyWith(useMetricSystem: useMetric);
    await _repository.saveSettings(state);
  }

  Future<void> completeOnboarding() async {
    state = state.copyWith(onboardingCompleted: true);
    await _repository.saveSettings(state);
  }

  Future<void> reset() async {
    state = const SettingsModel();
    await _repository.clear();
  }
}

class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier(this._repository)
      : super(_repository.getFavorites().toSet());

  final FavoritesRepository _repository;

  Future<void> toggle(String calculatorId) async {
    final next = Set<String>.from(state);
    if (next.contains(calculatorId)) {
      next.remove(calculatorId);
    } else {
      next.add(calculatorId);
    }
    state = next;
    await _repository.saveFavorites(next.toList(growable: false));
  }

  Future<void> clear() async {
    state = {};
    await _repository.clear();
  }

  Future<void> replaceAll(Set<String> calculatorIds) async {
    state = calculatorIds;
    await _repository.saveFavorites(calculatorIds.toList(growable: false));
  }
}

class HistoryNotifier extends StateNotifier<List<HistoryEntry>> {
  HistoryNotifier(this._repository) : super(_repository.getHistory());

  final HistoryRepository _repository;

  Future<void> addEntry(HistoryEntry entry) async {
    await _repository.addEntry(entry);
    state = _repository.getHistory();
  }

  Future<void> clear() async {
    await _repository.clear();
    state = const [];
  }

  Future<void> replaceAll(List<HistoryEntry> entries) async {
    await _repository.clear();
    for (final entry in entries.reversed) {
      await _repository.addEntry(entry);
    }
    state = _repository.getHistory();
  }
}

final appSettingsProvider =
    StateNotifierProvider<SettingsNotifier, SettingsModel>((ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  return SettingsNotifier(repository);
});

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  final repository = ref.watch(favoritesRepositoryProvider);
  return FavoritesNotifier(repository);
});

final historyProvider =
    StateNotifierProvider<HistoryNotifier, List<HistoryEntry>>((ref) {
  final repository = ref.watch(historyRepositoryProvider);
  return HistoryNotifier(repository);
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  return ref.watch(appSettingsProvider).themeMode;
});

final themeSeedColorProvider = Provider<Color>((ref) {
  return Color(ref.watch(appSettingsProvider).themeSeedColorValue);
});

final calculatorCatalogProvider = Provider<List<CalculatorDefinition>>((ref) {
  return calculatorCatalog;
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredCalculatorsProvider = Provider<List<CalculatorDefinition>>((ref) {
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();
  final all = ref.watch(calculatorCatalogProvider);

  if (query.isEmpty) return all;

  return all
      .where((calculator) => calculator.name.toLowerCase().contains(query))
      .toList(growable: false);
});

final categoriesProvider = Provider<List<CalculatorCategory>>((ref) {
  return CalculatorCategory.values;
});

final categoryCountProvider =
    Provider.family<int, CalculatorCategory>((ref, category) {
  final all = ref.watch(calculatorCatalogProvider);
  return all.where((calculator) => calculator.category == category).length;
});

final recentCalculatorsProvider = Provider<List<String>>((ref) {
  final history = ref.watch(historyProvider);
  final ids = <String>[];
  for (final entry in history) {
    if (!ids.contains(entry.calculatorId)) {
      ids.add(entry.calculatorId);
    }
    if (ids.length == 5) break;
  }
  return ids;
});

final calculatorByIdProvider = Provider.family<CalculatorDefinition?, String>((ref, id) {
  final all = ref.watch(calculatorCatalogProvider);
  for (final calculator in all) {
    if (calculator.id == id) return calculator;
  }
  return null;
});

final calculatorsByCategoryProvider =
    Provider.family<List<CalculatorDefinition>, CalculatorCategory>((ref, category) {
  final all = ref.watch(calculatorCatalogProvider);
  return all.where((calculator) => calculator.category == category).toList(growable: false);
});

final calculatorRegistryProvider = Provider<Map<String, CalculatorContract>>((ref) {
  return CalculatorRegistry.buildRegistry();
});

final calculatorEngineProvider =
    Provider.family<CalculatorContract?, String>((ref, calculatorId) {
  final registry = ref.watch(calculatorRegistryProvider);
  return registry[calculatorId];
});
