import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/calculator_definition.dart';
import '../../shared/providers/app_providers.dart';

class CategoryScreen extends ConsumerWidget {
  const CategoryScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = calculatorCategoryFromId(categoryId);
    if (category == null) {
      return const Scaffold(body: Center(child: Text('Unknown category')));
    }

    final calculators = ref.watch(calculatorsByCategoryProvider(category));

    return Scaffold(
      appBar: AppBar(title: Text(category.title)),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: calculators.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final calculator = calculators[index];
          return Card(
            child: ListTile(
              leading: Icon(category.icon),
              title: Text(calculator.name),
              subtitle: Text(calculator.id),
              onTap: () => context.push('/calculator/${calculator.id}'),
            ),
          );
        },
      ),
    );
  }
}
