import 'package:material_ui/material_ui.dart';
import 'app_language.dart';
import '../services/translator_service.dart';
import '../theme/app_theme.dart';

enum NoticeAttachmentType {
  text('Text', Icons.article_outlined, AppColors.royalBlue, AppColors.skyBlueSoft),
  image('Image', Icons.image_outlined, AppColors.leafGreen, AppColors.mintSoft),
  pdf('PDF', Icons.picture_as_pdf_outlined, AppColors.urgentCrimson, AppColors.urgentCrimsonSoft);

  const NoticeAttachmentType(this.label, this.icon, this.color, this.softColor);

  final String label;
  final IconData icon;
  final Color color;
  final Color softColor;

  static NoticeAttachmentType fromName(String? value) {
    return NoticeAttachmentType.values.firstWhere(
      (t) => t.name == value,
      orElse: () => NoticeAttachmentType.text,
    );
  }
}

/// Metadata attached to a community notice uploaded as text, image, or PDF.
class NoticeAttachment {
  const NoticeAttachment({
    required this.type,
    required this.fileName,
    this.filePath,
    this.sizeLabel = '',
    this.pageCount,
    this.previewCaption = '',
  });

  final NoticeAttachmentType type;
  final String fileName;
  final String? filePath;
  final String sizeLabel;
  final int? pageCount;
  final String previewCaption;

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'fileName': fileName,
        'filePath': filePath,
        'sizeLabel': sizeLabel,
        'pageCount': pageCount,
        'previewCaption': previewCaption,
      };

  factory NoticeAttachment.fromJson(Map<String, dynamic> json) {
    return NoticeAttachment(
      type: NoticeAttachmentType.fromName(json['type'] as String?),
      fileName: json['fileName'] as String? ?? 'notice.txt',
      filePath: json['filePath'] as String?,
      sizeLabel: json['sizeLabel'] as String? ?? '',
      pageCount: json['pageCount'] as int?,
      previewCaption: json['previewCaption'] as String? ?? '',
    );
  }
}

enum NoticeCategory {
  education(
    'Education',
    'Education',
    Icons.school_rounded,
    AppColors.royalBlue,
    AppColors.skyBlueSoft,
  ),
  health(
    'Health',
    'Health',
    Icons.medical_services_rounded,
    AppColors.leafGreen,
    AppColors.mintSoft,
  ),
  employment(
    'Employment',
    'Employment',
    Icons.work_rounded,
    Color(0xFF1D6A8A),
    Color(0xFFE3F1F6),
  ),
  events(
    'Events',
    'Events',
    Icons.celebration_rounded,
    AppColors.skyBlue,
    AppColors.skyBlueSoft,
  ),
  government(
    'Government Announcements',
    'Government',
    Icons.account_balance_rounded,
    AppColors.royalBlueDark,
    Color(0xFFE2ECF6),
  ),
  community(
    'Community Activities',
    'Community',
    Icons.groups_rounded,
    AppColors.leafGreenDark,
    Color(0xFFE1F2EA),
  );

  const NoticeCategory(
    this.label,
    this.shortLabel,
    this.icon,
    this.color,
    this.softColor,
  );

  final String label;
  final String shortLabel;
  final IconData icon;
  final Color color;
  final Color softColor;

  /// Backward-compatible lookup mapping legacy notice tags into the 6 core categories.
  static NoticeCategory fromName(String? value) {
    switch (value) {
      case 'education':
        return NoticeCategory.education;
      case 'health':
        return NoticeCategory.health;
      case 'employment':
        return NoticeCategory.employment;
      case 'events':
        return NoticeCategory.events;
      case 'government':
      case 'utilities':
      case 'transit':
      case 'waste':
        return NoticeCategory.government;
      case 'community':
      case 'safety':
        return NoticeCategory.community;
      default:
        return NoticeCategory.community;
    }
  }
}

