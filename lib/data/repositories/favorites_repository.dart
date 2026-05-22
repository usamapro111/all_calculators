import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';

abstract class FavoritesRepository {
  List<String> getFavorites();
  Future<void> saveFavorites(List<String> calculatorIds);
  Future<void> clear();
}

class HiveFavoritesRepository implements FavoritesRepository {
  static const String _favoritesKey = 'calculator_ids';

  @override
  List<String> getFavorites() {
    if (!Hive.isBoxOpen(AppConstants.favoritesBox)) {
      return const [];
    }

    final box = Hive.box<dynamic>(AppConstants.favoritesBox);
    final raw = box.get(_favoritesKey);

    if (raw is List) {
      return raw.map((item) => item.toString()).toList(growable: false);
    }

    return const [];
  }

  @override
  Future<void> saveFavorites(List<String> calculatorIds) async {
    if (!Hive.isBoxOpen(AppConstants.favoritesBox)) return;

    final box = Hive.box<dynamic>(AppConstants.favoritesBox);
    await box.put(_favoritesKey, calculatorIds);
  }

  @override
  Future<void> clear() async {
    if (!Hive.isBoxOpen(AppConstants.favoritesBox)) return;

    final box = Hive.box<dynamic>(AppConstants.favoritesBox);
    await box.delete(_favoritesKey);
  }
}
