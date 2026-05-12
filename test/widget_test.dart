import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:war_killer_game/data/player_profile.dart';
import 'package:war_killer_game/l10n/generated/app_localizations.dart';
import 'package:war_killer_game/main.dart';
import 'package:war_killer_game/models/character.dart';
import 'package:war_killer_game/models/ninja.dart';
import 'package:war_killer_game/models/water_character.dart';
import 'package:war_killer_game/screens/select_character/select_character_screen.dart';

Widget _wrap(Widget child) {
  return ProviderScope(
    child: MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Character', () {
    test('Ninja default stats', () {
      final n = Ninja();
      expect(n.name, 'Ninja');
      expect(n.maxHealth, 100);
      expect(n.currentHealth, 100);
      expect(n.attackPower, 20);
      expect(n.isAlive, isTrue);
    });

    test('WaterCharacter default stats', () {
      final w = WaterCharacter();
      expect(w.name, 'Water');
      expect(w.maxHealth, 120);
      expect(w.attackPower, 15);
    });

    test('takeDamage clamps and flips isAlive', () {
      final c = Character(name: 'Test', maxHealth: 50, attackPower: 10);
      c.takeDamage(20);
      expect(c.currentHealth, 30);
      c.takeDamage(999);
      expect(c.currentHealth, 0);
      expect(c.isAlive, isFalse);
    });

    test('heal clamps to maxHealth', () {
      final c = Character(name: 'Test', maxHealth: 50, attackPower: 10);
      c.takeDamage(30);
      c.heal(999);
      expect(c.currentHealth, 50);
    });
  });

  group('PlayerProfile', () {
    test('gainExp accumulates and levels up', () {
      final p = PlayerProfile(playerName: 'P');
      expect(p.level, 1);
      p.gainExp(50);
      expect(p.level, 1);
      expect(p.experience, 50);
      p.gainExp(60);
      expect(p.level, 2);
      expect(p.experience, 10);
    });

    test('recordScore keeps maximum', () {
      final p = PlayerProfile(playerName: 'P');
      p.recordScore(100);
      p.recordScore(50);
      p.recordScore(200);
      expect(p.bestScore, 200);
    });

    test('JSON round-trip', () {
      final p = PlayerProfile(
        playerName: 'Alice',
        level: 5,
        experience: 42,
        bestScore: 999,
      );
      final restored = PlayerProfile.fromJson(p.toJson());
      expect(restored.playerName, 'Alice');
      expect(restored.level, 5);
      expect(restored.experience, 42);
      expect(restored.bestScore, 999);
    });
  });

  group('SelectCharacterScreen', () {
    testWidgets('lists Ninja and Water (en locale)', (tester) async {
      await tester.pumpWidget(_wrap(const SelectCharacterScreen()));
      await tester.pumpAndSettle();
      expect(find.text('Ninja'), findsOneWidget);
      expect(find.text('Water'), findsOneWidget);
    });
  });

  group('MainMenuScreen', () {
    testWidgets('Start Game disabled until character selected', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MyApp()));
      await tester.pumpAndSettle();
      final startBtn = tester.widget<ElevatedButton>(
        find.widgetWithText(ElevatedButton, 'Start Game'),
      );
      expect(startBtn.onPressed, isNull);
    });
  });
}
