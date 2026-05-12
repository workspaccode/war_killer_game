import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'War Killer Game'**
  String get appTitle;

  /// No description provided for @menuStartGame.
  ///
  /// In en, this message translates to:
  /// **'Start Game'**
  String get menuStartGame;

  /// No description provided for @menuSelectCharacter.
  ///
  /// In en, this message translates to:
  /// **'Select Character'**
  String get menuSelectCharacter;

  /// No description provided for @menuProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get menuProfile;

  /// No description provided for @menuSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get menuSettings;

  /// No description provided for @menuEnemyInfo.
  ///
  /// In en, this message translates to:
  /// **'Enemy Info'**
  String get menuEnemyInfo;

  /// No description provided for @menuSelectedCharacter.
  ///
  /// In en, this message translates to:
  /// **'Selected Character: {name}'**
  String menuSelectedCharacter(String name);

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @errorNoCharacter.
  ///
  /// In en, this message translates to:
  /// **'No character selected. Go back and select one.'**
  String get errorNoCharacter;

  /// No description provided for @selectCharacterTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Character'**
  String get selectCharacterTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get profileLevel;

  /// No description provided for @profileExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get profileExperience;

  /// No description provided for @profileBestScore.
  ///
  /// In en, this message translates to:
  /// **'Best Score'**
  String get profileBestScore;

  /// No description provided for @profileRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get profileRename;

  /// No description provided for @profileResetProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset Progress'**
  String get profileResetProgress;

  /// No description provided for @profilePlayerName.
  ///
  /// In en, this message translates to:
  /// **'Player Name'**
  String get profilePlayerName;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsMusicVolume.
  ///
  /// In en, this message translates to:
  /// **'Music Volume'**
  String get settingsMusicVolume;

  /// No description provided for @settingsSfxVolume.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects Volume'**
  String get settingsSfxVolume;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @enemyInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Enemy Info'**
  String get enemyInfoTitle;

  /// No description provided for @enemyStatHp.
  ///
  /// In en, this message translates to:
  /// **'HP'**
  String get enemyStatHp;

  /// No description provided for @enemyStatAtk.
  ///
  /// In en, this message translates to:
  /// **'ATK'**
  String get enemyStatAtk;

  /// No description provided for @enemyStatSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get enemyStatSpeed;

  /// No description provided for @enemyGoblinName.
  ///
  /// In en, this message translates to:
  /// **'Goblin'**
  String get enemyGoblinName;

  /// No description provided for @enemyGoblinDescription.
  ///
  /// In en, this message translates to:
  /// **'Basic enemy. Moves toward the player and strikes on contact.'**
  String get enemyGoblinDescription;

  /// No description provided for @gameTitle.
  ///
  /// In en, this message translates to:
  /// **'Game - {name}'**
  String gameTitle(String name);

  /// No description provided for @gameHudHp.
  ///
  /// In en, this message translates to:
  /// **'HP: {hp} / {max}'**
  String gameHudHp(int hp, int max);

  /// No description provided for @gameHudScoreEnemies.
  ///
  /// In en, this message translates to:
  /// **'Score: {score}    Enemies: {count}'**
  String gameHudScoreEnemies(int score, int count);

  /// No description provided for @gameDirLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get gameDirLeft;

  /// No description provided for @gameDirRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get gameDirRight;

  /// No description provided for @gameDirForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get gameDirForward;

  /// No description provided for @gameDirBackward.
  ///
  /// In en, this message translates to:
  /// **'Backward'**
  String get gameDirBackward;

  /// No description provided for @gameActionAttack.
  ///
  /// In en, this message translates to:
  /// **'Attack'**
  String get gameActionAttack;

  /// No description provided for @resultVictoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Victory!'**
  String get resultVictoryTitle;

  /// No description provided for @resultGameOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Game Over'**
  String get resultGameOverTitle;

  /// No description provided for @resultVictoryBody.
  ///
  /// In en, this message translates to:
  /// **'You defeated all enemies. Score: {score}'**
  String resultVictoryBody(int score);

  /// No description provided for @resultDefeatBody.
  ///
  /// In en, this message translates to:
  /// **'You were defeated. Score: {score}'**
  String resultDefeatBody(int score);

  /// No description provided for @resultMainMenu.
  ///
  /// In en, this message translates to:
  /// **'Main Menu'**
  String get resultMainMenu;

  /// No description provided for @resultRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get resultRetry;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
