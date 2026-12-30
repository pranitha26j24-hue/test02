import '../models/app_language.dart';
import '../models/translation_record.dart';

const List<SampleNoticePrompt> kSampleNoticePrompts = [
  SampleNoticePrompt(
    label: 'Water Cut',
    language: AppLanguage.en,
    text:
        'Urgent Notice: Drinking water supply will be interrupted tomorrow from 9:00 AM to 4:00 PM in Oakwood East for pipeline maintenance. Please store sufficient water. Helpline: 555-0148.',
  ),
  SampleNoticePrompt(
    label: 'Health Camp',
    language: AppLanguage.en,
    text:
        'Free community vaccination and blood pressure checkup camp on Saturday 8:30 AM to 1:00 PM at Green Park Community Hall. Bring your photo ID card.',
  ),
  SampleNoticePrompt(
    label: 'Street Cleaning',
    language: AppLanguage.es,
    text:
        'Aviso importante: La limpieza de calles en Market Square será el jueves de 7:00 AM a 11:00 AM. Por favor mueva su vehículo antes de las 7:00 AM.',
  ),
  SampleNoticePrompt(
    label: 'Tamil Notice',
    language: AppLanguage.ta,
    text:
        'அவசர அறிவிப்பு: நாளை காலை 10:00 மணி முதல் மதியம் 2:00 மணி வரை மின் பராமரிப்பு பணிக்காக மின்சாரம் நிறுத்தப்படும்.',
  ),
  SampleNoticePrompt(
    label: 'Yoga Class',
    language: AppLanguage.hi,
    text:
        'मुफ़्त सामुदायिक योग कक्षा हर रविवार सुबह 7:00 बजे रिवरबेंड पार्क में। कृपया अपनी चटाई और पानी की बोतल लाएँ।',
  ),
];

