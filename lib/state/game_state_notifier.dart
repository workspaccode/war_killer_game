import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/game_constants.dart';
import '../models/character.dart';
import '../models/enemy.dart';
import 'player_profile_notifier.dart';

enum GameStatus { idle, playing, paused, victory, gameOver }

class GameState {
  const GameState({
    required this.status,
    required this.playerX,
    required this.playerZ,
    required this.playerHp,
    required this.maxHp,
    required this.playerAttackPower,
    required this.playerAttackCooldownRemaining,
    required this.score,
    required this.enemies,
    required this.enemiesKilled,
  });

  const GameState.initial()
    : status = GameStatus.idle,
      playerX = 0,
      playerZ = 0,
      playerHp = 0,
      maxHp = 0,
      playerAttackPower = 0,
      playerAttackCooldownRemaining = 0,
      score = 0,
      enemies = const [],
      enemiesKilled = 0;

  final GameStatus status;
  final double playerX;
  final double playerZ;
  final int playerHp;
  final int maxHp;
  final int playerAttackPower;
  final double playerAttackCooldownRemaining;
  final int score;
  final List<EnemyState> enemies;
  final int enemiesKilled;

  bool get isOver =>
      status == GameStatus.victory || status == GameStatus.gameOver;

  GameState copyWith({
    GameStatus? status,
    double? playerX,
    double? playerZ,
    int? playerHp,
    int? maxHp,
    int? playerAttackPower,
    double? playerAttackCooldownRemaining,
    int? score,
    List<EnemyState>? enemies,
    int? enemiesKilled,
  }) {
    return GameState(
      status: status ?? this.status,
      playerX: playerX ?? this.playerX,
      playerZ: playerZ ?? this.playerZ,
      playerHp: playerHp ?? this.playerHp,
      maxHp: maxHp ?? this.maxHp,
      playerAttackPower: playerAttackPower ?? this.playerAttackPower,
      playerAttackCooldownRemaining:
          playerAttackCooldownRemaining ?? this.playerAttackCooldownRemaining,
      score: score ?? this.score,
      enemies: enemies ?? this.enemies,
      enemiesKilled: enemiesKilled ?? this.enemiesKilled,
    );
  }
}

class GameStateNotifier extends StateNotifier<GameState> {
  GameStateNotifier(this._ref)
    : _rng = Random(),
      super(const GameState.initial());

  final Ref _ref;
  final Random _rng;
  int _nextEnemyId = 0;

  void start(Character character) {
    character.resetHealth();
    _nextEnemyId = 0;
    state = GameState(
      status: GameStatus.playing,
      playerX: 0,
      playerZ: 0,
      playerHp: character.currentHealth,
      maxHp: character.maxHealth,
      playerAttackPower: character.attackPower,
      playerAttackCooldownRemaining: 0,
      score: 0,
      enemies: _spawnWave(GameConstants.waveSize),
      enemiesKilled: 0,
    );
  }

  List<EnemyState> _spawnWave(int count) {
    return List.generate(count, (_) {
      final angle = _rng.nextDouble() * 2 * pi;
      const r = GameConstants.waveSpawnRadius;
      return EnemyState.spawn(
        id: _nextEnemyId++,
        x: (cos(angle) * r).clamp(
          GameConstants.mapMinX,
          GameConstants.mapMaxX,
        ),
        z: (sin(angle) * r).clamp(
          GameConstants.mapMinZ,
          GameConstants.mapMaxZ,
        ),
      );
    });
  }

  void move({double dx = 0, double dz = 0}) {
    if (state.status != GameStatus.playing) return;
    final nextX = (state.playerX + dx).clamp(
      GameConstants.mapMinX,
      GameConstants.mapMaxX,
    );
    final nextZ = (state.playerZ + dz).clamp(
      GameConstants.mapMinZ,
      GameConstants.mapMaxZ,
    );
    state = state.copyWith(playerX: nextX, playerZ: nextZ);
  }

