// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'War Killer Game';

  @override
  String get menuStartGame => 'Start Game';

  @override
  String get menuSelectCharacter => 'Select Character';

  @override
  String get menuProfile => 'Profile';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuEnemyInfo => 'Enemy Info';

  @override
  String menuSelectedCharacter(String name) {
    return 'Selected Character: $name';
  }

  @override
  String get errorTitle => 'Error';

  @override
  String get errorNoCharacter =>
      'No character selected. Go back and select one.';

  @override
  String get selectCharacterTitle => 'Select Character';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileLevel => 'Level';

  @override
  String get profileExperience => 'Experience';

  @override
  String get profileBestScore => 'Best Score';

  @override
  String get profileRename => 'Rename';

  @override
  String get profileResetProgress => 'Reset Progress';

  @override
  String get profilePlayerName => 'Player Name';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionSave => 'Save';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsMusicVolume => 'Music Volume';

  @override
  String get settingsSfxVolume => 'Sound Effects Volume';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get enemyInfoTitle => 'Enemy Info';

  @override
  String get enemyStatHp => 'HP';

  @override
  String get enemyStatAtk => 'ATK';

  @override
  String get enemyStatSpeed => 'Speed';

  @override
  String get enemyGoblinName => 'Goblin';

  @override
  String get enemyGoblinDescription =>
      'Basic enemy. Moves toward the player and strikes on contact.';

  @override
  String gameTitle(String name) {
    return 'Game - $name';
  }

  @override
  String gameHudHp(int hp, int max) {
    return 'HP: $hp / $max';
  }

  @override
  String gameHudScoreEnemies(int score, int count) {
    return 'Score: $score    Enemies: $count';
  }

  @override
  String get gameDirLeft => 'Left';

  @override
  String get gameDirRight => 'Right';

  @override
  String get gameDirForward => 'Forward';

  @override
  String get gameDirBackward => 'Backward';

  @override
  String get gameActionAttack => 'Attack';

  @override
  String get resultVictoryTitle => 'Victory!';

  @override
  String get resultGameOverTitle => 'Game Over';

  @override
  String resultVictoryBody(int score) {
    return 'You defeated all enemies. Score: $score';
  }

  @override
  String resultDefeatBody(int score) {
    return 'You were defeated. Score: $score';
  }

  @override
  String get resultMainMenu => 'Main Menu';

  @override
  String get resultRetry => 'Retry';
}
