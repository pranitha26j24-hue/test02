import '../models/app_language.dart';

class TranslationResult {
  const TranslationResult({
    required this.detectedSource,
    required this.targetLanguage,
    required this.translatedText,
    required this.qualityLabel,
    required this.extractedFacts,
    required this.confidence,
  });

  final AppLanguage detectedSource;
  final AppLanguage targetLanguage;
  final String translatedText;
  final String qualityLabel;
  final List<String> extractedFacts;
  final double confidence;
}

/// Offline-first community notice translator supporting 12 languages:
/// English, Tamil, Hindi, Malayalam, Telugu, Kannada, Bengali, Marathi,
/// Spanish, French, Chinese, and Arabic (RTL).
class TranslatorService {
  const TranslatorService();

  /// Detects language using Unicode script ranges and common civic keywords.
  AppLanguage detectLanguage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return AppLanguage.en;

    for (final rune in trimmed.runes) {
      if (rune >= 0x0B80 && rune <= 0x0BFF) return AppLanguage.ta; // Tamil
      if (rune >= 0x0D00 && rune <= 0x0D7F) return AppLanguage.ml; // Malayalam
      if (rune >= 0x0C00 && rune <= 0x0C7F) return AppLanguage.te; // Telugu
      if (rune >= 0x0C80 && rune <= 0x0CFF) return AppLanguage.kn; // Kannada
      if (rune >= 0x0980 && rune <= 0x09FF) return AppLanguage.bn; // Bengali
      if (rune >= 0x0600 && rune <= 0x06FF) return AppLanguage.ar; // Arabic
      if (rune >= 0x4E00 && rune <= 0x9FFF) return AppLanguage.zh; // Chinese
      if (rune >= 0x0900 && rune <= 0x097F) {
        // Distinguish Marathi vs Hindi inside Devanagari via common civic words.
        final mrHits = _countHits(trimmed, const [
          'आहे',
          'नाही',
          'कृपया',
          'पाणी',
          'वीज',
          'सूचना',
          'उद्या',
          'नागरिकांसाठी',
          'सफाई',
          'मोफत',
        ]);
        final hiHits = _countHits(trimmed, const [
          'है',
          'नहीं',
          'कल',
          'की',
          'में',
          'से',
          'कक्षा',
          'निःशुल्क',
          'मुफ़्त',
        ]);
        if (mrHits >= 2 && mrHits > hiHits) return AppLanguage.mr;
        return AppLanguage.hi;
      }
    }

    final lower = trimmed.toLowerCase();
    final esHits = _countHits(lower, const [
      'aviso',
      'importante',
      'por favor',
      'agua',
      'mañana',
      'limpieza',
      'calles',
      'jueves',
      'gratis',
      'comunidad',
      'clase',
      'vehículo',
      'gracias',
    ]);
    final frHits = _countHits(lower, const [
      'avis',
      'veuillez',
      'demain',
      'eau',
      'quartier',
      'gratuit',
      'cours',
      'merci',
      'salle',
      'bonjour',
      'coupure',
      'réunion',
    ]);

