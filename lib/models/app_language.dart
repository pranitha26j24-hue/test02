import 'package:material_ui/material_ui.dart';

/// Supported languages in NotiLingo covering English, major Indian regional
/// languages (Tamil, Hindi, Malayalam, Telugu, Kannada, Bengali, Marathi),
/// and widely spoken global community languages.
enum AppLanguage {
  en('en', 'English', 'English', 'EN', false, true, 'Global'),
  ta('ta', 'Tamil', 'தமிழ்', 'TA', false, true, 'Regional • India'),
  hi('hi', 'Hindi', 'हिन्दी', 'HI', false, true, 'Regional • India'),
  ml('ml', 'Malayalam', 'മലയാളം', 'ML', false, true, 'Regional • India'),
  te('te', 'Telugu', 'తెలుగు', 'TE', false, true, 'Regional • India'),
  kn('kn', 'Kannada', 'ಕನ್ನಡ', 'KN', false, true, 'Regional • India'),
  bn('bn', 'Bengali', 'বাংলা', 'BN', false, true, 'Regional • India'),
  mr('mr', 'Marathi', 'मराठी', 'MR', false, true, 'Regional • India'),
  es('es', 'Spanish', 'Español', 'ES', false, false, 'Global'),
  fr('fr', 'French', 'Français', 'FR', false, false, 'Global'),
  zh('zh', 'Chinese', '中文', 'ZH', false, false, 'Global'),
  ar('ar', 'Arabic', 'العربية', 'AR', true, false, 'Global • RTL');

  const AppLanguage(
    this.code,
    this.englishName,
    this.nativeName,
    this.shortCode,
    this.isRtl,
    this.isRegional,
    this.regionLabel,
  );

  final String code;
  final String englishName;
  final String nativeName;
  final String shortCode;
  final bool isRtl;
  final bool isRegional;
  final String regionLabel;

  TextDirection get textDirection =>
      isRtl ? TextDirection.rtl : TextDirection.ltr;

  static List<AppLanguage> get regionalLanguages =>
      AppLanguage.values.where((l) => l.isRegional).toList();

  static List<AppLanguage> get globalLanguages =>
      AppLanguage.values.where((l) => !l.isRegional).toList();

  static AppLanguage fromCode(String? code) {
    if (code == null) return AppLanguage.en;
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code.toLowerCase(),
      orElse: () => AppLanguage.en,
    );
  }
}

/// Supported neighbourhood zones shown across notices and classes.
class Neighbourhoods {
  const Neighbourhoods._();

  static const String all = 'All Areas';
  static const List<String> zones = [
    all,
    'Green Park',
    'Oakwood East',
    'Riverbend',
    'Market Square',
  ];

  static const List<String> selectableZones = [
    'Green Park',
    'Oakwood East',
    'Riverbend',
    'Market Square',
  ];
}
