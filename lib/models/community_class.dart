import 'package:material_ui/material_ui.dart';
import 'app_language.dart';
import '../theme/app_theme.dart';

enum ClassCategory {
  language('Language', Icons.forum_rounded, AppColors.primaryTeal, AppColors.primaryTealSoft),
  digital('Digital Skills', Icons.devices_rounded, AppColors.infoSlate, AppColors.infoSlateSoft),
  wellness('Health & Yoga', Icons.self_improvement_rounded, AppColors.successSage, AppColors.successSageSoft),
  crafts('Crafts & Art', Icons.palette_rounded, AppColors.accentTerracotta, AppColors.accentTerracottaSoft),
  cooking('Cooking', Icons.restaurant_rounded, AppColors.warningAmber, AppColors.warningAmberSoft),
  youth('Youth & Kids', Icons.auto_awesome_rounded, Color(0xFF1D7A8A), Color(0xFFE3F2F5)),
  finance('Money Basics', Icons.account_balance_wallet_rounded, Color(0xFF1A6B52), Color(0xFFE4F2EC));

  const ClassCategory(this.label, this.icon, this.color, this.softColor);

  final String label;
  final IconData icon;
  final Color color;
  final Color softColor;

  static ClassCategory fromName(String? value) {
    return ClassCategory.values.firstWhere(
      (c) => c.name == value,
      orElse: () => ClassCategory.language,
    );
  }
}

class ClassTranslation {
  const ClassTranslation({
    required this.title,
    required this.subtitle,
    required this.description,
  });

  final String title;
  final String subtitle;
  final String description;

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        'description': description,
      };

  factory ClassTranslation.fromJson(Map<String, dynamic> json) {
    return ClassTranslation(
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }
}

class CommunityClass {
  const CommunityClass({
    required this.id,
    required this.category,
    required this.neighbourhood,
    required this.instructor,
    required this.instructorRole,
    required this.isVerifiedHost,
    required this.scheduleDay,
    required this.scheduleTime,
    required this.duration,
    required this.venue,
    required this.capacity,
    required this.enrolledCount,
    required this.feeLabel,
    required this.teachingLanguages,
    required this.level,
    required this.accessibilityTags,
    required this.whatToBring,
    required this.translations,
    this.isUserHosted = false,
  });

  final String id;
  final ClassCategory category;
  final String neighbourhood;
  final String instructor;
  final String instructorRole;
  final bool isVerifiedHost;
  final String scheduleDay;
  final String scheduleTime;
  final String duration;
  final String venue;
  final int capacity;
  final int enrolledCount;
  final String feeLabel;
  final List<AppLanguage> teachingLanguages;
  final String level;
  final List<String> accessibilityTags;
  final List<String> whatToBring;
  final Map<AppLanguage, ClassTranslation> translations;
  final bool isUserHosted;

  int get seatsRemaining => (capacity - enrolledCount).clamp(0, capacity);
  bool get isFull => seatsRemaining <= 0;
  double get fillRatio => capacity == 0 ? 0 : (enrolledCount / capacity).clamp(0, 1);

  ClassTranslation translationFor(AppLanguage lang) {
    return translations[lang] ?? translations[AppLanguage.en]!;
  }

