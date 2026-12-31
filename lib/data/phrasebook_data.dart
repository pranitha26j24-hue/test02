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
    label: 'Malayalam',
    language: AppLanguage.ml,
    text:
        'അടിയന്തര അറിയിപ്പ്: നാളെ രാവിലെ 9:00 മുതൽ വൈകിട്ട് 4:00 വരെ കുടിവെള്ള വിതരണം തടസ്സപ്പെടും. സഹായത്തിന്: 555-0148.',
  ),
  SampleNoticePrompt(
    label: 'Telugu',
    language: AppLanguage.te,
    text:
        'ఉచిత ఆరోగ్య శిబిరం శనివారం ఉదయం 8:30 నుండి మధ్యాహ్నం 1:00 వరకు కమ్యూనిటీ హాల్‌లో జరుగుతుంది.',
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
      AppLanguage.ml: 'അടുത്ത അറിയിപ്പ് ഉണ്ടാകുന്നതുവരെ ദയവായി വീടിനുള്ളിൽ തുടരുക.',
      AppLanguage.te: 'తదుపరి ప్రకటన వచ్చే వరకు దయచేసి ఇంట్లోనే ఉండండి.',
      AppLanguage.kn: 'ಮುಂದಿನ ಸೂಚನೆಯವರೆಗೆ ದಯವಿಟ್ಟು ಒಳಗೇ ಇರಿ.',
      AppLanguage.bn: 'পরবর্তী বিজ্ঞপ্তি না দেওয়া পর্যন্ত অনুগ্রহ করে ঘরে থাকুন।',
      AppLanguage.mr: 'पुढील सूचनेपर्यंत कृपया घरातच राहा.',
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
      AppLanguage.ml: 'ഉടൻ തന്നെ പ്രാദേശിക ഹെൽപ്‌ലൈനിൽ വിളിക്കുക.',
      AppLanguage.te: 'వెంటనే స్థానిక హెల్ప్‌లైన్‌కు కాల్ చేయండి.',
      AppLanguage.kn: 'ತಕ್ಷಣವೇ ಸ್ಥಳೀಯ ಸಹಾಯವಾಣಿಗೆ ಕರೆ ಮಾಡಿ.',
      AppLanguage.bn: 'অবিলম্বে এলাকার হেল্পলাইনে কল করুন।',
      AppLanguage.mr: 'त्वरित परिसरातील हेल्पलाइनवर कॉल करा.',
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
      AppLanguage.ml: 'വൈകിട്ട് 5:00-ഓടെ കുടിവെള്ള വിതരണം പുനരാരംഭിക്കും.',
      AppLanguage.te: 'సాయంత్రం 5:00 గంటల లోపు నీటి సరఫరా పునరుద్ధరించబడుతుంది.',
      AppLanguage.kn: 'ಸಂಜೆ 5:00 ಗಂಟೆಯೊಳಗೆ ನೀರು ಪೂರೈಕೆ ಪುನರಾರಂಭವಾಗಲಿದೆ.',
      AppLanguage.bn: 'বিকাল ৫:০০ টার মধ্যে জল সরবরাহ পুনরায় শুরু হবে।',
      AppLanguage.mr: 'संध्याकाळी ५:०० वाजेपर्यंत पाणीपुरवठा पुन्हा सुरू होईल.',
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
      AppLanguage.ml: 'ദയവായി ഉണങ്ങിയ മാലിന്യവും നനഞ്ഞ മാലിന്യവും വേർതിരിക്കുക.',
      AppLanguage.te: 'దయచేసి పొడి మరియు తడి వ్యర్థాలను వేరు చేయండి.',
      AppLanguage.kn: 'ದಯವಿಟ್ಟು ಒಣ ಮತ್ತು ಹಸಿ ತ್ಯಾಜ್ಯವನ್ನು ಬೇರ್ಪಡಿಸಿ.',
      AppLanguage.bn: 'অনুগ্রহ করে শুকনো ও ভেজা বর্জ্য আলাদা করুন।',
      AppLanguage.mr: 'कृपया सुका आणि ओला कचरा वेगळा ठेवा.',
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
      AppLanguage.ml: 'രജിസ്ട്രേഷൻ സൗജന്യമാണ്, തുടക്കക്കാർക്കും പങ്കെടുക്കാം.',
      AppLanguage.te: 'నమోదు ఉచితం మరియు ప్రారంభకులకు తెరిచి ఉంది.',
      AppLanguage.kn: 'ನೋಂದಣಿ ಉಚಿತ ಮತ್ತು ಹೊಸಬರಿಗೂ ಮುಕ್ತವಾಗಿದೆ.',
      AppLanguage.bn: 'নিবন্ধন বিনামূল্যে এবং নতুনদের জন্য উন্মুক্ত।',
      AppLanguage.mr: 'नोंदणी मोफत आहे आणि नवशिक्यांसाठी खुली आहे.',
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
      AppLanguage.ml: 'ഈ ക്ലാസ്സിന്റെ വെയിറ്റ്‌ലിസ്റ്റിൽ എനിക്ക് ചേരാനാകുമോ?',
      AppLanguage.te: 'ఈ తరగతి వెయిట్‌లిస్ట్‌లో నేను చేరవచ్చా?',
      AppLanguage.kn: 'ಈ ತರಗತಿಯ ಕಾಯುವ ಪಟ್ಟಿಗೆ ನಾನು ಸೇರಬಹುದೇ?',
      AppLanguage.bn: 'আমি কি এই ক্লাসের অপেক্ষমাণ তালিকায় যোগ দিতে পারি?',
      AppLanguage.mr: 'मी या वर्गाच्या प्रतीक्षा यादीत सामील होऊ शकतो/शकते का?',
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
      AppLanguage.ml: 'കമ്മ്യൂണിറ്റി ഹാളിന്റെ പ്രവേശന കവാടം എവിടെയാണ്?',
      AppLanguage.te: 'కమ్యూనిటీ హాల్ ప్రవేశ ద్వారం ఎక్కడ ఉంది?',
      AppLanguage.kn: 'ಸಮುದಾಯ ಭವನದ ಪ್ರವೇಶ ದ್ವಾರ ಎಲ್ಲಿದೆ?',
      AppLanguage.bn: 'কমিউনিটি হলের প্রবেশদ্বার কোথায়?',
      AppLanguage.mr: 'कम्युनिटी हॉलचे प्रवेशद्वार कुठे आहे?',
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
      AppLanguage.ml: 'ഈ അറിയിപ്പ് ഞങ്ങൾക്കായി വിവർത്തനം ചെയ്തതിന് നന്ദി.',
      AppLanguage.te: 'ఈ ప్రకటనను మా కోసం అనువదించినందుకు ధన్యవాదాలు.',
      AppLanguage.kn: 'ಈ ಸೂಚನೆಯನ್ನು ನಮಗಾಗಿ ಅನುವಾದಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದಗಳು.',
      AppLanguage.bn: 'আমাদের জন্য এই বিজ্ঞপ্তিটি অনুবাদ করার জন্য ধন্যবাদ।',
      AppLanguage.mr: 'आमच्यासाठी ही सूचना अनुवादित केल्याबद्दल धन्यवाद.',
      AppLanguage.es: 'Gracias por traducir este aviso para nosotros.',
      AppLanguage.fr: 'Merci d’avoir traduit cet avis pour nous.',
      AppLanguage.zh: '感谢您为我们翻译这则通知。',
      AppLanguage.ar: 'شكرًا لك على ترجمة هذا الإشعار لنا.',
    },
  ),
];
