import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:war_killer_game/constants/game_constants.dart';
import 'package:war_killer_game/models/ninja.dart';
import 'package:war_killer_game/state/game_state_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('GameStateNotifier', () {
    test('start initializes player HP and spawns wave', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(gameStateProvider.notifier).start(Ninja());
      final state = container.read(gameStateProvider);

      expect(state.status, GameStatus.playing);
      expect(state.playerHp, 100);
      expect(state.maxHp, 100);
      expect(state.enemies.length, GameConstants.waveSize);
      expect(state.score, 0);
    });

    test('move clamps to map bounds', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(gameStateProvider.notifier);
      notifier.start(Ninja());

      for (int i = 0; i < 100; i++) {
        notifier.move(dx: 1);
      }
      expect(
        container.read(gameStateProvider).playerX,
        GameConstants.mapMaxX,
      );
    });

    test('playerAttack respects cooldown', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(gameStateProvider.notifier);
      notifier.start(Ninja());

      notifier.playerAttack();
      final cdAfterFirst = container
          .read(gameStateProvider)
          .playerAttackCooldownRemaining;
      expect(cdAfterFirst, GameConstants.playerAttackCooldown);

      notifier.playerAttack();
      // Cooldown should still be max (didn't fire again).
      expect(
        container.read(gameStateProvider).playerAttackCooldownRemaining,
        GameConstants.playerAttackCooldown,
      );
    });

    test('tick moves enemies toward player', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(gameStateProvider.notifier);
      notifier.start(Ninja());
      final before = container.read(gameStateProvider).enemies.first;

      notifier.tick(1.0);

      final after = container
          .read(gameStateProvider)
          .enemies
          .firstWhere((e) => e.id == before.id);
      final beforeDist = _dist(before.x, before.z, 0, 0);
      final afterDist = _dist(after.x, after.z, 0, 0);
      expect(afterDist, lessThan(beforeDist));
    });

    test('gameOver when player HP reaches 0', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(gameStateProvider.notifier);
      notifier.start(Ninja());

      // Simulate many ticks — enemies will reach the player and deal damage.
      for (int i = 0; i < 200; i++) {
        notifier.tick(0.5);
        if (container.read(gameStateProvider).status == GameStatus.gameOver) {
          break;
        }
      }

      expect(
        container.read(gameStateProvider).status,
        GameStatus.gameOver,
      );
    });
  });
}

double _dist(double ax, double az, double bx, double bz) {
  final dx = ax - bx;
  final dz = az - bz;
  return (dx * dx + dz * dz);
}
