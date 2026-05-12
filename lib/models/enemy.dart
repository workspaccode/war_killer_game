import '../constants/game_constants.dart';

class EnemyState {
  const EnemyState({
    required this.id,
    required this.name,
    required this.x,
    required this.z,
    required this.hp,
    required this.maxHp,
    required this.attackPower,
    required this.speed,
    required this.attackCooldownRemaining,
  });

  factory EnemyState.spawn({
    required int id,
    required double x,
    required double z,
    String name = 'Goblin',
    int? hp,
    int? attackPower,
    double? speed,
  }) {
    final maxHp = hp ?? GameConstants.enemyMaxHp;
    return EnemyState(
      id: id,
      name: name,
      x: x,
      z: z,
      hp: maxHp,
      maxHp: maxHp,
      attackPower: attackPower ?? GameConstants.enemyAttackPower,
      speed: speed ?? GameConstants.enemySpeed,
      attackCooldownRemaining: 0,
    );
  }

  final int id;
  final String name;
  final double x;
  final double z;
  final int hp;
  final int maxHp;
  final int attackPower;
  final double speed;
  final double attackCooldownRemaining;

  bool get isAlive => hp > 0;

  EnemyState copyWith({
    double? x,
    double? z,
    int? hp,
    double? attackCooldownRemaining,
  }) {
    return EnemyState(
      id: id,
      name: name,
      x: x ?? this.x,
      z: z ?? this.z,
      hp: hp ?? this.hp,
      maxHp: maxHp,
      attackPower: attackPower,
      speed: speed,
      attackCooldownRemaining:
          attackCooldownRemaining ?? this.attackCooldownRemaining,
    );
  }
}
