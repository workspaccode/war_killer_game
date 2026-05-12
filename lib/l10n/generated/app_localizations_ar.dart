// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'حرب القاتل';

  @override
  String get menuStartGame => 'ابدأ اللعبة';

  @override
  String get menuSelectCharacter => 'اختر شخصية';

  @override
  String get menuProfile => 'الملف الشخصي';

  @override
  String get menuSettings => 'الإعدادات';

  @override
  String get menuEnemyInfo => 'معلومات الأعداء';

  @override
  String menuSelectedCharacter(String name) {
    return 'الشخصية المختارة: $name';
  }

  @override
  String get errorTitle => 'خطأ';

  @override
  String get errorNoCharacter => 'لم يتم اختيار شخصية. ارجع واختر واحدة.';

  @override
  String get selectCharacterTitle => 'اختر شخصية';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileLevel => 'المستوى';

  @override
  String get profileExperience => 'الخبرة';

  @override
  String get profileBestScore => 'أعلى نتيجة';

  @override
  String get profileRename => 'إعادة تسمية';

  @override
  String get profileResetProgress => 'إعادة تعيين التقدم';

  @override
  String get profilePlayerName => 'اسم اللاعب';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionSave => 'حفظ';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsMusicVolume => 'صوت الموسيقى';

  @override
  String get settingsSfxVolume => 'صوت المؤثرات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get languageSystem => 'افتراضي النظام';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get enemyInfoTitle => 'معلومات الأعداء';

  @override
  String get enemyStatHp => 'صحة';

  @override
  String get enemyStatAtk => 'هجوم';

  @override
  String get enemyStatSpeed => 'سرعة';

  @override
  String get enemyGoblinName => 'جوبلن';

  @override
  String get enemyGoblinDescription =>
      'عدو أساسي. يتحرك نحو اللاعب ويهاجم عند الاقتراب.';

  @override
  String gameTitle(String name) {
    return 'لعبة - $name';
  }

  @override
  String gameHudHp(int hp, int max) {
    return 'صحة: $hp / $max';
  }

  @override
  String gameHudScoreEnemies(int score, int count) {
    return 'النتيجة: $score    الأعداء: $count';
  }

  @override
  String get gameDirLeft => 'يسار';

  @override
  String get gameDirRight => 'يمين';

  @override
  String get gameDirForward => 'أمام';

  @override
  String get gameDirBackward => 'خلف';

  @override
  String get gameActionAttack => 'هجوم';

  @override
  String get resultVictoryTitle => 'انتصار!';

  @override
  String get resultGameOverTitle => 'انتهت اللعبة';

  @override
  String resultVictoryBody(int score) {
    return 'هزمت كل الأعداء. النتيجة: $score';
  }

  @override
  String resultDefeatBody(int score) {
    return 'تمت هزيمتك. النتيجة: $score';
  }

  @override
  String get resultMainMenu => 'القائمة الرئيسية';

  @override
  String get resultRetry => 'إعادة';
}
