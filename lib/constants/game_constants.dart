class GameConstants {
  GameConstants._();

  // Movement & camera
  static const double moveStep = 0.5;
  static const double cameraZoom = 10;

  // Map bounds
  static const double mapMinX = -10;
  static const double mapMaxX = 10;
  static const double mapMinZ = -10;
  static const double mapMaxZ = 10;

  // Assets
  static const String cubeAsset = 'assets/cube/cube.obj';

  // Progression
  static const int expPerLevelBase = 100;
  static const double expCurveFactor = 1.5;
  static const int expPerKill = 25;
  static const int scorePerKill = 10;

  // Settings defaults
  static const double defaultMusicVolume = 0.5;
  static const double defaultSfxVolume = 0.5;

  // Combat
  static const double playerAttackRange = 1.5;
  static const double enemyAttackRange = 1.2;
  static const double enemyAttackCooldown = 1.5; // seconds
  static const double playerAttackCooldown = 0.5; // seconds

  // Enemy defaults
  static const int enemyMaxHp = 30;
  static const int enemyAttackPower = 5;
  static const double enemySpeed = 0.8; // units per second

  // Wave
  static const int waveSize = 3;
  static const double waveSpawnRadius = 6;
}
