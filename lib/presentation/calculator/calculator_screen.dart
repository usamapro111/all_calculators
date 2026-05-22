import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/models/calculator_definition.dart';
import '../../data/models/history_entry.dart';
import '../../domain/calculators/calculator_contract.dart';
import '../../shared/providers/app_providers.dart';
import '../../shared/widgets/formula_expander.dart';
import '../../shared/widgets/number_input_field.dart';
import '../../shared/widgets/result_card.dart';

class CalculatorScreen extends ConsumerStatefulWidget {
  const CalculatorScreen({super.key, required this.calculatorId});

  final String calculatorId;

  @override
  ConsumerState<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends ConsumerState<CalculatorScreen> {
  final Map<String, TextEditingController> _controllers = {};

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _ensureControllers(List<CalculatorInputField> fields) {
    for (final field in fields) {
      _controllers.putIfAbsent(
        field.key,
        () => TextEditingController(text: field.defaultValue),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final definition = ref.watch(calculatorByIdProvider(widget.calculatorId));
    final engine = ref.watch(calculatorEngineProvider(widget.calculatorId));

    if (definition == null || engine == null) {
      return const Scaffold(
        body: Center(child: Text('Calculator not found')),
      );
    }

    _ensureControllers(engine.fields);

    final inputs = <String, String>{
      for (final field in engine.fields) field.key: _controllers[field.key]!.text,
    };

    final result = engine.calculate(inputs);

    return Scaffold(
      appBar: AppBar(
        title: Text(definition.name),
        actions: [
          IconButton(
            icon: Icon(
              ref.watch(favoritesProvider).contains(definition.id)
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
            ),
            onPressed: () => ref.read(favoritesProvider.notifier).toggle(definition.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Home → ${definition.category.title} → ${definition.name}'),
          const SizedBox(height: 12),
          ...engine.fields.map(
            (field) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: NumberInputField(
                label: field.label,
                suffixText: field.suffix,
                controller: _controllers[field.key]!,
                onChanged: (_) => setState(() {}),
              ),
            ),
          ),
          ResultCard(
            title: 'Result',
            value: result.primaryValue,
            onCopy: () {
              Clipboard.setData(ClipboardData(text: result.primaryValue));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Result copied')),
              );
            },
            onShare: () => Share.share('${definition.name}: ${result.primaryValue}'),
          ),
          FormulaExpander(
            formula: result.formula,
            steps: result.steps ?? const [],
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: () {
              final entry = HistoryEntry(
                calculatorId: definition.id,
                calculatorName: definition.name,
                inputs: inputs,
                result: result.primaryValue,
                timestamp: DateTime.now(),
              );
              ref.read(historyProvider.notifier).addEntry(entry);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Saved to history')),
              );
            },
            child: const Text('Save Result to History'),
          ),
        ],
      ),
    );
  }
}
