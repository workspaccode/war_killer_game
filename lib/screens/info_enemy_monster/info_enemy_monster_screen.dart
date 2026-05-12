import 'package:flutter/material.dart';

import '../../constants/game_constants.dart';

class InfoEnemyMonsterScreen extends StatelessWidget {
  const InfoEnemyMonsterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final enemies = <_EnemyInfo>[
      const _EnemyInfo(
        name: 'Goblin',
        hp: GameConstants.enemyMaxHp,
        attack: GameConstants.enemyAttackPower,
        speed: GameConstants.enemySpeed,
        description: 'Basic enemy. Moves toward the player and strikes on contact.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Enemy Info')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: enemies.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final e = enemies[i];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    e.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text('HP: ${e.hp}    ATK: ${e.attack}    Speed: ${e.speed}'),
                  const SizedBox(height: 8),
                  Text(e.description),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EnemyInfo {
  const _EnemyInfo({
    required this.name,
    required this.hp,
    required this.attack,
    required this.speed,
    required this.description,
  });

  final String name;
  final int hp;
  final int attack;
  final double speed;
  final String description;
}