    if (esHits >= 2 && esHits >= frHits) return AppLanguage.es;
    if (frHits >= 2) return AppLanguage.fr;
    return AppLanguage.en;
  }

  TranslationResult translate({
    required String input,
    required AppLanguage target,
    AppLanguage? explicitSource,
  }) {
    final text = input.trim();
    final source = explicitSource ?? detectLanguage(text);
    final facts = extractFacts(text);

    if (text.isEmpty) {
      return TranslationResult(
        detectedSource: source,
        targetLanguage: target,
        translatedText: '',
        qualityLabel: 'Ready',
        extractedFacts: const [],
        confidence: 0,
      );
    }

    if (source == target) {
      return TranslationResult(
        detectedSource: source,
        targetLanguage: target,
        translatedText: text,
        qualityLabel: 'Same Language',
        extractedFacts: facts,
        confidence: 1.0,
      );
    }

    // 1. Curated high-accuracy civic notice templates (now covering all 12 languages).
    final normalized = text.toLowerCase();
    for (final template in _templates) {
      if (template.matches(normalized)) {
        final translated = template.translations[target];
        if (translated != null) {
          return TranslationResult(
            detectedSource: source,
            targetLanguage: target,
            translatedText: translated,
            qualityLabel: 'Verified Community Match',
            extractedFacts: facts,
            confidence: 0.96,
          );
        }
      }
    }

    // 2. Fallback: phrase & civic glossary assist preserving dates, times, and contacts.
    final translated = _translateByGlossary(text, source, target, facts);
    return TranslationResult(
      detectedSource: source,
      targetLanguage: target,
      translatedText: translated,
      qualityLabel: 'Offline Phrase Assist',
      extractedFacts: facts,
      confidence: 0.78,
    );
  }

  /// Extracts practical key facts (priority, cost, times, dates, phone numbers).
  List<String> extractFacts(String text) {
    final facts = <String>[];
    final lower = text.toLowerCase();

    if (lower.contains('urgent') ||
        lower.contains('emergency') ||
        lower.contains('aviso importante') ||
        lower.contains('அவசர') ||
        lower.contains('അടിയന്തര') ||
        lower.contains('అత్యవసర') ||
        lower.contains('ತುರ್ತು') ||
        lower.contains('জরুরি') ||
        lower.contains('आपात') ||
        lower.contains('तात्काळ') ||
        lower.contains('عاجل') ||
        lower.contains('紧急')) {
      facts.add('Priority: Urgent alert');
    }

    if (lower.contains('free') ||
        lower.contains('gratis') ||
        lower.contains('gratuit') ||
        lower.contains('இலவச') ||
        lower.contains('സൗജന്യ') ||
        lower.contains('ఉచిత') ||
        lower.contains('ಉಚಿತ') ||
        lower.contains('বিনামূল্যে') ||
        lower.contains('मोफत') ||
        lower.contains('निःशुल्क') ||
        lower.contains('मुफ़्त') ||
        lower.contains('مجاني') ||
        lower.contains('免费')) {
      facts.add('Cost: Free for residents');
    }

    final timeRegex = RegExp(r'\b\d{1,2}:\d{2}\s?(?:AM|PM|am|pm)?\b');
    final times = timeRegex.allMatches(text).map((m) => m.group(0)!).toSet();
    if (times.isNotEmpty) {
      facts.add('Time: ${times.take(2).join(' – ')}');
    }

    final phoneRegex = RegExp(r'\b\d{3}[-.\s]\d{4}\b|\b\d{10}\b');
    final phone = phoneRegex.firstMatch(text);
    if (phone != null) {
      facts.add('Contact: ${phone.group(0)}');
    }

    final days = [
      'tomorrow',
      'today',
      'monday',
      'tuesday',
      'wednesday',
      'thursday',
      'friday',
      'saturday',
      'sunday',
      'mañana',
      'jueves',
      'நாளை',
      'നാളെ',
      'రేపు',
      'ರವಿವಾರ',
      'रविवार',
    ];
    for (final day in days) {
      if (lower.contains(day)) {
        facts.add('When: ${day[0].toUpperCase()}${day.substring(1)}');
        break;
      }
    }

    return facts.take(4).toList();
  }

  /// Generates multilingual fallback summaries when a resident posts a custom notice.
  Map<AppLanguage, String> generateQuickSummaryMap(
    String text,
    AppLanguage source,
  ) {
    final map = <AppLanguage, String>{source: text};
    for (final lang in AppLanguage.values) {
      if (lang == source) continue;
      map[lang] = translate(
        input: text,
        target: lang,
        explicitSource: source,
      ).translatedText;
    }
    return map;
  }

  String _translateByGlossary(
    String original,
    AppLanguage source,
    AppLanguage target,
    List<String> facts,
  ) {
    final lower = original.toLowerCase();
    final matchedPhrases = <String>[];

    for (final entry in _glossary) {
      final matchesAnySource = entry.triggers.any((t) => lower.contains(t));
      if (matchesAnySource) {
        final localized = entry.localized[target];
        if (localized != null && !matchedPhrases.contains(localized)) {
          matchedPhrases.add(localized);
        }
      }
    }

    final header = _assistHeaders[target] ?? 'Community notice summary';
    final keyLine = _keyDetailsLabel[target] ?? 'Key details';

    if (matchedPhrases.isEmpty) {
      final originalNote = _originalPrefix[target] ?? 'Original';
      return '$header:\n$originalNote (${source.nativeName}): "$original"';
    }

    final buffer = StringBuffer()
      ..writeln('$header:')
      ..writeln(matchedPhrases.join(' • '));

    if (facts.isNotEmpty) {
      buffer
        ..writeln()
        ..write('$keyLine: ${facts.join(' | ')}');
    }

    return buffer.toString().trim();
  }

  int _countHits(String input, List<String> tokens) {
    var count = 0;
    for (final t in tokens) {
      if (input.contains(t)) count++;
    }
    return count;
  }
}

class _NoticeTemplate {
  const _NoticeTemplate({required this.keywords, required this.translations});

  final List<String> keywords;
  final Map<AppLanguage, String> translations;

  bool matches(String lower) => keywords.every((k) => lower.contains(k));
}

