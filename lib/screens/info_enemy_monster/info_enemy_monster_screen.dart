import 'package:flutter/material.dart';

import '../../constants/game_constants.dart';
import '../../l10n/generated/app_localizations.dart';

class InfoEnemyMonsterScreen extends StatelessWidget {
  const InfoEnemyMonsterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final enemies = <_EnemyInfo>[
      _EnemyInfo(
        name: l10n.enemyGoblinName,
        hp: GameConstants.enemyMaxHp,
        attack: GameConstants.enemyAttackPower,
        speed: GameConstants.enemySpeed,
        description: l10n.enemyGoblinDescription,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.enemyInfoTitle)),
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
                  Text(
                    '${l10n.enemyStatHp}: ${e.hp}    ${l10n.enemyStatAtk}: ${e.attack}    ${l10n.enemyStatSpeed}: ${e.speed}',
                  ),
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
