import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/calculator_definition.dart';
import '../../shared/providers/app_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final favorites = ref.watch(favoritesProvider);
    final recents = ref.watch(recentCalculatorsProvider);
    final query = ref.watch(searchQueryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            onPressed: () => context.push('/search'),
            icon: const Icon(Icons.search_rounded),
            tooltip: 'Search',
          ),
          IconButton(
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_rounded),
            tooltip: 'Settings',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/history'),
        child: const Icon(Icons.history_rounded),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            onChanged: (value) => ref.read(searchQueryProvider.notifier).state = value,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search calculators',
              border: OutlineInputBorder(),
            ),
          ),
          if (query.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text('Searching for "$query"'),
            ),
          const SizedBox(height: 16),
          Text('Favorites (${favorites.length})', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (favorites.isEmpty)
            const Text('No favorites yet')
          else
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final id = favorites.elementAt(index);
                  return ActionChip(
                    label: Text(id),
                    onPressed: () => context.push('/calculator/$id'),
                  );
                },
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemCount: favorites.length,
              ),
            ),
          const SizedBox(height: 16),
          Text('Recent (${recents.length})', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (recents.isEmpty)
            const Text('No recent calculators')
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: recents
                  .map((id) => ActionChip(
                        label: Text(id),
                        onPressed: () => context.push('/calculator/$id'),
                      ))
                  .toList(growable: false),
            ),
          const SizedBox(height: 16),
          Text('Categories', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.25,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              final category = categories[index];
              final count = ref.watch(categoryCountProvider(category));
              final scheme = ColorScheme.fromSeed(
                seedColor: category.seedColor,
                brightness: Theme.of(context).brightness,
              );

              return InkWell(
                onTap: () => context.push('/category/${category.id}'),
                borderRadius: BorderRadius.circular(16),
                child: Ink(
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(category.icon, color: scheme.onPrimaryContainer),
                      const SizedBox(height: 8),
                      Text(
                        category.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: scheme.onPrimaryContainer),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$count calculators',
                        style: TextStyle(color: scheme.onPrimaryContainer),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