const List<_NoticeTemplate> _templates = [
  _NoticeTemplate(
    keywords: ['water', 'interrupted', 'oakwood'],
    translations: {
      AppLanguage.ta:
          'அவசர அறிவிப்பு: குழாய் பராமரிப்பு பணிக்காக நாளை காலை 9:00 மணி முதல் மாலை 4:00 மணி வரை ஓக்வுட் ஈஸ்ட் பகுதியில் குடிநீர் விநியோகம் நிறுத்தப்படும். போதுமான தண்ணீரை சேமிக்கவும். உதவி எண்: 555-0148.',
      AppLanguage.hi:
          'आवश्यक सूचना: पाइपलाइन मरम्मत के लिए कल सुबह 9:00 बजे से शाम 4:00 बजे तक ओकवुड ईस्ट में पेयजल आपूर्ति बाधित रहेगी। कृपया पर्याप्त पानी जमा रखें। हेल्पलाइन: 555-0148।',
      AppLanguage.ml:
          'അടിയന്തര അറിയിപ്പ്: പൈപ്പ്ലൈൻ അറ്റകുറ്റപ്പണികൾക്കായി നാളെ രാവിലെ 9:00 മുതൽ വൈകിട്ട് 4:00 വരെ ഓക്ക്‌വുഡ് ഈസ്റ്റിൽ കുടിവെള്ള വിതരണം തടസ്സപ്പെടും. ആവശ്യത്തിന് വെള്ളം കരുതുക. ഹെൽപ്‌ലൈൻ: 555-0148.',
      AppLanguage.te:
          'అత్యవసర ప్రకటన: పైప్‌లైన్ మరమ్మతుల కారణంగా రేపు ఉదయం 9:00 నుండి సాయంత్రం 4:00 వరకు ఓక్‌వుడ్ ఈస్ట్‌లో త్రాగునీటి సరఫరా నిలిపివేయబడుతుంది. దయచేసి సరిపడా నీరు నిల్వ ఉంచుకోండి. హెల్ప్‌లైన్: 555-0148.',
      AppLanguage.kn:
          'ತುರ್ತು ಸೂಚನೆ: ಪೈಪ್‌ಲೈನ್ ದುರಸ್ತಿ ಕಾರ್ಯದ ಕಾರಣ ನಾಳೆ ಬೆಳಿಗ್ಗೆ 9:00 ರಿಂದ ಸಂಜೆ 4:00 ರವರೆಗೆ ಓಕ್‌ವುಡ್ ಈಸ್ಟ್‌ನಲ್ಲಿ ಕುಡಿಯುವ ನೀರು ಪೂರೈಕೆ ಸ್ಥಗಿತಗೊಳ್ಳಲಿದೆ. ಸಾಕಷ್ಟು ನೀರು ಸಂಗ್ರಹಿಸಿ. ಸಹಾಯವಾಣಿ: 555-0148.',
      AppLanguage.bn:
          'জরুরি বিজ্ঞপ্তি: পাইপলাইন মেরামতের জন্য আগামীকাল সকাল ৯:০০ থেকে বিকাল ৪:০০ পর্যন্ত ওকউড ইস্টে পানীয় জল সরবরাহ বন্ধ থাকবে। অনুগ্রহ করে পর্যাপ্ত জল মজুত রাখুন। হেল্পলাইন: 555-0148।',
      AppLanguage.mr:
          'तात्काळ सूचना: पाइपलाइन दुरुस्तीच्या कामामुळे उद्या सकाळी ९:०० ते दुपारी ४:०० या वेळेत ओकवूड ईस्ट येथे पाणीपुरवठा बंद राहील. कृपया पुरेसे पाणी साठवून ठेवा. हेल्पलाइन: 555-0148.',
      AppLanguage.es:
          'Aviso urgente: El suministro de agua potable se interrumpirá mañana de 9:00 AM a 4:00 PM en Oakwood East por mantenimiento de tuberías. Almacene suficiente agua. Línea de ayuda: 555-0148.',
      AppLanguage.fr:
          'Avis urgent : L’alimentation en eau potable sera interrompue demain de 9h00 à 16h00 à Oakwood East pour maintenance. Veuillez stocker suffisamment d’eau. Assistance : 555-0148.',
      AppLanguage.zh:
          '紧急通知：因管道维修，Oakwood East 明天上午 9:00 至下午 4:00 将暂停供水。请提前储备足够的饮用水。求助热线：555-0148。',
      AppLanguage.ar:
          'إشعار عاجل: سينقطع إمداد مياه الشرب غدًا من الساعة 9:00 صباحًا حتى 4:00 مساءً في أوكوود إيست لأعمال صيانة الأنابيب. يرجى تخزين كمية كافية من الماء. هاتف المساعدة: 555-0148.',
    },
  ),
  _NoticeTemplate(
    keywords: ['vaccination', 'blood pressure', 'green park'],
    translations: {
      AppLanguage.ta:
          'சனிக்கிழமை காலை 8:30 மணி முதல் மதியம் 1:00 மணி வரை கிரீன் பார்க் சமூக கூடத்தில் இலவச தடுப்பூசி மற்றும் இரத்த அழுத்த பரிசோதனை முகாம். புகைப்பட அடையாள அட்டை கொண்டு வரவும்.',
      AppLanguage.hi:
          'शनिवार सुबह 8:30 बजे से दोपहर 1:00 बजे तक ग्रीन पार्क सामुदायिक भवन में निःशुल्क टीकाकरण और रक्तचाप जाँच शिविर। कृपया फोटो पहचान पत्र साथ लाएँ।',
      AppLanguage.ml:
          'ശനിയാഴ്ച രാവിലെ 8:30 മുതൽ ഉച്ചയ്ക്ക് 1:00 വരെ ഗ്രീൻ പാർക്ക് കമ്മ്യൂണിറ്റി ഹാളിൽ സൗജന്യ വാക്സിനേഷൻ, രക്തസമ്മർദ്ദ പരിശോധനാ ക്യാമ്പ്. ഫോട്ടോ പതിച്ച തിരിച്ചറിയൽ കാർഡ് കൊണ്ടുവരിക.',
      AppLanguage.te:
          'శనివారం ఉదయం 8:30 నుండి మధ్యాహ్నం 1:00 వరకు గ్రీన్ పార్క్ కమ్యూనిటీ హాల్‌లో ఉచిత టీకా మరియు రక్తపోటు పరీక్షా శిబిరం. ఫోటో గుర్తింపు కార్డు తీసుకురండి.',
      AppLanguage.kn:
          'ಶನಿವಾರ ಬೆಳಿಗ್ಗೆ 8:30 ರಿಂದ ಮಧ್ಯಾಹ್ನ 1:00 ರವರೆಗೆ ಗ್ರೀನ್ ಪಾರ್ಕ್ ಸಮುದಾಯ ಭವನದಲ್ಲಿ ಉಚಿತ ಲಸಿಕೆ ಮತ್ತು ರಕ್ತದೊತ್ತಡ ತಪಾಸಣಾ ಶಿಬಿರ. ಫೋಟೋ ಗುರುತಿನ ಚೀಟಿ ತನ್ನಿ.',
      AppLanguage.bn:
          'শনিবার সকাল ৮:৩০ থেকে দুপুর ১:০০ পর্যন্ত গ্রিন পার্ক কমিউনিটি হলে বিনামূল্যে টিকাকরণ ও রক্তচাপ পরীক্ষা শিবির। ছবিসহ পরিচয়পত্র সাথে আনুন।',
      AppLanguage.mr:
          'शनिवारी सकाळी ८:३० ते दुपारी १:०० या वेळेत ग्रीन पार्क कम्युनिटी हॉलमध्ये मोफत लसीकरण आणि रक्तदाब तपासणी शिबिर. कृपया फोटो ओळखपत्र सोबत आणा.',
      AppLanguage.es:
          'Jornada gratuita de vacunación y control de presión arterial el sábado de 8:30 AM a 1:00 PM en el Centro Comunitario Green Park. Lleve una identificación con foto.',
      AppLanguage.fr:
          'Campagne gratuite de vaccination et de contrôle de la tension samedi de 8h30 à 13h00 à la salle communautaire de Green Park. Apportez une pièce d’identité avec photo.',
      AppLanguage.zh:
          '本周六上午 8:30 至下午 1:00 在绿园社区活动中心举办免费疫苗接种与血压检测活动，请携带带照片的身份证件。',
      AppLanguage.ar:
          'حملة مجانية للتطعيم وفحص ضغط الدم يوم السبت من 8:30 صباحًا حتى 1:00 ظهرًا في قاعة مجتمع غرين بارك. يرجى إحضار بطاقة هوية بصورة.',
    },
  ),
  _NoticeTemplate(
    keywords: ['limpieza de calles', 'market square', 'jueves'],
    translations: {
      AppLanguage.en:
          'Important Notice: Street cleaning in Market Square will take place on Thursday from 7:00 AM to 11:00 AM. Please move your vehicle before 7:00 AM.',
      AppLanguage.ta:
          'முக்கிய அறிவிப்பு: மார்க்கெட் சதுக்கத்தில் வியாழக்கிழமை காலை 7:00 முதல் 11:00 வரை தெரு சுத்தம் செய்யும் பணி நடைபெறும். காலை 7:00 மணிக்குள் வாகனத்தை நகர்த்தவும்.',
      AppLanguage.hi:
          'महत्वपूर्ण सूचना: मार्केट स्क्वायर में गुरुवार सुबह 7:00 से 11:00 बजे तक सड़क सफाई होगी। कृपया सुबह 7:00 बजे से पहले अपना वाहन हटा दें।',
      AppLanguage.ml:
          'പ്രധാന അറിയിപ്പ്: മാർക്കറ്റ് സ്ക്വയറിൽ വ്യാഴാഴ്ച രാവിലെ 7:00 മുതൽ 11:00 വരെ റോഡ് ശുചീകരണം നടക്കും. ദയവായി വാഹനങ്ങൾ രാവിലെ 7:00-ന് മുമ്പ് മാറ്റുക.',
      AppLanguage.te:
          'ముఖ్య ప్రకటన: మార్కెట్ స్క్వేర్‌లో గురువారం ఉదయం 7:00 నుండి 11:00 వరకు వీధి శుభ్రత కార్యక్రమం జరుగుతుంది. దయచేసి ఉదయం 7:00 లోపు మీ వాహనాన్ని తరలించండి.',
      AppLanguage.kn:
          'ಪ್ರಮುಖ ಸೂಚನೆ: ಮಾರ್ಕೆಟ್ ಸ್ಕ್ವೇರ್‌ನಲ್ಲಿ ಗುರುವಾರ ಬೆಳಿಗ್ಗೆ 7:00 ರಿಂದ 11:00 ರವರೆಗೆ ರಸ್ತೆ ಸ್ವಚ್ಛತೆ ನಡೆಯಲಿದೆ. ದಯವಿಟ್ಟು ಬೆಳಿಗ್ಗೆ 7:00 ರ ಮೊದಲು ವಾಹನವನ್ನು ಸ್ಥಳಾಂತರಿಸಿ.',
      AppLanguage.bn:
          'গুরুত্বপূর্ণ বিজ্ঞপ্তি: মার্কেট স্কয়ারে বৃহস্পতিবার সকাল ৭:০০ থেকে ১১:০০ পর্যন্ত রাস্তা পরিষ্কার করা হবে। সকাল ৭:০০ টার আগে আপনার গাড়ি সরিয়ে নিন।',
      AppLanguage.mr:
          'महत्त्वाची सूचना: मार्केट स्क्वेअरमध्ये गुरुवारी सकाळी ७:०० ते ११:०० या वेळेत रस्ता स्वच्छता केली जाईल. कृपया सकाळी ७:०० पूर्वी आपले वाहन हलवा.',
      AppLanguage.fr:
          'Avis important : Le nettoyage des rues à Market Square aura lieu jeudi de 7h00 à 11h00. Veuillez déplacer votre véhicule avant 7h00.',
      AppLanguage.zh:
          '重要通知：市场广场将于周四上午 7:00 至 11:00 进行街道清洁，请在上午 7:00 前移走车辆。',
      AppLanguage.ar:
          'إشعار مهم: ستُجرى أعمال تنظيف الشوارع في ساحة السوق يوم الخميس من 7:00 صباحًا حتى 11:00 صباحًا. يرجى نقل مركبتك قبل الساعة 7:00.',
    },
  ),
  _NoticeTemplate(
    keywords: ['அவசர அறிவிப்பு', 'மின்சாரம்'],
    translations: {
      AppLanguage.en:
          'Urgent Notice: Power supply will be interrupted tomorrow from 10:00 AM to 2:00 PM for electrical maintenance work.',
      AppLanguage.hi:
          'आवश्यक सूचना: बिजली रखरखाव कार्य के लिए कल सुबह 10:00 बजे से दोपहर 2:00 बजे तक बिजली आपूर्ति बंद रहेगी।',
      AppLanguage.ml:
          'അടിയന്തര അറിയിപ്പ്: വൈദ്യുതി അറ്റകുറ്റപ്പണികൾക്കായി നാളെ രാവിലെ 10:00 മുതൽ ഉച്ചയ്ക്ക് 2:00 വരെ വൈദ്യുതി തടസ്സപ്പെടും.',
      AppLanguage.te:
          'అత్యవసర ప్రకటన: విద్యుత్ మరమ్మతుల కారణంగా రేపు ఉదయం 10:00 నుండి మధ్యాహ్నం 2:00 వరకు విద్యుత్ సరఫరా నిలిపివేయబడుతుంది.',
      AppLanguage.kn:
          'ತುರ್ತು ಸೂಚನೆ: ವಿದ್ಯುತ್ ನಿರ್ವಹಣೆ ಕಾರ್ಯಕ್ಕಾಗಿ ನಾಳೆ ಬೆಳಿಗ್ಗೆ 10:00 ರಿಂದ ಮಧ್ಯಾಹ್ನ 2:00 ರವರೆಗೆ ವಿದ್ಯುತ್ ಪೂರೈಕೆ ಸ್ಥಗಿತಗೊಳ್ಳಲಿದೆ.',
      AppLanguage.bn:
          'জরুরি বিজ্ঞপ্তি: বৈদ্যুতিক রক্ষণাবেক্ষণ কাজের জন্য আগামীকাল সকাল ১০:০০ থেকে দুপুর ২:০০ পর্যন্ত বিদ্যুৎ সরবরাহ বন্ধ থাকবে।',
      AppLanguage.mr:
          'तात्काळ सूचना: वीज देखभालीच्या कामासाठी उद्या सकाळी १०:०० ते दुपारी २:०० या वेळेत वीजपुरवठा बंद राहील.',
      AppLanguage.es:
          'Aviso urgente: Se suspenderá el suministro eléctrico mañana de 10:00 AM a 2:00 PM por trabajos de mantenimiento.',
      AppLanguage.fr:
          'Avis urgent : L’alimentation électrique sera coupée demain de 10h00 à 14h00 pour maintenance.',
      AppLanguage.zh: '紧急通知：因电力维护，明天上午 10:00 至下午 2:00 将暂停供电。',
      AppLanguage.ar:
          'إشعار عاجل: سينقطع التيار الكهربائي غدًا من الساعة 10:00 صباحًا حتى 2:00 ظهرًا لأعمال الصيانة.',
    },
  ),
  _NoticeTemplate(
    keywords: ['योग कक्षा', 'रिवरबेंड'],
    translations: {
      AppLanguage.en:
          'Free community yoga class every Sunday at 7:00 AM in Riverbend Park. Please bring your own mat and a water bottle.',
      AppLanguage.ta:
          'ஒவ்வொரு ஞாயிற்றுக்கிழமையும் காலை 7:00 மணிக்கு ரிவர்பெண்ட் பூங்காவில் இலவச சமூக யோகா வகுப்பு. உங்கள் பாயும் தண்ணீர் பாட்டிலும் கொண்டு வரவும்.',
      AppLanguage.ml:
          'എല്ലാ ഞായറാഴ്ചയും രാവിലെ 7:00-ന് റിവർബെൻഡ് പാർക്കിൽ സൗജന്യ കമ്മ്യൂണിറ്റി യോഗ ക്ലാസ്. നിങ്ങളുടെ പായയും കുടിവെള്ളവും കൊണ്ടുവരിക.',
      AppLanguage.te:
          'ప్రతి ఆదివారం ఉదయం 7:00 గంటలకు రివర్‌బెండ్ పార్క్‌లో ఉచిత కమ్యూనిటీ యోగా తరగతి. దయచేసి మీ చాప మరియు నీటి సీసా తీసుకురండి.',
      AppLanguage.kn:
          'ಪ್ರತಿ ಭಾನುವಾರ ಬೆಳಿಗ್ಗೆ 7:00 ಗಂಟೆಗೆ ರಿವರ್‌ಬೆಂಡ್ ಪಾರ್ಕ್‌ನಲ್ಲಿ ಉಚಿತ ಸಮುದಾಯ ಯೋಗ ತರಗತಿ. ದಯವಿಟ್ಟು ನಿಮ್ಮ ಚಾಪೆ ಮತ್ತು ನೀರಿನ ಬಾಟಲಿ ತನ್ನಿ.',
      AppLanguage.bn:
          'প্রতি রবিবার সকাল ৭:০০ টায় রিভারবেন্ড পার্কে বিনামূল্যে কমিউনিটি যোগ ক্লাস। আপনার নিজের মাদুর ও জলের বোতল আনুন।',
      AppLanguage.mr:
          'दर रविवारी सकाळी ७:०० वाजता रिव्हरबेंड पार्कमध्ये मोफत सामुदायिक योग वर्ग. कृपया तुमची चटई आणि पाण्याची बाटली सोबत आणा.',
      AppLanguage.es:
          'Clase gratuita de yoga comunitario todos los domingos a las 7:00 AM en Riverbend Park. Por favor traiga su tapete y botella de agua.',
      AppLanguage.fr:
          'Cours de yoga communautaire gratuit chaque dimanche à 7h00 au parc Riverbend. Apportez votre tapis et une bouteille d’eau.',
      AppLanguage.zh: '每周日上午 7:00 在河湾公园举办免费社区瑜伽课，请自备瑜伽垫和水瓶。',
      AppLanguage.ar:
          'حصة يوغا مجتمعية مجانية كل يوم أحد الساعة 7:00 صباحًا في حديقة ريفربند. يرجى إحضار السجادة وزجاجة الماء.',
    },
  ),
];

