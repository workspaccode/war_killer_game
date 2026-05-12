import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/settings_notifier.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Music Volume'),
            Slider(
              value: settings.musicVolume,
              onChanged: (v) => notifier.setMusicVolume(v),
              divisions: 10,
              label: (settings.musicVolume * 100).round().toString(),
            ),
            const SizedBox(height: 16),
            const Text('Sound Effects Volume'),
            Slider(
              value: settings.soundEffectsVolume,
              onChanged: (v) => notifier.setSfxVolume(v),
              divisions: 10,
              label: (settings.soundEffectsVolume * 100).round().toString(),
            ),
          ],
        ),
      ),
    );
  }
}
