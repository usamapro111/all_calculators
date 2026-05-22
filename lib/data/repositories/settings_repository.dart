import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';
import '../models/settings_model.dart';

abstract class SettingsRepository {
  SettingsModel getSettings();
  Future<void> saveSettings(SettingsModel settings);
  Future<void> clear();
}

class HiveSettingsRepository implements SettingsRepository {
  static const String _settingsKey = 'app_settings';

  @override
  SettingsModel getSettings() {
    if (!Hive.isBoxOpen(AppConstants.settingsBox)) {
      return const SettingsModel();
    }

    final box = Hive.box<dynamic>(AppConstants.settingsBox);
    final raw = box.get(_settingsKey);

    if (raw is Map) {
      return SettingsModel.fromMap(raw);
    }

    return const SettingsModel();
  }

  @override
  Future<void> saveSettings(SettingsModel settings) async {
    if (!Hive.isBoxOpen(AppConstants.settingsBox)) return;

    final box = Hive.box<dynamic>(AppConstants.settingsBox);
    await box.put(_settingsKey, settings.toMap());
  }

  @override
  Future<void> clear() async {
    if (!Hive.isBoxOpen(AppConstants.settingsBox)) return;

    final box = Hive.box<dynamic>(AppConstants.settingsBox);
    await box.delete(_settingsKey);
  }
}