  void playerAttack() {
    if (state.status != GameStatus.playing) return;
    if (state.playerAttackCooldownRemaining > 0) return;

    final target = _nearestAliveEnemyInRange(GameConstants.playerAttackRange);
    if (target == null) {
      state = state.copyWith(
        playerAttackCooldownRemaining: GameConstants.playerAttackCooldown,
      );
      return;
    }

    final newHp = target.hp - state.playerAttackPower;
    final updatedEnemies = <EnemyState>[];
    int killedDelta = 0;
    int scoreDelta = 0;
    int expDelta = 0;

    for (final e in state.enemies) {
      if (e.id != target.id) {
        updatedEnemies.add(e);
        continue;
      }
      if (newHp <= 0) {
        killedDelta++;
        scoreDelta += GameConstants.scorePerKill;
        expDelta += GameConstants.expPerKill;
      } else {
        updatedEnemies.add(e.copyWith(hp: newHp));
      }
    }

    final allDead = updatedEnemies.isEmpty;

    state = state.copyWith(
      enemies: updatedEnemies,
      enemiesKilled: state.enemiesKilled + killedDelta,
      score: state.score + scoreDelta,
      playerAttackCooldownRemaining: GameConstants.playerAttackCooldown,
      status: allDead ? GameStatus.victory : state.status,
    );

    if (expDelta > 0) {
      // Fire-and-forget — persistence is async, gameplay continues.
      // ignore: unawaited_futures
      _ref.read(playerProfileProvider.notifier).gainExp(expDelta);
    }

    if (allDead) {
      // ignore: unawaited_futures
      _ref.read(playerProfileProvider.notifier).recordScore(state.score);
    }
  }

  EnemyState? _nearestAliveEnemyInRange(double range) {
    EnemyState? nearest;
    double bestDist = double.infinity;
    for (final e in state.enemies) {
      if (!e.isAlive) continue;
      final d = _distance(state.playerX, state.playerZ, e.x, e.z);
      if (d <= range && d < bestDist) {
        bestDist = d;
        nearest = e;
      }
    }
    return nearest;
  }

  void tick(double dt) {
    if (state.status != GameStatus.playing) return;
    if (dt <= 0) return;

    final updatedEnemies = <EnemyState>[];
    int playerDamageTaken = 0;

    for (final e in state.enemies) {
      // Move toward player
      final dx = state.playerX - e.x;
      final dz = state.playerZ - e.z;
      final dist = sqrt(dx * dx + dz * dz);

      double newX = e.x;
      double newZ = e.z;
      double newCd = (e.attackCooldownRemaining - dt).clamp(
        0.0,
        double.infinity,
      );

      if (dist > GameConstants.enemyAttackRange && dist > 0.0001) {
        final step = (e.speed * dt).clamp(0, dist);
        newX = (e.x + (dx / dist) * step).clamp(
          GameConstants.mapMinX,
          GameConstants.mapMaxX,
        );
        newZ = (e.z + (dz / dist) * step).clamp(
          GameConstants.mapMinZ,
          GameConstants.mapMaxZ,
        );
      } else if (newCd == 0) {
        // In range and cooldown ready — attack player
        playerDamageTaken += e.attackPower;
        newCd = GameConstants.enemyAttackCooldown;
      }

      updatedEnemies.add(
        e.copyWith(x: newX, z: newZ, attackCooldownRemaining: newCd),
      );
    }

    final newHp = (state.playerHp - playerDamageTaken).clamp(0, state.maxHp);
    final newPlayerCd = (state.playerAttackCooldownRemaining - dt).clamp(
      0.0,
      double.infinity,
    );
    final isDead = newHp == 0;

    state = state.copyWith(
      enemies: updatedEnemies,
      playerHp: newHp,
      playerAttackCooldownRemaining: newPlayerCd,
      status: isDead ? GameStatus.gameOver : state.status,
    );

    if (isDead) {
      // ignore: unawaited_futures
      _ref.read(playerProfileProvider.notifier).recordScore(state.score);
    }
  }

  void pause() {
    if (state.status == GameStatus.playing) {
      state = state.copyWith(status: GameStatus.paused);
    }
  }

  void resume() {
    if (state.status == GameStatus.paused) {
      state = state.copyWith(status: GameStatus.playing);
    }
  }

  void reset() {
    state = const GameState.initial();
  }

  static double _distance(double ax, double az, double bx, double bz) {
    final dx = ax - bx;
    final dz = az - bz;
    return sqrt(dx * dx + dz * dz);
  }
}

final gameStateProvider =
    StateNotifierProvider<GameStateNotifier, GameState>(
      (ref) => GameStateNotifier(ref),
    );