enum NoticeUrgency {
  urgent('Urgent', AppColors.urgentCrimson, AppColors.urgentCrimsonSoft),
  important('Important', AppColors.warningAmber, AppColors.warningAmberSoft),
  info('Info', AppColors.infoSlate, AppColors.infoSlateSoft);

  const NoticeUrgency(this.label, this.color, this.softColor);

  final String label;
  final Color color;
  final Color softColor;

  static NoticeUrgency fromName(String? value) {
    return NoticeUrgency.values.firstWhere(
      (u) => u.name == value,
      orElse: () => NoticeUrgency.info,
    );
  }
}

class NoticeTranslation {
  const NoticeTranslation({
    required this.title,
    required this.summary,
    required this.body,
    required this.actionNeeded,
    this.isCommunityImproved = false,
    this.qualityLabel = 'Verified',
  });

  final String title;
  final String summary;
  final String body;
  final String actionNeeded;
  final bool isCommunityImproved;
  final String qualityLabel;

  NoticeTranslation copyWith({
    String? title,
    String? summary,
    String? body,
    String? actionNeeded,
    bool? isCommunityImproved,
    String? qualityLabel,
  }) {
    return NoticeTranslation(
      title: title ?? this.title,
      summary: summary ?? this.summary,
      body: body ?? this.body,
      actionNeeded: actionNeeded ?? this.actionNeeded,
      isCommunityImproved: isCommunityImproved ?? this.isCommunityImproved,
      qualityLabel: qualityLabel ?? this.qualityLabel,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'summary': summary,
        'body': body,
        'actionNeeded': actionNeeded,
        'isCommunityImproved': isCommunityImproved,
        'qualityLabel': qualityLabel,
      };

  factory NoticeTranslation.fromJson(Map<String, dynamic> json) {
    return NoticeTranslation(
      title: json['title'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      body: json['body'] as String? ?? '',
      actionNeeded: json['actionNeeded'] as String? ?? '',
      isCommunityImproved: json['isCommunityImproved'] as bool? ?? false,
      qualityLabel: json['qualityLabel'] as String? ?? 'Verified',
    );
  }
}

class CommunityNotice {
  const CommunityNotice({
    required this.id,
    required this.category,
    required this.urgency,
    required this.neighbourhood,
    required this.issuer,
    required this.isVerifiedIssuer,
    required this.postedAt,
    required this.originalLanguage,
    required this.effectiveDate,
    required this.timeWindow,
    required this.location,
    required this.contact,
    required this.translations,
    this.acknowledgedCount = 0,
    this.isPinned = false,
    this.isUserPosted = false,
    this.isAdminUpload = false,
    this.attachment,
  });

  final String id;
  final NoticeCategory category;
  final NoticeUrgency urgency;
  final String neighbourhood;
  final String issuer;
  final bool isVerifiedIssuer;
  final DateTime postedAt;
  final AppLanguage originalLanguage;
  final String effectiveDate;
  final String timeWindow;
  final String location;
  final String contact;
  final Map<AppLanguage, NoticeTranslation> translations;
  final int acknowledgedCount;
  final bool isPinned;
  final bool isUserPosted;
  final bool isAdminUpload;
  final NoticeAttachment? attachment;

  static const TranslatorService _translator = TranslatorService();

  NoticeTranslation translationFor(AppLanguage lang) {
    final direct = translations[lang];
    if (direct != null) return direct;

    final base = translations[originalLanguage] ?? translations[AppLanguage.en]!;
    final sourceLang = translations.containsKey(originalLanguage)
        ? originalLanguage
        : AppLanguage.en;
    if (lang == sourceLang) return base;

    final titleResult = _translator.translate(
      input: base.title,
      target: lang,
      explicitSource: sourceLang,
    );
    final bodyResult = _translator.translate(
      input: base.body,
      target: lang,
      explicitSource: sourceLang,
    );
    final actionResult = base.actionNeeded.trim().isEmpty
        ? null
        : _translator.translate(
            input: base.actionNeeded,
            target: lang,
            explicitSource: sourceLang,
          );

    return NoticeTranslation(
      title: titleResult.translatedText,
      summary: bodyResult.translatedText,
      body: bodyResult.translatedText,
      actionNeeded: actionResult?.translatedText ?? base.actionNeeded,
      qualityLabel: bodyResult.qualityLabel,
    );
  }

  bool hasVerifiedTranslation(AppLanguage lang) => translations.containsKey(lang);

  NoticeTranslation get originalTranslation =>
      translations[originalLanguage] ?? translations[AppLanguage.en]!;

  CommunityNotice copyWith({
    Map<AppLanguage, NoticeTranslation>? translations,
    int? acknowledgedCount,
    bool? isPinned,
    bool? isAdminUpload,
    NoticeAttachment? attachment,
  }) {
    return CommunityNotice(
      id: id,
      category: category,
      urgency: urgency,
      neighbourhood: neighbourhood,
      issuer: issuer,
      isVerifiedIssuer: isVerifiedIssuer,
      postedAt: postedAt,
      originalLanguage: originalLanguage,
      effectiveDate: effectiveDate,
      timeWindow: timeWindow,
      location: location,
      contact: contact,
      translations: translations ?? this.translations,
      acknowledgedCount: acknowledgedCount ?? this.acknowledgedCount,
      isPinned: isPinned ?? this.isPinned,
      isUserPosted: isUserPosted,
      isAdminUpload: isAdminUpload ?? this.isAdminUpload,
      attachment: attachment ?? this.attachment,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category.name,
        'urgency': urgency.name,
        'neighbourhood': neighbourhood,
        'issuer': issuer,
        'isVerifiedIssuer': isVerifiedIssuer,
        'postedAt': postedAt.toIso8601String(),
        'originalLanguage': originalLanguage.code,
        'effectiveDate': effectiveDate,
        'timeWindow': timeWindow,
        'location': location,
        'contact': contact,
        'translations': translations.map((k, v) => MapEntry(k.code, v.toJson())),
        'acknowledgedCount': acknowledgedCount,
        'isPinned': isPinned,
        'isUserPosted': isUserPosted,
        'isAdminUpload': isAdminUpload,
        if (attachment != null) 'attachment': attachment!.toJson(),
      };

  factory CommunityNotice.fromJson(Map<String, dynamic> json) {
    final rawTranslations =
        (json['translations'] as Map<String, dynamic>?) ?? {};
    final parsed = <AppLanguage, NoticeTranslation>{};
    rawTranslations.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        parsed[AppLanguage.fromCode(key)] = NoticeTranslation.fromJson(value);
      }
    });

    return CommunityNotice(
      id: json['id'] as String,
      category: NoticeCategory.fromName(json['category'] as String?),
      urgency: NoticeUrgency.fromName(json['urgency'] as String?),
      neighbourhood: json['neighbourhood'] as String? ?? 'Green Park',
      issuer: json['issuer'] as String? ?? 'Community Member',
      isVerifiedIssuer: json['isVerifiedIssuer'] as bool? ?? false,
      postedAt: DateTime.tryParse(json['postedAt'] as String? ?? '') ??
          DateTime.now(),
      originalLanguage:
          AppLanguage.fromCode(json['originalLanguage'] as String?),
      effectiveDate: json['effectiveDate'] as String? ?? 'Upcoming',
      timeWindow: json['timeWindow'] as String? ?? 'All Day',
      location: json['location'] as String? ?? 'Neighbourhood Hall',
      contact: json['contact'] as String? ?? 'Community Desk',
      translations: parsed,
      acknowledgedCount: json['acknowledgedCount'] as int? ?? 0,
      isPinned: json['isPinned'] as bool? ?? false,
      isUserPosted: json['isUserPosted'] as bool? ?? false,
      isAdminUpload: json['isAdminUpload'] as bool? ?? false,
      attachment: json['attachment'] is Map<String, dynamic>
          ? NoticeAttachment.fromJson(json['attachment'] as Map<String, dynamic>)
          : null,
    );
  }
}
