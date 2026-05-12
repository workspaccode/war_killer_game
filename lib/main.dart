import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:war_killer_game/models/character.dart';
import 'package:war_killer_game/screens/game_screen.dart';
import 'package:war_killer_game/screens/info_enemy_monster/info_enemy_monster_screen.dart';
import 'package:war_killer_game/screens/profile_screen.dart';
import 'package:war_killer_game/screens/select_character/select_character_screen.dart';
import 'package:war_killer_game/screens/settings_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'War Killer Game',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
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
    final selected = _selectedCharacter;
    return Scaffold(
      appBar: AppBar(
        title: const Text('War Killer Game'),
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
              child: const Text('Start Game'),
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
              child: const Text('Select Character'),
            ),
            if (selected != null) Text('Selected Character: ${selected.name}'),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: const Text('Profile'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/settings');
              },
              child: const Text('Settings'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/info-enemy-monster');
              },
              child: const Text('Enemy Info'),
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
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: const Center(
        child: Text('No character selected. Go back and select one.'),
      ),
    );
  }
}
