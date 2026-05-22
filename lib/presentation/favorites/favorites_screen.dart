import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/app_providers.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider).toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final id = favorites[index];
                final def = ref.watch(calculatorByIdProvider(id));
                return ListTile(
                  title: Text(def?.name ?? id),
                  subtitle: Text(id),
                  trailing: IconButton(
                    icon: const Icon(Icons.favorite_rounded),
                    onPressed: () => ref.read(favoritesProvider.notifier).toggle(id),
                  ),
                  onTap: () => context.push('/calculator/$id'),
                );
              },
            ),
    );
  }
}
