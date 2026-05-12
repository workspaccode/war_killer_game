import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:war_killer_game/l10n/generated/app_localizations.dart';
import 'package:war_killer_game/models/character.dart';
import 'package:war_killer_game/screens/game_screen.dart';
import 'package:war_killer_game/screens/info_enemy_monster/info_enemy_monster_screen.dart';
import 'package:war_killer_game/screens/profile_screen.dart';
import 'package:war_killer_game/screens/select_character/select_character_screen.dart';
import 'package:war_killer_game/screens/settings_screen.dart';
import 'package:war_killer_game/state/locale_notifier.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

    return MaterialApp(
      onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainMenuScreen(),
        '/select-character': (context) => const SelectCharacterScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/info-enemy-monster': (context) => const InfoEnemyMonsterScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name != '/game') return null;
        final args = settings.arguments;
        if (args is! Character) {
          return MaterialPageRoute<void>(
            builder: (_) => const _InvalidGameArgsScreen(),
          );
        }
        return MaterialPageRoute<void>(
          builder: (_) => GameScreen(character: args),
        );
      },
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF6A1B1B),
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
    );
  }
}

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  Character? _selectedCharacter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selected = _selectedCharacter;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: selected != null
                  ? () {
                      Navigator.pushNamed(
                        context,
                        '/game',
                        arguments: selected,
                      );
                    }
                  : null,
              child: Text(l10n.menuStartGame),
            ),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed(
                  context,
                  '/select-character',
                );
                if (!mounted) return;
                if (result is Character) {
                  setState(() {
                    _selectedCharacter = result;
                  });
                }
              },
              child: Text(l10n.menuSelectCharacter),
            ),
            if (selected != null)
              Text(l10n.menuSelectedCharacter(selected.name)),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: Text(l10n.menuProfile),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/settings');
              },
              child: Text(l10n.menuSettings),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/info-enemy-monster');
              },
              child: Text(l10n.menuEnemyInfo),
            ),
          ],
        ),
      ),
    );
  }
}

class _InvalidGameArgsScreen extends StatelessWidget {
  const _InvalidGameArgsScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.errorTitle)),
      body: Center(child: Text(l10n.errorNoCharacter)),
    );
  }
}