  CommunityClass copyWith({int? enrolledCount}) {
    return CommunityClass(
      id: id,
      category: category,
      neighbourhood: neighbourhood,
      instructor: instructor,
      instructorRole: instructorRole,
      isVerifiedHost: isVerifiedHost,
      scheduleDay: scheduleDay,
      scheduleTime: scheduleTime,
      duration: duration,
      venue: venue,
      capacity: capacity,
      enrolledCount: enrolledCount ?? this.enrolledCount,
      feeLabel: feeLabel,
      teachingLanguages: teachingLanguages,
      level: level,
      accessibilityTags: accessibilityTags,
      whatToBring: whatToBring,
      translations: translations,
      isUserHosted: isUserHosted,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category.name,
        'neighbourhood': neighbourhood,
        'instructor': instructor,
        'instructorRole': instructorRole,
        'isVerifiedHost': isVerifiedHost,
        'scheduleDay': scheduleDay,
        'scheduleTime': scheduleTime,
        'duration': duration,
        'venue': venue,
        'capacity': capacity,
        'enrolledCount': enrolledCount,
        'feeLabel': feeLabel,
        'teachingLanguages': teachingLanguages.map((l) => l.code).toList(),
        'level': level,
        'accessibilityTags': accessibilityTags,
        'whatToBring': whatToBring,
        'translations': translations.map((k, v) => MapEntry(k.code, v.toJson())),
        'isUserHosted': isUserHosted,
      };

  factory CommunityClass.fromJson(Map<String, dynamic> json) {
    final rawTranslations =
        (json['translations'] as Map<String, dynamic>?) ?? {};
    final parsed = <AppLanguage, ClassTranslation>{};
    rawTranslations.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        parsed[AppLanguage.fromCode(key)] = ClassTranslation.fromJson(value);
      }
    });

    final rawLangs = (json['teachingLanguages'] as List<dynamic>?) ?? ['en'];
    return CommunityClass(
      id: json['id'] as String,
      category: ClassCategory.fromName(json['category'] as String?),
      neighbourhood: json['neighbourhood'] as String? ?? 'Green Park',
      instructor: json['instructor'] as String? ?? 'Neighbour Volunteer',
      instructorRole: json['instructorRole'] as String? ?? 'Community Host',
      isVerifiedHost: json['isVerifiedHost'] as bool? ?? false,
      scheduleDay: json['scheduleDay'] as String? ?? 'Saturday',
      scheduleTime: json['scheduleTime'] as String? ?? '10:00 AM',
      duration: json['duration'] as String? ?? '90 min',
      venue: json['venue'] as String? ?? 'Community Hall',
      capacity: json['capacity'] as int? ?? 20,
      enrolledCount: json['enrolledCount'] as int? ?? 0,
      feeLabel: json['feeLabel'] as String? ?? 'Free',
      teachingLanguages:
          rawLangs.map((code) => AppLanguage.fromCode(code as String?)).toList(),
      level: json['level'] as String? ?? 'All Levels',
      accessibilityTags: ((json['accessibilityTags'] as List<dynamic>?) ?? [])
          .map((e) => e.toString())
          .toList(),
      whatToBring: ((json['whatToBring'] as List<dynamic>?) ?? [])
          .map((e) => e.toString())
          .toList(),
      translations: parsed,
      isUserHosted: json['isUserHosted'] as bool? ?? false,
    );
  }
}

enum RegistrationStatus {
  confirmed('Confirmed'),
  waitlisted('Waitlisted');

  const RegistrationStatus(this.label);
  final String label;

  static RegistrationStatus fromName(String? value) {
    return RegistrationStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => RegistrationStatus.confirmed,
    );
  }
}

class ClassRegistration {
  const ClassRegistration({
    required this.classId,
    required this.passCode,
    required this.attendeeName,
    required this.contactInfo,
    required this.seats,
    required this.supportLanguage,
    required this.status,
    required this.registeredAt,
    this.notes = '',
  });

  final String classId;
  final String passCode;
  final String attendeeName;
  final String contactInfo;
  final int seats;
  final AppLanguage supportLanguage;
  final RegistrationStatus status;
  final DateTime registeredAt;
  final String notes;

  Map<String, dynamic> toJson() => {
        'classId': classId,
        'passCode': passCode,
        'attendeeName': attendeeName,
        'contactInfo': contactInfo,
        'seats': seats,
        'supportLanguage': supportLanguage.code,
        'status': status.name,
        'registeredAt': registeredAt.toIso8601String(),
        'notes': notes,
      };

  factory ClassRegistration.fromJson(Map<String, dynamic> json) {
    return ClassRegistration(
      classId: json['classId'] as String,
      passCode: json['passCode'] as String? ?? 'NL-2026-0000',
      attendeeName: json['attendeeName'] as String? ?? 'Resident',
      contactInfo: json['contactInfo'] as String? ?? '',
      seats: json['seats'] as int? ?? 1,
      supportLanguage: AppLanguage.fromCode(json['supportLanguage'] as String?),
      status: RegistrationStatus.fromName(json['status'] as String?),
      registeredAt: DateTime.tryParse(json['registeredAt'] as String? ?? '') ??
          DateTime.now(),
      notes: json['notes'] as String? ?? '',
    );
  }
}
