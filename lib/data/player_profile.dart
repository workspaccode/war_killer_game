import '../constants/game_constants.dart';

class PlayerProfile {
  PlayerProfile({
    required this.playerName,
    this.level = 1,
    this.experience = 0,
    this.bestScore = 0,
  });

  factory PlayerProfile.fromJson(Map<String, dynamic> json) {
    return PlayerProfile(
      playerName: (json['playerName'] as String?) ?? 'Player',
      level: (json['level'] as int?) ?? 1,
      experience: (json['experience'] as int?) ?? 0,
      bestScore: (json['bestScore'] as int?) ?? 0,
    );
  }

  final String playerName;
  int level;
  int experience;
  int bestScore;

  int get expRequiredForNextLevel {
    final double raw =
        GameConstants.expPerLevelBase *
        _pow(GameConstants.expCurveFactor, level - 1);
    return raw.round();
  }

  void gainExp(int amount) {
    if (amount <= 0) return;
    experience += amount;
    while (experience >= expRequiredForNextLevel) {
      experience -= expRequiredForNextLevel;
      level++;
    }
  }

  void recordScore(int score) {
    if (score > bestScore) {
      bestScore = score;
    }
  }

  Map<String, dynamic> toJson() => {
    'playerName': playerName,
    'level': level,
    'experience': experience,
    'bestScore': bestScore,
  };

  PlayerProfile copyWith({
    String? playerName,
    int? level,
    int? experience,
    int? bestScore,
  }) {
    return PlayerProfile(
      playerName: playerName ?? this.playerName,
      level: level ?? this.level,
      experience: experience ?? this.experience,
      bestScore: bestScore ?? this.bestScore,
    );
  }

  static double _pow(double base, int exp) {
    double result = 1;
    for (int i = 0; i < exp; i++) {
      result *= base;
    }
    return result;
  }
}
