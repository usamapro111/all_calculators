import 'package:flutter/foundation.dart';

@immutable
class HistoryEntry {
  const HistoryEntry({
    required this.calculatorId,
    required this.calculatorName,
    required this.inputs,
    required this.result,
    required this.timestamp,
  });

  final String calculatorId;
  final String calculatorName;
  final Map<String, dynamic> inputs;
  final String result;
  final DateTime timestamp;

  Map<String, dynamic> toMap() {
    return {
      'calculatorId': calculatorId,
      'calculatorName': calculatorName,
      'inputs': inputs,
      'result': result,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory HistoryEntry.fromMap(Map<dynamic, dynamic> map) {
    return HistoryEntry(
      calculatorId: map['calculatorId'] as String? ?? '',
      calculatorName: map['calculatorName'] as String? ?? '',
      inputs: Map<String, dynamic>.from(map['inputs'] as Map? ?? const {}),
      result: map['result'] as String? ?? '',
      timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