class _GlossaryEntry {
  const _GlossaryEntry({required this.triggers, required this.localized});

  final List<String> triggers;
  final Map<AppLanguage, String> localized;
}

const List<_GlossaryEntry> _glossary = [
  _GlossaryEntry(
    triggers: ['urgent', 'emergency', 'aviso urgente', 'அவசர', 'അടിയന്തര', 'అత్యవసర', 'ತುರ್ತು', 'জরুরি', 'तात्काळ', 'आवश्यक', 'عاجل'],
    localized: {
      AppLanguage.en: 'Urgent notice',
      AppLanguage.ta: 'அவசர அறிவிப்பு',
      AppLanguage.hi: 'आवश्यक सूचना',
      AppLanguage.ml: 'അടിയന്തര അറിയിപ്പ്',
      AppLanguage.te: 'అత్యవసర ప్రకటన',
      AppLanguage.kn: 'ತುರ್ತು ಸೂಚನೆ',
      AppLanguage.bn: 'জরুরি বিজ্ঞপ্তি',
      AppLanguage.mr: 'तात्काळ सूचना',
      AppLanguage.es: 'Aviso urgente',
      AppLanguage.fr: 'Avis urgent',
      AppLanguage.zh: '紧急通知',
      AppLanguage.ar: 'إشعار عاجل',
    },
  ),
  _GlossaryEntry(
    triggers: ['water', 'agua', 'eau', 'தண்ணீர்', 'குடிநீர்', 'വെള്ളം', 'నీరు', 'ನೀರು', 'জল', 'पाणी', 'पानी', 'مياه'],
    localized: {
      AppLanguage.en: 'Water supply update',
      AppLanguage.ta: 'குடிநீர் விநியோக தகவல்',
      AppLanguage.hi: 'पानी की आपूर्ति सूचना',
      AppLanguage.ml: 'കുടിവെള്ള വിതരണ വിവരം',
      AppLanguage.te: 'నీటి సరఫరా సమాచారం',
      AppLanguage.kn: 'ನೀರು ಪೂರೈಕೆ ಮಾಹಿತಿ',
      AppLanguage.bn: 'জল সরবরাহ তথ্য',
      AppLanguage.mr: 'पाणीपुरवठा माहिती',
      AppLanguage.es: 'Aviso de suministro de agua',
      AppLanguage.fr: 'Information sur l’eau',
      AppLanguage.zh: '供水信息更新',
      AppLanguage.ar: 'تحديث إمدادات المياه',
    },
  ),
  _GlossaryEntry(
    triggers: ['power', 'electricity', 'electric', 'மின்சாரம்', 'വൈദ്യുതി', 'విద్యుత్', 'ವಿದ್ಯುತ್', 'বিদ্যুৎ', 'वीज', 'बिजली', 'كهرباء'],
    localized: {
      AppLanguage.en: 'Power maintenance',
      AppLanguage.ta: 'மின் பராமரிப்பு',
      AppLanguage.hi: 'बिजली रखरखाव',
      AppLanguage.ml: 'വൈദ്യുതി അറ്റകുറ്റപ്പണി',
      AppLanguage.te: 'విద్యుత్ నిర్వహణ',
      AppLanguage.kn: 'ವಿದ್ಯುತ್ ನಿರ್ವಹಣೆ',
      AppLanguage.bn: 'বিদ্যুৎ রক্ষণাবেক্ষণ',
      AppLanguage.mr: 'वीज देखभाल',
      AppLanguage.es: 'Mantenimiento eléctrico',
      AppLanguage.fr: 'Maintenance électrique',
      AppLanguage.zh: '电力维护',
      AppLanguage.ar: 'صيانة الكهرباء',
    },
  ),
  _GlossaryEntry(
    triggers: ['free', 'gratis', 'gratuit', 'இலவச', 'സൗജന്യ', 'ఉచిత', 'ಉಚಿತ', 'বিনামূল্যে', 'मोफत', 'निःशुल्क', 'मुफ़्त', 'مجاني'],
    localized: {
      AppLanguage.en: 'Free entry',
      AppLanguage.ta: 'இலவச அனுமதி',
      AppLanguage.hi: 'निःशुल्क प्रवेश',
      AppLanguage.ml: 'സൗജന്യ പ്രവേശനം',
      AppLanguage.te: 'ఉచిత ప్రవేశం',
      AppLanguage.kn: 'ಉಚಿತ ಪ್ರವೇಶ',
      AppLanguage.bn: 'বিনামূল্যে প্রবেশ',
      AppLanguage.mr: 'मोफत प्रवेश',
      AppLanguage.es: 'Entrada gratuita',
      AppLanguage.fr: 'Entrée gratuite',
      AppLanguage.zh: '免费参与',
      AppLanguage.ar: 'الدخول مجاني',
    },
  ),
  _GlossaryEntry(
    triggers: ['class', 'workshop', 'clase', 'cours', 'வகுப்பு', 'ക്ലാസ്', 'తరగతి', 'ತರಗತಿ', 'ক্লাস', 'वर्ग', 'कक्षा', 'دورة'],
    localized: {
      AppLanguage.en: 'Neighbourhood class / workshop',
      AppLanguage.ta: 'பகுதி வகுப்பு / பட்டறை',
      AppLanguage.hi: 'मोहल्ला कक्षा / कार्यशाला',
      AppLanguage.ml: 'പ്രദേശിക ക്ലാസ് / വർക്ക്‌ഷോപ്പ്',
      AppLanguage.te: 'ప్రాంతీయ తరగతి / వర్క్‌షాప్',
      AppLanguage.kn: 'ಸ್ಥಳೀಯ ತರಗತಿ / ಕಾರ್ಯಾಗಾರ',
      AppLanguage.bn: 'এলাকার ক্লাস / কর্মশালা',
      AppLanguage.mr: 'परिसर वर्ग / कार्यशाळा',
      AppLanguage.es: 'Clase o taller del vecindario',
      AppLanguage.fr: 'Cours ou atelier de quartier',
      AppLanguage.zh: '社区课程/工坊',
      AppLanguage.ar: 'دورة أو ورشة في الحي',
    },
  ),
  _GlossaryEntry(
    triggers: ['meeting', 'reunión', 'réunion', 'கூட்டம்', 'യോഗം', 'సమావేశం', 'ಸಭೆ', 'সভা', 'बैठक', 'اجتماع'],
    localized: {
      AppLanguage.en: 'Community meeting',
      AppLanguage.ta: 'சமூகக் கூட்டம்',
      AppLanguage.hi: 'सामुदायिक बैठक',
      AppLanguage.ml: 'കമ്മ്യൂണിറ്റി യോഗം',
      AppLanguage.te: 'కమ్యూనిటీ సమావేశం',
      AppLanguage.kn: 'ಸಮುದಾಯ ಸಭೆ',
      AppLanguage.bn: 'কমিউনিটি সভা',
      AppLanguage.mr: 'सामुदायिक बैठक',
      AppLanguage.es: 'Reunión comunitaria',
      AppLanguage.fr: 'Réunion communautaire',
      AppLanguage.zh: '社区会议',
      AppLanguage.ar: 'اجتماع مجتمعي',
    },
  ),
  _GlossaryEntry(
    triggers: ['health', 'vaccine', 'vaccination', 'clinic', 'மருத்துவ', 'ആരോഗ്യ', 'ఆరోగ్య', 'ಆರೋಗ್ಯ', 'স্বাস্থ্য', 'आरोग्य', 'स्वास्थ्य', 'صحة'],
    localized: {
      AppLanguage.en: 'Health / vaccination camp',
      AppLanguage.ta: 'மருத்துவ / தடுப்பூசி முகாம்',
      AppLanguage.hi: 'स्वास्थ्य / टीकाकरण शिविर',
      AppLanguage.ml: 'ആരോഗ്യ / വാക്സിനേഷൻ ക്യാമ്പ്',
      AppLanguage.te: 'ఆరోగ్య / టీకా శిబిరం',
      AppLanguage.kn: 'ಆರೋಗ್ಯ / ಲಸಿಕೆ ಶಿಬಿರ',
      AppLanguage.bn: 'স্বাস্থ্য / টিকাকরণ শিবির',
      AppLanguage.mr: 'आरोग्य / लसीकरण शिबिर',
      AppLanguage.es: 'Jornada de salud y vacunación',
      AppLanguage.fr: 'Campagne santé et vaccination',
      AppLanguage.zh: '健康与疫苗活动',
      AppLanguage.ar: 'حملة صحة وتطعيم',
    },
  ),
  _GlossaryEntry(
    triggers: ['clean', 'waste', 'recycl', 'limpieza', 'குப்பை', 'ശുചീകരണം', 'శుభ్రత', 'ಸ್ವಚ್ಛತೆ', 'পরিষ্কার', 'स्वच्छता', 'सफाई', 'نظافة'],
    localized: {
      AppLanguage.en: 'Cleaning & waste notice',
      AppLanguage.ta: 'சுத்தம் மற்றும் குப்பை அறிவிப்பு',
      AppLanguage.hi: 'सफाई और कचरा सूचना',
      AppLanguage.ml: 'ശുചീകരണ / മാലിന്യ അറിയിപ്പ്',
      AppLanguage.te: 'శుభ్రత / వ్యర్థాల ప్రకటన',
      AppLanguage.kn: 'ಸ್ವಚ್ಛತೆ / ತ್ಯಾಜ್ಯ ಸೂಚನೆ',
      AppLanguage.bn: 'পরিষ্কার ও বর্জ্য বিজ্ঞপ্তি',
      AppLanguage.mr: 'स्वच्छता व कचरा सूचना',
      AppLanguage.es: 'Aviso de limpieza y reciclaje',
      AppLanguage.fr: 'Avis de propreté et tri',
      AppLanguage.zh: '清洁与垃圾清运通知',
      AppLanguage.ar: 'إشعار النظافة والنفايات',
    },
  ),
  _GlossaryEntry(
    triggers: ['bus', 'road', 'traffic', 'stop', 'பேருந்து', 'ബസ്', 'బస్సు', 'ಬಸ್', 'বাস', 'बस', 'حافلة'],
    localized: {
      AppLanguage.en: 'Transit / road update',
      AppLanguage.ta: 'போக்குவரத்து / சாலை தகவல்',
      AppLanguage.hi: 'परिवहन / सड़क सूचना',
      AppLanguage.ml: 'ഗതാഗത / റോഡ് വിവരം',
      AppLanguage.te: 'రవాణా / రహదారి సమాచారం',
      AppLanguage.kn: 'ಸಾರಿಗೆ / ರಸ್ತೆ ಮಾಹಿತಿ',
      AppLanguage.bn: 'পরিবহন / সড়ক তথ্য',
      AppLanguage.mr: 'वाहतूक / रस्ता माहिती',
      AppLanguage.es: 'Aviso de tránsito',
      AppLanguage.fr: 'Info transport et route',
      AppLanguage.zh: '交通与道路更新',
      AppLanguage.ar: 'تحديث النقل والطرق',
    },
  ),
];

