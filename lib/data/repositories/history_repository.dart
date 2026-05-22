import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';
import '../models/history_entry.dart';

abstract class HistoryRepository {
  List<HistoryEntry> getHistory();
  Future<void> addEntry(HistoryEntry entry);
  Future<void> clear();
}

class HiveHistoryRepository implements HistoryRepository {
  static const String _historyKey = 'entries';

  @override
  List<HistoryEntry> getHistory() {
    if (!Hive.isBoxOpen(AppConstants.historyBox)) {
      return const [];
    }

    final box = Hive.box<dynamic>(AppConstants.historyBox);
    final raw = box.get(_historyKey);

    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((item) => HistoryEntry.fromMap(item))
          .toList(growable: false);
    }

    return const [];
  }

  @override
  Future<void> addEntry(HistoryEntry entry) async {
    if (!Hive.isBoxOpen(AppConstants.historyBox)) return;

    final box = Hive.box<dynamic>(AppConstants.historyBox);
    final existing = getHistory().toList(growable: true);
    existing.insert(0, entry);

    if (existing.length > AppConstants.maxHistoryEntries) {
      existing.removeRange(AppConstants.maxHistoryEntries, existing.length);
    }

    await box.put(
      _historyKey,
      existing.map((item) => item.toMap()).toList(growable: false),
    );
  }

  @override
  Future<void> clear() async {
    if (!Hive.isBoxOpen(AppConstants.historyBox)) return;

    final box = Hive.box<dynamic>(AppConstants.historyBox);
    await box.delete(_historyKey);
  }
}
