import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/generated/app_localizations.dart';
import '../state/locale_notifier.dart';
import '../state/settings_notifier.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.settingsMusicVolume),
          Slider(
            value: settings.musicVolume,
            onChanged: (v) => notifier.setMusicVolume(v),
            divisions: 10,
            label: (settings.musicVolume * 100).round().toString(),
          ),
          const SizedBox(height: 16),
          Text(l10n.settingsSfxVolume),
          Slider(
            value: settings.soundEffectsVolume,
            onChanged: (v) => notifier.setSfxVolume(v),
            divisions: 10,
            label: (settings.soundEffectsVolume * 100).round().toString(),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.settingsLanguage,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          RadioGroup<Locale?>(
            groupValue: locale,
            onChanged: (v) => ref.read(localeProvider.notifier).setLocale(v),
            child: Column(
              children: [
                RadioListTile<Locale?>(
                  value: null,
                  title: Text(l10n.languageSystem),
                ),
                RadioListTile<Locale?>(
                  value: const Locale('en'),
                  title: Text(l10n.languageEnglish),
                ),
                RadioListTile<Locale?>(
                  value: const Locale('ar'),
                  title: Text(l10n.languageArabic),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
