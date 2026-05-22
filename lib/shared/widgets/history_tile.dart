import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/history_entry.dart';

class HistoryTile extends StatelessWidget {
  const HistoryTile({
    super.key,
    required this.entry,
  });

  final HistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.history_rounded),
      title: Text(entry.calculatorName),
      subtitle: Text(entry.result),
      trailing: Text(DateFormat.yMd().add_jm().format(entry.timestamp)),
    );
  }
}
