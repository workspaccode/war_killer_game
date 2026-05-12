import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_cube/flutter_cube.dart' as cube;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/game_constants.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/character.dart';
import '../state/game_state_notifier.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({required this.character, super.key});

  final Character character;

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen>
    with SingleTickerProviderStateMixin {
  late final cube.Object _playerObject;
  late final Ticker _ticker;
  Duration _lastTickElapsed = Duration.zero;
  cube.Scene? _scene;
  final Map<int, cube.Object> _enemyObjects = {};
  bool _resultShown = false;

  @override
  void initState() {
    super.initState();
    _playerObject = cube.Object(fileName: GameConstants.cubeAsset);
    _ticker = createTicker(_onTick);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(gameStateProvider.notifier).start(widget.character);
      _ticker.start();
    });
  }

  void _onTick(Duration elapsed) {
    final dt = (elapsed - _lastTickElapsed).inMicroseconds / 1e6;
    _lastTickElapsed = elapsed;
    if (dt <= 0) return;
    ref.read(gameStateProvider.notifier).tick(dt);
    _syncScene();
  }

  void _syncScene() {
    final scene = _scene;
    if (scene == null) return;
    final game = ref.read(gameStateProvider);

    _playerObject.position.x = game.playerX;
    _playerObject.position.z = game.playerZ;

    final liveIds = <int>{};
    for (final e in game.enemies) {
      liveIds.add(e.id);
      final existing = _enemyObjects[e.id];
      if (existing == null) {
        final obj = cube.Object(fileName: GameConstants.cubeAsset);
        obj.position.x = e.x;
        obj.position.z = e.z;
        obj.scale.setValues(0.6, 0.6, 0.6);
        _enemyObjects[e.id] = obj;
        scene.world.add(obj);
      } else {
        existing.position.x = e.x;
        existing.position.z = e.z;
      }
    }

    final toRemove =
        _enemyObjects.keys.where((id) => !liveIds.contains(id)).toList();
    for (final id in toRemove) {
      final obj = _enemyObjects.remove(id);
      if (obj != null) {
        scene.world.remove(obj);
      }
    }

    scene.update();
  }

  void _move({double dx = 0, double dz = 0}) {
    ref.read(gameStateProvider.notifier).move(dx: dx, dz: dz);
    _syncScene();
  }

  void _attack() {
    ref.read(gameStateProvider.notifier).playerAttack();
    _syncScene();
  }

  Future<void> _showResult(GameStatus status) async {
    if (_resultShown) return;
    _resultShown = true;
    _ticker.stop();
    final l10n = AppLocalizations.of(context);
    final isVictory = status == GameStatus.victory;
    final score = ref.read(gameStateProvider).score;
    final result = await showDialog<_ResultAction>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(
          isVictory ? l10n.resultVictoryTitle : l10n.resultGameOverTitle,
        ),
        content: Text(
          isVictory
              ? l10n.resultVictoryBody(score)
              : l10n.resultDefeatBody(score),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, _ResultAction.menu),
            child: Text(l10n.resultMainMenu),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, _ResultAction.retry),
            child: Text(l10n.resultRetry),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (result == _ResultAction.retry) {
      _resetForRetry();
    } else {
      Navigator.of(context).popUntil((r) => r.isFirst);
    }
  }

  void _resetForRetry() {
    for (final obj in _enemyObjects.values) {
      _scene?.world.remove(obj);
    }
    _enemyObjects.clear();
    _resultShown = false;
    _lastTickElapsed = Duration.zero;
    ref.read(gameStateProvider.notifier).start(widget.character);
    _ticker.start();
    _syncScene();
  }

  @override
  void dispose() {
    _ticker.dispose();
    ref.read(gameStateProvider.notifier).reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    ref.listen<GameState>(gameStateProvider, (prev, next) {
      if (next.isOver && (prev?.isOver != true)) {
        // ignore: unawaited_futures
        _showResult(next.status);
      }
    });

    final game = ref.watch(gameStateProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.gameTitle(widget.character.name))),
      body: Column(
        children: [
          _HudBar(
            hp: game.playerHp,
            maxHp: game.maxHp,
            score: game.score,
            enemiesLeft: game.enemies.length,
          ),
          Expanded(
            child: cube.Cube(
              onSceneCreated: (cube.Scene scene) {
                _scene = scene;
                scene.world.add(_playerObject);
                scene.camera.zoom = GameConstants.cameraZoom;
                _syncScene();
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _move(dx: -GameConstants.moveStep),
                  child: Text(l10n.gameDirLeft),
                ),
                ElevatedButton(
                  onPressed: () => _move(dx: GameConstants.moveStep),
                  child: Text(l10n.gameDirRight),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => _move(dz: -GameConstants.moveStep),
                child: Text(l10n.gameDirForward),
              ),
              ElevatedButton(
                onPressed: () => _move(dz: GameConstants.moveStep),
                child: Text(l10n.gameDirBackward),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed:
                  game.playerAttackCooldownRemaining > 0 ? null : _attack,
              icon: const Icon(Icons.flash_on),
              label: Text(l10n.gameActionAttack),
            ),
          ),
        ],
      ),
    );
  }
}

enum _ResultAction { retry, menu }

class _HudBar extends ConsumerWidget {
  const _HudBar({
    required this.hp,
    required this.maxHp,
    required this.score,
    required this.enemiesLeft,
  });

  final int hp;
  final int maxHp;
  final int score;
  final int enemiesLeft;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ratio = maxHp == 0 ? 0.0 : hp / maxHp;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(l10n.gameHudHp(hp, maxHp))),
              Text(l10n.gameHudScoreEnemies(score, enemiesLeft)),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            backgroundColor: Colors.grey.shade300,
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}
