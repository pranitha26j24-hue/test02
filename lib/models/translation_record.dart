import 'app_language.dart';

class TranslationRecord {
  const TranslationRecord({
    required this.id,
    required this.sourceText,
    required this.translatedText,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.qualityLabel,
    required this.extractedFacts,
    required this.createdAt,
  });

  final String id;
  final String sourceText;
  final String translatedText;
  final AppLanguage sourceLanguage;
  final AppLanguage targetLanguage;
  final String qualityLabel;
  final List<String> extractedFacts;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sourceText': sourceText,
        'translatedText': translatedText,
        'sourceLanguage': sourceLanguage.code,
        'targetLanguage': targetLanguage.code,
        'qualityLabel': qualityLabel,
        'extractedFacts': extractedFacts,
        'createdAt': createdAt.toIso8601String(),
      };

  factory TranslationRecord.fromJson(Map<String, dynamic> json) {
    return TranslationRecord(
      id: json['id'] as String,
      sourceText: json['sourceText'] as String? ?? '',
      translatedText: json['translatedText'] as String? ?? '',
      sourceLanguage: AppLanguage.fromCode(json['sourceLanguage'] as String?),
      targetLanguage: AppLanguage.fromCode(json['targetLanguage'] as String?),
      qualityLabel: json['qualityLabel'] as String? ?? 'Offline Phrase Assist',
      extractedFacts: ((json['extractedFacts'] as List<dynamic>?) ?? [])
          .map((e) => e.toString())
          .toList(),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class PhraseItem {
  const PhraseItem({
    required this.category,
    required this.english,
    required this.translations,
  });

  final String category;
  final String english;
  final Map<AppLanguage, String> translations;

  String textFor(AppLanguage lang) => translations[lang] ?? english;
}

class SampleNoticePrompt {
  const SampleNoticePrompt({
    required this.label,
    required this.language,
    required this.text,
  });

  final String label;
  final AppLanguage language;
  final String text;
}
