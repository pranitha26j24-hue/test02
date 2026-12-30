import 'package:material_ui/material_ui.dart';

/// Supported languages in NotiLingo with native script labels and RTL metadata.
enum AppLanguage {
  en('en', 'English', 'English', 'EN', false),
  ta('ta', 'Tamil', 'தமிழ்', 'TA', false),
  hi('hi', 'Hindi', 'हिन्दी', 'HI', false),
  es('es', 'Spanish', 'Español', 'ES', false),
  fr('fr', 'French', 'Français', 'FR', false),
  zh('zh', 'Chinese', '中文', 'ZH', false),
  ar('ar', 'Arabic', 'العربية', 'AR', true);

  const AppLanguage(
    this.code,
    this.englishName,
    this.nativeName,
    this.shortCode,
    this.isRtl,
  );

  final String code;
  final String englishName;
  final String nativeName;
  final String shortCode;
  final bool isRtl;

  TextDirection get textDirection =>
      isRtl ? TextDirection.rtl : TextDirection.ltr;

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