const Map<AppLanguage, String> _assistHeaders = {
  AppLanguage.en: 'Translated community summary',
  AppLanguage.ta: 'மொழிபெயர்க்கப்பட்ட சமூக சுருக்கம்',
  AppLanguage.hi: 'अनुवादित सामुदायिक सारांश',
  AppLanguage.ml: 'വിവർത്തനം ചെയ്ത കമ്മ്യൂണിറ്റി സംഗ്രഹം',
  AppLanguage.te: 'అనువదించబడిన కమ్యూనిటీ సారాంశం',
  AppLanguage.kn: 'ಅನುವಾದಿತ ಸಮುದಾಯ ಸಾರಾಂಶ',
  AppLanguage.bn: 'অনুদিত কমিউনিটি সারসংক্ষেপ',
  AppLanguage.mr: 'अनुवादित सामुदायिक सारांश',
  AppLanguage.es: 'Resumen comunitario traducido',
  AppLanguage.fr: 'Résumé communautaire traduit',
  AppLanguage.zh: '翻译后的社区通知摘要',
  AppLanguage.ar: 'ملخص الإشعار المجتمعي المترجم',
};

const Map<AppLanguage, String> _keyDetailsLabel = {
  AppLanguage.en: 'Key details',
  AppLanguage.ta: 'முக்கிய விவரங்கள்',
  AppLanguage.hi: 'मुख्य विवरण',
  AppLanguage.ml: 'പ്രധാന വിവരങ്ങൾ',
  AppLanguage.te: 'ముఖ్య వివరాలు',
  AppLanguage.kn: 'ಮುಖ್ಯ ವಿವರಗಳು',
  AppLanguage.bn: 'মূল বিবরণ',
  AppLanguage.mr: 'मुख्य तपशील',
  AppLanguage.es: 'Detalles clave',
  AppLanguage.fr: 'Détails clés',
  AppLanguage.zh: '关键信息',
  AppLanguage.ar: 'التفاصيل الأساسية',
};

const Map<AppLanguage, String> _originalPrefix = {
  AppLanguage.en: 'Original text',
  AppLanguage.ta: 'மூல உரை',
  AppLanguage.hi: 'मूल संदेश',
  AppLanguage.ml: 'യഥാർത്ഥ സന്ദേശം',
  AppLanguage.te: 'అసలు సందేశం',
  AppLanguage.kn: 'ಮೂಲ ಸಂದೇಶ',
  AppLanguage.bn: 'মূল বার্তা',
  AppLanguage.mr: 'मूळ संदेश',
  AppLanguage.es: 'Texto original',
  AppLanguage.fr: 'Texte original',
  AppLanguage.zh: '原文',
  AppLanguage.ar: 'النص الأصلي',
};
