import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/app_providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  static const _slides = [
    ('Welcome', 'All calculators in one app, fully offline.'),
    ('Fast', 'Real-time outputs and easy navigation.'),
    ('Private', 'No network calls, your data stays local.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (value) => setState(() => _index = value),
                itemCount: _slides.length,
                itemBuilder: (context, i) {
                  final slide = _slides[i];
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.calculate_rounded, size: 84, color: Theme.of(context).colorScheme.primary),
                        const SizedBox(height: 20),
                        Text(slide.$1, style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 12),
                        Text(slide.$2, textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text('${_index + 1}/${_slides.length}'),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () async {
                      if (_index < _slides.length - 1) {
                        await _controller.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                        return;
                      }
                      await ref.read(appSettingsProvider.notifier).completeOnboarding();
                      if (context.mounted) context.go('/');
                    },
                    child: Text(_index == _slides.length - 1 ? 'Start Calculating' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
