import 'dart:convert';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/history_entry.dart';
import '../../data/models/settings_model.dart';
import '../../shared/providers/app_providers.dart';
import '../../shared/widgets/toggle_switch.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  static const List<Color> _themeColors = [
    Color(0xFF4F46E5),
    Color(0xFF2563EB),
    Color(0xFF0891B2),
    Color(0xFF059669),
    Color(0xFF65A30D),
    Color(0xFFEA580C),
    Color(0xFFDC2626),
    Color(0xFFC026D3),
  ];

  Future<void> _backupData(BuildContext context, WidgetRef ref) async {
    final saveLocation = await getSaveLocation(
      suggestedName: 'all_calculators_backup.json',
      acceptedTypeGroups: const [
        XTypeGroup(label: 'JSON', extensions: ['json']),
      ],
    );

    if (saveLocation == null) return;

    final payload = {
      'app': AppConstants.appName,
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'settings': ref.read(appSettingsProvider).toMap(),
      'favorites': ref.read(favoritesProvider).toList(growable: false),
      'history': ref.read(historyProvider).map((entry) => entry.toMap()).toList(growable: false),
    };

    final file = File(saveLocation.path);
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(payload));

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Backup saved to ${saveLocation.path}')),
      );
    }
  }

  Future<void> _restoreData(BuildContext context, WidgetRef ref) async {
    final file = await openFile(
      acceptedTypeGroups: const [
        XTypeGroup(label: 'JSON', extensions: ['json']),
      ],
    );

    if (file == null) return;

    try {
      final content = await File(file.path).readAsString();
      final decoded = jsonDecode(content);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Invalid backup format');
      }

      final settingsMap = decoded['settings'];
      final favoritesList = decoded['favorites'];
      final historyList = decoded['history'];

      final settings = SettingsModel.fromMap(
        settingsMap is Map ? settingsMap : const <String, dynamic>{},
      );
      final favorites = favoritesList is List
          ? favoritesList.map((item) => item.toString()).toSet()
          : <String>{};
      final history = historyList is List
          ? historyList
              .whereType<Map>()
              .map((item) => HistoryEntry.fromMap(item))
              .toList(growable: false)
          : const <HistoryEntry>[];

      await ref.read(appSettingsProvider.notifier).replaceAll(settings);
      await ref.read(favoritesProvider.notifier).replaceAll(favorites);
      await ref.read(historyProvider.notifier).replaceAll(history);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Backup restored successfully')),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Restore failed: $error')),
        );
      }
    }
  }

  Future<void> _showAboutApp(BuildContext context) async {
    showAboutDialog(
      context: context,
      applicationName: AppConstants.appName,
      applicationVersion: '1.0.0',
      applicationLegalese: 'Built to provide a large collection of everyday calculators in one place.',
      children: const [
        SizedBox(height: 12),
        Text('This app includes calculators across finance, health, math, science, education, and more.'),
      ],
    );
  }

  Future<void> _showInfoSheet(BuildContext context, {required String title, required String body}) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              Text(body),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openPrivacyWebsite(BuildContext context) async {
    final uri = Uri.parse('https://example.com/privacy');
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open privacy link')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);
    final selectedThemeColor = Color(settings.themeSeedColorValue);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Theme', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          DropdownButtonFormField<ThemeMode>(
            initialValue: settings.themeMode,
            decoration: const InputDecoration(
              labelText: 'Theme Mode',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
              DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
              DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
            ],
            onChanged: (mode) {
              if (mode != null) {
                ref.read(appSettingsProvider.notifier).setThemeMode(mode);
              }
            },
          ),
          const SizedBox(height: 12),
          Text('Custom Color', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _themeColors.map((color) {
              final isSelected = color.toARGB32() == selectedThemeColor.toARGB32();
              return InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => ref.read(appSettingsProvider.notifier).setThemeSeedColor(color),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Theme.of(context).colorScheme.onSurface : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(Icons.check_rounded, color: Colors.white)
                      : null,
                ),
              );
            }).toList(growable: false),
          ),
          const SizedBox(height: 24),
          Text('Preferences', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Text('Decimal Precision: ${settings.decimalPrecision}'),
          Slider(
            value: settings.decimalPrecision.toDouble(),
            min: 0,
            max: 10,
            divisions: 10,
            label: settings.decimalPrecision.toString(),
            onChanged: (value) {
              ref.read(appSettingsProvider.notifier).setDecimalPrecision(value.round());
            },
          ),
          ToggleSwitch(
            label: 'Unit System',
            value: settings.useMetricSystem,
            trueLabel: 'Metric',
            falseLabel: 'Imperial',
            onChanged: (value) => ref.read(appSettingsProvider.notifier).setUnitSystem(value),
          ),
          const SizedBox(height: 24),
          Text('Backup & Restore', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _backupData(context, ref),
            icon: const Icon(Icons.download_rounded),
            label: const Text('Backup to JSON'),
          ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            onPressed: () => _restoreData(context, ref),
            icon: const Icon(Icons.upload_file_rounded),
            label: const Text('Restore from JSON'),
          ),
          const SizedBox(height: 24),
          Text('Data', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: () {
              ref.read(historyProvider.notifier).clear();
            },
            child: const Text('Clear History'),
          ),
          const SizedBox(height: 8),
          FilledButton.tonal(
            onPressed: () {
              ref.read(favoritesProvider.notifier).clear();
            },
            child: const Text('Clear Favorites'),
          ),
          const SizedBox(height: 24),
          Text('About', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('About App'),
                  subtitle: const Text('Version, purpose, and app details'),
                  onTap: () => _showAboutApp(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Terms'),
                  subtitle: const Text('Basic terms of use'),
                  onTap: () => _showInfoSheet(
                    context,
                    title: 'Terms of Use',
                    body:
                        'Use this app as a general-purpose calculator collection. Results are provided for convenience and should be independently verified before making financial, medical, academic, engineering, or legal decisions.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Privacy'),
                  subtitle: const Text('View privacy details or open privacy link'),
                  onTap: () => _showInfoSheet(
                    context,
                    title: 'Privacy',
                    body:
                        'This app stores your settings, favorites, and history locally on your device. Backup files are only created when you export them manually, and restoring data only happens from a file you choose.',
                  ),
                  trailing: IconButton(
                    onPressed: () => _openPrivacyWebsite(context),
                    icon: const Icon(Icons.open_in_new_rounded),
                    tooltip: 'Open privacy link',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
