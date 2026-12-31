import 'package:material_ui/material_ui.dart';
import 'app_language.dart';

class UserProfile {
  const UserProfile({
    this.displayName = 'Pranitha Rao',
    this.email = 'pranitha26j24@kprcas.ac.in',
    this.mobileNumber = '555-0199',
    this.neighbourhood = 'Green Park',
    this.preferredLanguage = AppLanguage.en,
    this.textScale = 1.0,
    this.themeMode = ThemeMode.light,
    this.autoTranslate = true,
    this.isRegistered = false,
  });

  final String displayName;
  final String email;
  final String mobileNumber;
  final String neighbourhood;
  final AppLanguage preferredLanguage;
  final double textScale;
  final ThemeMode themeMode;
  final bool autoTranslate;
  final bool isRegistered;

  UserProfile copyWith({
    String? displayName,
    String? email,
    String? mobileNumber,
    String? neighbourhood,
    AppLanguage? preferredLanguage,
    double? textScale,
    ThemeMode? themeMode,
    bool? autoTranslate,
    bool? isRegistered,
  }) {
    return UserProfile(
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      neighbourhood: neighbourhood ?? this.neighbourhood,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      textScale: textScale ?? this.textScale,
      themeMode: themeMode ?? this.themeMode,
      autoTranslate: autoTranslate ?? this.autoTranslate,
      isRegistered: isRegistered ?? this.isRegistered,
    );
  }

  Map<String, dynamic> toJson() => {
        'displayName': displayName,
        'email': email,
        'mobileNumber': mobileNumber,
        'neighbourhood': neighbourhood,
        'preferredLanguage': preferredLanguage.code,
        'textScale': textScale,
        'themeMode': themeMode.name,
        'autoTranslate': autoTranslate,
        'isRegistered': isRegistered,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final modeName = json['themeMode'] as String? ?? 'light';
    final mode = ThemeMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ThemeMode.light,
    );

    return UserProfile(
      displayName: json['displayName'] as String? ?? 'Pranitha Rao',
      email: json['email'] as String? ?? 'pranitha26j24@kprcas.ac.in',
      mobileNumber: json['mobileNumber'] as String? ?? '555-0199',
      neighbourhood: json['neighbourhood'] as String? ?? 'Green Park',
      preferredLanguage:
          AppLanguage.fromCode(json['preferredLanguage'] as String?),
      textScale: (json['textScale'] as num?)?.toDouble() ?? 1.0,
      themeMode: mode,
      autoTranslate: json['autoTranslate'] as bool? ?? true,
      isRegistered: json['isRegistered'] as bool? ?? false,
    );
  }
}