const List<PhraseItem> kCommunityPhrasebook = [
  // Emergency & Safety
  PhraseItem(
    category: 'Emergency & Safety',
    english: 'Please stay indoors until further notice.',
    translations: {
      AppLanguage.en: 'Please stay indoors until further notice.',
      AppLanguage.ta: 'அடுத்த அறிவிப்பு வரும் வரை தயவுசெய்து வீட்டிற்குள்ளேயே இருங்கள்.',
      AppLanguage.hi: 'कृपया अगली सूचना तक घर के अंदर रहें।',
      AppLanguage.es: 'Por favor permanezca en casa hasta nuevo aviso.',
      AppLanguage.fr: 'Veuillez rester à l’intérieur jusqu’à nouvel ordre.',
      AppLanguage.zh: '在接到进一步通知前，请留在室内。',
      AppLanguage.ar: 'يرجى البقاء في الداخل حتى إشعار آخر.',
    },
  ),
  PhraseItem(
    category: 'Emergency & Safety',
    english: 'Call the neighbourhood helpline immediately.',
    translations: {
      AppLanguage.en: 'Call the neighbourhood helpline immediately.',
      AppLanguage.ta: 'உடனடியாக பகுதி உதவி எண்ணிற்கு அழைக்கவும்.',
      AppLanguage.hi: 'तुरंत मोहल्ला हेल्पलाइन पर कॉल करें।',
      AppLanguage.es: 'Llame de inmediato a la línea de ayuda del vecindario.',
      AppLanguage.fr: 'Appelez immédiatement la ligne d’assistance du quartier.',
      AppLanguage.zh: '请立即拨打社区求助热线。',
      AppLanguage.ar: 'اتصل بخط المساعدة الخاص بالحي فورًا.',
    },
  ),
  // Utilities & Waste
  PhraseItem(
    category: 'Utilities & Waste',
    english: 'Water supply will resume by 5:00 PM.',
    translations: {
      AppLanguage.en: 'Water supply will resume by 5:00 PM.',
      AppLanguage.ta: 'மாலை 5:00 மணிக்குள் குடிநீர் விநியோகம் மீண்டும் தொடங்கும்.',
      AppLanguage.hi: 'शाम 5:00 बजे तक पानी की आपूर्ति बहाल हो जाएगी।',
      AppLanguage.es: 'El suministro de agua se reanudará a las 5:00 PM.',
      AppLanguage.fr: 'L’alimentation en eau reprendra vers 17h00.',
      AppLanguage.zh: '供水将于下午 5:00 恢复。',
      AppLanguage.ar: 'سيتم استئناف إمدادات المياه بحلول الساعة 5:00 مساءً.',
    },
  ),
  PhraseItem(
    category: 'Utilities & Waste',
    english: 'Please separate dry recycling and wet waste.',
    translations: {
      AppLanguage.en: 'Please separate dry recycling and wet waste.',
      AppLanguage.ta: 'மறுசுழற்சி குப்பையையும் ஈரக் குப்பையையும் தனித்தனியாக பிரிக்கவும்.',
      AppLanguage.hi: 'कृपया सूखे रीसाइक्लिंग और गीले कचरे को अलग रखें।',
      AppLanguage.es: 'Por favor separe el reciclaje seco y los residuos húmedos.',
      AppLanguage.fr: 'Veuillez séparer les déchets recyclables secs et humides.',
      AppLanguage.zh: '请将干垃圾可回收物与湿垃圾分开。',
      AppLanguage.ar: 'يرجى فصل النفايات القابلة لإعادة التدوير عن النفايات الرطبة.',
    },
  ),
  // Neighbourhood Classes
  PhraseItem(
    category: 'Neighbourhood Classes',
    english: 'Registration is free and open to beginners.',
    translations: {
      AppLanguage.en: 'Registration is free and open to beginners.',
      AppLanguage.ta: 'பதிவு இலவசம் மற்றும் தொடக்கநிலையாளர்களுக்கு திறக்கப்பட்டுள்ளது.',
      AppLanguage.hi: 'पंजीकरण निःशुल्क है और शुरुआती लोगों के लिए खुला है।',
      AppLanguage.es: 'La inscripción es gratuita y abierta a principiantes.',
      AppLanguage.fr: 'L’inscription est gratuite et ouverte aux débutants.',
      AppLanguage.zh: '报名免费，欢迎初学者参加。',
      AppLanguage.ar: 'التسجيل مجاني ومفتوح للمبتدئين.',
    },
  ),
  PhraseItem(
    category: 'Neighbourhood Classes',
    english: 'Can I join the waitlist for this class?',
    translations: {
      AppLanguage.en: 'Can I join the waitlist for this class?',
      AppLanguage.ta: 'இந்த வகுப்பின் காத்திருப்பு பட்டியலில் நான் சேரலாமா?',
      AppLanguage.hi: 'क्या मैं इस कक्षा की प्रतीक्षा सूची में शामिल हो सकता/सकती हूँ?',
      AppLanguage.es: '¿Puedo anotarme en la lista de espera de esta clase?',
      AppLanguage.fr: 'Puis-je m’inscrire sur la liste d’attente pour ce cours ?',
      AppLanguage.zh: '我可以加入这门课的候补名单吗？',
      AppLanguage.ar: 'هل يمكنني الانضمام إلى قائمة الانتظار لهذه الدورة؟',
    },
  ),
  // Everyday Help
  PhraseItem(
    category: 'Everyday Help',
    english: 'Where is the community hall entrance?',
    translations: {
      AppLanguage.en: 'Where is the community hall entrance?',
      AppLanguage.ta: 'சமூக கூடத்தின் நுழைவாயில் எங்கே உள்ளது?',
      AppLanguage.hi: 'सामुदायिक भवन का प्रवेश द्वार कहाँ है?',
      AppLanguage.es: '¿Dónde está la entrada del centro comunitario?',
      AppLanguage.fr: 'Où se trouve l’entrée de la salle communautaire ?',
      AppLanguage.zh: '社区活动中心的入口在哪里？',
      AppLanguage.ar: 'أين مدخل قاعة المجتمع؟',
    },
  ),
  PhraseItem(
    category: 'Everyday Help',
    english: 'Thank you for translating this notice for us.',
    translations: {
      AppLanguage.en: 'Thank you for translating this notice for us.',
      AppLanguage.ta: 'இந்த அறிவிப்பை எங்களுக்காக மொழிபெயர்த்ததற்கு நன்றி.',
      AppLanguage.hi: 'हमारे लिए इस सूचना का अनुवाद करने के लिए धन्यवाद।',
      AppLanguage.es: 'Gracias por traducir este aviso para nosotros.',
      AppLanguage.fr: 'Merci d’avoir traduit cet avis pour nous.',
      AppLanguage.zh: '感谢您为我们翻译这则通知。',
      AppLanguage.ar: 'شكرًا لك على ترجمة هذا الإشعار لنا.',
    },
  ),
];
