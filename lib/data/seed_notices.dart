import '../models/app_language.dart';
import '../models/notice.dart';

/// Multilingual seed notices organized cleanly across all 6 core categories:
/// Education, Health, Employment, Events, Government Announcements, and Community Activities.
List<CommunityNotice> buildSeedNotices() {
  final now = DateTime(2026, 12, 31, 15, 0);
  return [
    // 1. GOVERNMENT ANNOUNCEMENTS (Pinned Urgent + PDF Circular)
    CommunityNotice(
      id: 'notice-water-01',
      category: NoticeCategory.government,
      urgency: NoticeUrgency.urgent,
      neighbourhood: 'Oakwood East',
      issuer: 'Municipal Water Board',
      isVerifiedIssuer: true,
      isAdminUpload: true,
      attachment: const NoticeAttachment(
        type: NoticeAttachmentType.pdf,
        fileName: 'oakwood_water_schedule_2027.pdf',
        sizeLabel: '420 KB',
        pageCount: 2,
        previewCaption: 'Official Municipal Water Maintenance Circular',
      ),
      postedAt: now.subtract(const Duration(minutes: 38)),
      originalLanguage: AppLanguage.en,
      effectiveDate: 'Fri, Jan 1',
      timeWindow: '9:00 AM – 4:00 PM',
      location: 'Oakwood East Blocks A–D',
      contact: 'Water Helpline: 555-0148',
      acknowledgedCount: 64,
      isPinned: true,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'Scheduled Water Supply Interruption',
          summary:
              'Main valve maintenance tomorrow morning. Store enough drinking water before 9:00 AM.',
          body:
              'Drinking water supply will be temporarily suspended across Oakwood East (Blocks A–D) tomorrow for urgent main pipeline valve replacement. Two free water tankers will be stationed near Gate 2 and the Oakwood Primary School courtyard from 11:00 AM onwards.',
          actionNeeded: 'Store water tonight. Boil tap water for 10 min after resumption.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'திட்டமிடப்பட்ட குடிநீர் விநியோக நிறுத்தம்',
          summary:
              'நாளை காலை முக்கிய குழாய் பராமரிப்பு. காலை 9:00 மணிக்குள் போதுமான குடிநீரை சேமிக்கவும்.',
          body:
              'முக்கிய குழாய் வால்வு மாற்றும் அவசரப் பணிக்காக நாளை ஓக்வுட் ஈஸ்ட் (தொகுதி A–D) பகுதியில் குடிநீர் விநியோகம் தற்காலிகமாக நிறுத்தப்படும். காலை 11:00 மணி முதல் கேட் 2 மற்றும் ஆரம்பப் பள்ளி வளாகத்தில் இரண்டு இலவச தண்ணீர் டேங்கர்கள் நிறுத்தப்படும்.',
          actionNeeded: 'இன்றிரவே தண்ணீர் சேமிக்கவும். நீர் வந்தவுடன் கொதிக்க வைத்து பயன்படுத்தவும்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'निर्धारित पेयजल आपूर्ति में कटौती',
          summary:
              'कल सुबह मुख्य पाइपलाइन मरम्मत। सुबह 9:00 बजे से पहले पर्याप्त पानी जमा कर लें।',
          body:
              'मुख्य पाइपलाइन वाल्व बदलने के कारण कल ओकवुड ईस्ट (ब्लॉक A–D) में पेयजल आपूर्ति अस्थायी रूप से बंद रहेगी। सुबह 11:00 बजे से गेट 2 और प्राथमिक विद्यालय प्रांगण के पास दो निःशुल्क पानी के टैंकर उपलब्ध रहेंगे।',
          actionNeeded: 'आज रात पानी जमा करें। आपूर्ति शुरू होने पर पानी उबालकर पिएँ।',
        ),
        AppLanguage.ml: NoticeTranslation(
          title: 'നിശ്ചയിച്ച കുടിവെള്ള വിതരണ തടസ്സം',
          summary:
              'നാളെ രാവിലെ പ്രധാന പൈപ്പ്ലൈൻ അറ്റകുറ്റപ്പണി. രാവിലെ 9:00-ന് മുമ്പ് വെള്ളം ശേഖരിക്കുക.',
          body:
              'പ്രധാന വാൽവ് മാറ്റുന്നതിനായി നാളെ ഓക്ക്‌വുഡ് ഈസ്റ്റിൽ (ബ്ലോക്കുകൾ A–D) കുടിവെള്ള വിതരണം താൽക്കാലികമായി നിർത്തിവയ്ക്കും. രാവിലെ 11:00 മുതൽ ഗേറ്റ് 2-ന് സമീപം സൗജന്യ ടാങ്കറുകൾ ഉണ്ടാകും.',
          actionNeeded: 'ഇന്ന് രാത്രി വെള്ളം ശേഖരിക്കുക. വിതരണം പുനരാരംഭിച്ച ശേഷം തിളപ്പിച്ച് ഉപയോഗിക്കുക.',
        ),
        AppLanguage.te: NoticeTranslation(
          title: 'నిర్ణీత తాగునీటి సరఫరా నిలిపివేత',
          summary:
              'రేపు ఉదయం ప్రధాన పైప్‌లైన్ మరమ్మతులు. ఉదయం 9:00 లోపు సరిపడా నీరు నిల్వ చేయండి.',
          body:
              'ప్రధాన వాల్వ్ మార్పు కారణంగా రేపు ఓక్‌వుడ్ ఈస్ట్ (బ్లాకులు A–D) లో తాగునీటి సరఫరా తాత్కాలికంగా నిలిపివేయబడుతుంది. ఉదయం 11:00 నుండి ఉచిత నీటి ట్యాంకర్లు అందుబాటులో ఉంటాయి.',
          actionNeeded: 'ఈ రాత్రి నీరు నిల్వ చేయండి. సరఫరా పునరుద్ధరించబడిన తర్వాత మరిగించి తాగండి.',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Interrupción programada del agua',
          summary:
              'Mantenimiento de válvula principal mañana. Almacene agua antes de las 9:00 AM.',
          body:
              'El suministro de agua potable se suspenderá temporalmente en Oakwood East (bloques A–D) mañana por reemplazo urgente de válvula. Habrá dos camiones cisterna gratuitos desde las 11:00 AM.',
          actionNeeded: 'Almacene agua esta noche. Hierva el agua tras el restablecimiento.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Coupure d’eau programmée',
          summary:
              'Maintenance de la vanne principale demain matin. Faites des réserves avant 9h00.',
          body:
              'La distribution d’eau potable sera temporairement interrompue à Oakwood East (blocs A–D) demain pour le remplacement urgent d’une vanne.',
          actionNeeded: 'Stockez de l’eau ce soir. Faites bouillir l’eau à la reprise.',
        ),
        AppLanguage.zh: NoticeTranslation(
          title: '计划内停水通知',
          summary: '明天上午主管道阀门维护，请在上午 9:00 前储备足够饮用水。',
          body:
              '因紧急更换主管道阀门，Oakwood East（A–D 区）明天将暂停供水。上午 11:00 起将停放两辆免费送水车。',
          actionNeeded: '今晚请提前蓄水，恢复供水后请煮沸饮用。',
        ),
        AppLanguage.ar: NoticeTranslation(
          title: 'انقطاع مجدول لإمدادات المياه',
          summary:
              'صيانة الصمام الرئيسي صباح الغد. يرجى تخزين كمية كافية من المياه قبل الساعة 9:00 صباحًا.',
          body:
              'سيتم تعليق إمدادات مياه الشرب مؤقتًا في أوكوود إيست (المربعات A–D) غدًا لاستبدال صمام رئيسي عاجل.',
          actionNeeded: 'خزّن المياه الليلة. يُنصح بغلي الماء بعد عودة الضخ.',
        ),
      },
    ),

    // 2. HEALTH (Image Flyer)
    CommunityNotice(
      id: 'notice-health-02',
      category: NoticeCategory.health,
      urgency: NoticeUrgency.important,
      neighbourhood: 'Green Park',
      issuer: 'Green Park Community Clinic',
      isVerifiedIssuer: true,
      isAdminUpload: true,
      attachment: const NoticeAttachment(
        type: NoticeAttachmentType.image,
        fileName: 'green_park_health_camp_poster.png',
        sizeLabel: '1.2 MB • 1080×1350',
        previewCaption: 'Multilingual Health Camp Poster Flyer',
      ),
      postedAt: now.subtract(const Duration(hours: 3)),
      originalLanguage: AppLanguage.en,
      effectiveDate: 'Sat, Jan 2',
      timeWindow: '8:30 AM – 1:00 PM',
      location: 'Green Park Community Hall',
      contact: 'Clinic Desk: 555-0192',
      acknowledgedCount: 41,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'Free Flu Shot & Health Checkup Camp',
          summary:
              'Walk-in flu vaccines, blood pressure and sugar screening for all residents aged 12+.',
          body:
              'Nurses from the Community Clinic will offer free seasonal flu vaccinations, blood pressure readings, and diabetes screening this Saturday. Multilingual volunteer translators for Tamil, Hindi, Malayalam, Telugu, Spanish, and Arabic will be present at the registration desk.',
          actionNeeded: 'Bring a photo ID or clinic card. No prior appointment needed.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'இலவச காய்ச்சல் தடுப்பூசி மற்றும் மருத்துவ முகாம்',
          summary:
              '12 வயதுக்கு மேற்பட்ட அனைவருக்கும் இலவச தடுப்பூசி, இரத்த அழுத்தம் மற்றும் சர்க்கரை பரிசோதனை.',
          body:
              'சமூக மருத்துவமனையின் செவிலியர்கள் இந்த சனிக்கிழமை இலவச பருவகால காய்ச்சல் தடுப்பூசி மற்றும் உடல்நலப் பரிசோதனைகளை வழங்குவர். பதிவு மேசையில் பலமொழி மொழிபெயர்ப்பாளர்கள் இருப்பர்.',
          actionNeeded: 'புகைப்பட அடையாள அட்டை கொண்டு வரவும். முன்பதிவு தேவையில்லை.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'निःशुल्क फ्लू टीकाकरण और स्वास्थ्य जाँच शिविर',
          summary:
              '12+ आयु के सभी निवासियों के लिए निःशुल्क फ्लू टीका, रक्तचाप और शुगर जाँच।',
          body:
              'सामुदायिक क्लिनिक की नर्सें इस शनिवार निःशुल्क फ्लू टीकाकरण और स्वास्थ्य जाँच करेंगी। पंजीकरण डेस्क पर बहुभाषी अनुवादक उपलब्ध रहेंगे।',
          actionNeeded: 'फोटो पहचान पत्र साथ लाएँ। पूर्व अपॉइंटमेंट की आवश्यकता नहीं।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Jornada gratuita de vacunación y chequeo',
          summary:
              'Vacuna contra la gripe, presión arterial y glucosa sin costo para mayores de 12 años.',
          body:
              'Enfermeras de la clínica comunitaria ofrecerán vacunas y chequeos este sábado con intérpretes voluntarios en la mesa de registro.',
          actionNeeded: 'Lleve una identificación con foto. No requiere cita previa.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Campagne gratuite de vaccination et dépistage',
          summary:
              'Vaccin antigrippal, tension et glycémie gratuits pour tous les résidents dès 12 ans.',
          body:
              'Les infirmières de la clinique proposeront des vaccinations et des dépistages ce samedi.',
          actionNeeded: 'Apportez une pièce d’identité avec photo. Sans rendez-vous.',
        ),
        AppLanguage.zh: NoticeTranslation(
          title: '免费流感疫苗与健康检查活动',
          summary: '本周六为 12 岁以上居民提供免费流感疫苗、血压及血糖检测。',
          body: '社区诊所护士将于本周六提供免费季节性流感疫苗接种及体检服务，登记处有多语种志愿者提供翻译协助。',
          actionNeeded: '请携带带照片的身份证明，无需提前预约。',
        ),
        AppLanguage.ar: NoticeTranslation(
          title: 'حملة مجانية للتطعيم والفحص الطبي',
          summary:
              'لقاح الإنفلونزا وفحص الضغط والسكر مجانًا لجميع السكان بعمر 12 عامًا فأكثر.',
          body:
              'ستقدم ممرضات العيادة المجتمعية لقاحات مجانية وفحوصات صحية يوم السبت مع مترجمين متطوعين.',
          actionNeeded: 'أحضر بطاقة هوية بصورة. لا حاجة لموعد مسبق.',
        ),
      },
    ),

    // 3. EDUCATION
    CommunityNotice(
      id: 'notice-edu-03',
      category: NoticeCategory.education,
      urgency: NoticeUrgency.important,
      neighbourhood: 'Green Park',
      issuer: 'Ward Education Committee',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(hours: 5)),
      originalLanguage: AppLanguage.en,
      effectiveDate: 'Jan 4 – Jan 22',
      timeWindow: '9:00 AM – 2:00 PM',
      location: 'Public School & Library Helpdesk',
      contact: 'Education Helpline: 555-0155',
      acknowledgedCount: 48,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'Free School Scholarship & Exam Prep Enrollment',
          summary:
              'Applications open for Class 8–12 merit scholarships and free evening tutoring.',
          body:
              'Students residing in Green Park, Riverbend, and Oakwood East can apply for the municipal book-and-tuition scholarship before Jan 22. Volunteers at the library helpdesk assist parents in filling out forms in regional languages.',
          actionNeeded: 'Bring student ID, previous mark sheet, and parent address proof.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'இலவச பள்ளி உதவித்தொகை மற்றும் தேர்வு பயிற்சி பதிவு',
          summary:
              '8–12 ஆம் வகுப்பு மாணவர்களுக்கு உதவித்தொகை மற்றும் இலவச மாலை நேரப் பயிற்சி விண்ணப்பம்.',
          body:
              'ஜனவரி 22க்குள் நூலக உதவி மையத்தில் விண்ணப்பிக்கலாம். பெற்றோர்கள் தாய்மொழியில் படிவம் நிரப்ப தன்னார்வலர்கள் உதவுவார்கள்.',
          actionNeeded: 'மாணவர் அடையாள அட்டை, மதிப்பெண் பட்டியல் மற்றும் முகவரி சான்று கொண்டு வரவும்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'निःशुल्क छात्रवृत्ति और परीक्षा तैयारी नामांकन',
          summary:
              'कक्षा 8–12 के छात्रों के लिए मेरिट छात्रवृत्ति और मुफ़्त शाम की ट्यूशन के लिए आवेदन।',
          body:
              '22 जनवरी से पहले पुस्तकालय हेल्पडेस्क पर आवेदन करें। स्वयंसेवक क्षेत्रीय भाषाओं में फॉर्म भरने में सहायता करेंगे।',
          actionNeeded: 'छात्र पहचान पत्र, पिछली मार्कशीट और पते का प्रमाण साथ लाएँ।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Becas escolares y tutorías gratuitas abiertas',
          summary:
              'Inscripción abierta para becas de libros y apoyo escolar vespertino (grados 8–12).',
          body:
              'Las familias pueden presentar su solicitud antes del 22 de enero en el escritorio de la biblioteca con ayuda de voluntarios.',
          actionNeeded: 'Traiga identificación escolar y comprobante de domicilio.',
        ),
      },
    ),

    // 4. EMPLOYMENT
    CommunityNotice(
      id: 'notice-jobs-04',
      category: NoticeCategory.employment,
      urgency: NoticeUrgency.important,
      neighbourhood: 'Market Square',
      issuer: 'Neighbourhood Skill & Job Center',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(hours: 8)),
      originalLanguage: AppLanguage.en,
      effectiveDate: 'Wed, Jan 6',
      timeWindow: '10:00 AM – 4:00 PM',
      location: 'Market Square Civic Hall',
      contact: 'Jobs Desk: 555-0183',
      acknowledgedCount: 37,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'Local Job Fair & Free Resume Clinic',
          summary:
              '18 local employers hiring for retail, healthcare support, driving, and IT helpdesk.',
          body:
              'Meet hiring managers directly at Market Square Civic Hall. Free one-on-one resume printing and interview coaching will be offered in English, Tamil, Hindi, Malayalam, Telugu, and Spanish.',
          actionNeeded: 'Carry 2 copies of your resume or draft it on-site for free.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'உள்ளூர் வேலைவாய்ப்பு முகாம் மற்றும் இலவச சுயவிவர வழிகாட்டுதல்',
          summary:
              '18 நிறுவனங்கள் சில்லறை விற்பனை, மருத்துவ உதவி, ஓட்டுநர் மற்றும் IT பணிகளுக்கு ஆட்சேர்ப்பு.',
          body:
              'மார்க்கெட் சதுக்க சமூக கூடத்தில் நேர்காணல் நடைபெறுகிறது. இலவச ரெஸ்யூம் அச்சிடுதல் மற்றும் பயிற்சி வழங்கப்படும்.',
          actionNeeded: 'இரண்டு சுயவிவர நகல்களை கொண்டு வரவும்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'स्थानीय रोज़गार मेला और निःशुल्क रिज़्यूमे क्लिनिक',
          summary:
              '18 स्थानीय नियोक्ता रिटेल, स्वास्थ्य सेवा, ड्राइविंग और IT हेल्पडेस्क के लिए भर्ती कर रहे हैं।',
          body:
              'मार्केट स्क्वायर सिविक हॉल में सीधे कंपनियों से मिलें। निःशुल्क रिज़्यूमे प्रिंटिंग और इंटरव्यू मार्गदर्शन उपलब्ध है।',
          actionNeeded: 'अपने रिज़्यूमे की 2 प्रतियाँ साथ लाएँ।',
        ),
      },
    ),

    // 5. COMMUNITY ACTIVITIES
    CommunityNotice(
      id: 'notice-community-05',
      category: NoticeCategory.community,
      urgency: NoticeUrgency.info,
      neighbourhood: 'Market Square',
      issuer: 'Neighbourhood Residents Assoc.',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(days: 1)),
      originalLanguage: AppLanguage.es,
      effectiveDate: 'Sun, Jan 10',
      timeWindow: '7:30 AM – 10:30 AM',
      location: 'West Park & Walking Loop',
      contact: 'Volunteer Team: 555-0131',
      acknowledgedCount: 29,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'Sunday Clean-Up & Tree Planting Drive',
          summary:
              'Join neighbours to clean the walking trail and plant 40 native shade saplings.',
          body:
              'Gloves, reusable bags, saplings, and breakfast tea are all provided by the residents association. Families, students, and senior volunteers are warmly welcome!',
          actionNeeded: 'Wear comfortable shoes and bring a reusable water bottle.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'ஞாயிறு தூய்மைப் பணி மற்றும் மரக்கன்று நடும் இயக்கம்',
          summary:
              'நடைபாதையை சுத்தம் செய்து 40 நிழல் தரும் மரக்கன்றுகளை நடுவதில் இணையுங்கள்.',
          body:
              'கையுறைகள், மரக்கன்றுகள் மற்றும் காலை தேநீர் வழங்கப்படும். குடும்பங்கள் மற்றும் மாணவர்கள் வரவேற்கப்படுகிறார்கள்.',
          actionNeeded: 'வசதியான காலணிகளும் தண்ணீர் பாட்டிலும் கொண்டு வரவும்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'रविवार स्वच्छता और पौधारोपण अभियान',
          summary:
              'वॉकिंग ट्रेल साफ करने और 40 छायादार पौधे लगाने में पड़ोसियों के साथ जुड़ें।',
          body:
              'दस्ताने, पौधे और सुबह की चाय निवासी संघ द्वारा उपलब्ध कराई जाएगी।',
          actionNeeded: 'आरामदायक जूते पहनें और पानी की बोतल लाएँ।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Jornada vecinal de limpieza y siembra de árboles',
          summary:
              'Únete a tus vecinos para limpiar el sendero y plantar 40 árboles nativos.',
          body:
              'La asociación vecinal proporcionará guantes, bolsas, árboles y té caliente. ¡Todas las familias son bienvenidas!',
          actionNeeded: 'Use zapatos cómodos y traiga su botella de agua.',
        ),
      },
    ),

    // 6. EVENTS
    CommunityNotice(
      id: 'notice-events-06',
      category: NoticeCategory.events,
      urgency: NoticeUrgency.info,
      neighbourhood: 'Riverbend',
      issuer: 'Neighbourhood Library Guild',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(days: 1, hours: 5)),
      originalLanguage: AppLanguage.en,
      effectiveDate: 'Sun, Jan 10',
      timeWindow: '10:30 AM – 1:30 PM',
      location: 'Riverbend Pavilion Lawn',
      contact: 'Events Team: 555-0166',
      acknowledgedCount: 57,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'Multilingual Book Swap & Winter Tea Morning',
          summary:
              'Bring up to 3 books in any language to swap. Warm tea and kids’ storytelling included!',
          body:
              'Celebrate our diverse neighbourhood! Exchange novels, children’s picture books, or cookbooks across all 12 NotiLingo languages. Live storytelling sessions for ages 4–9 start at 11:30 AM.',
          actionNeeded: 'RSVP optional. Drop off extra books before Saturday.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'பலமொழி புத்தகப் பரிமாற்றம் மற்றும் தேநீர் காலை',
          summary:
              'எந்த மொழியிலும் 3 புத்தகங்கள் கொண்டு வந்து மாற்றலாம். தேநீர் மற்றும் குழந்தைகளுக்கான கதை நேரம்!',
          body:
              'அனைத்து 12 மொழிகளிலும் புத்தகங்களை பரிமாறிக்கொள்ளலாம். 4–9 வயது குழந்தைகளுக்கான கதை சொல்லும் அமர்வு காலை 11:30 மணிக்கு தொடங்கும்.',
          actionNeeded: 'முன்பதிவு விருப்பத்தேர்வு. கூடுதல் புத்தகங்களை சனிக்கிழமைக்குள் வழங்கலாம்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'बहुभाषी पुस्तक विनिमय और चाय सुबह',
          summary:
              'किसी भी भाषा की 3 किताबें लाएँ और बदलें। गरम चाय और बच्चों की कहानी सत्र शामिल!',
          body:
              'सभी 12 भाषाओं में किताबें बदलें। सुबह 11:30 बजे बच्चों के लिए कहानी सत्र होगा।',
          actionNeeded: 'पंजीकरण वैकल्पिक है। अतिरिक्त किताबें शनिवार से पहले दे सकते हैं।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Intercambio multilingüe de libros y té',
          summary:
              'Traiga hasta 3 libros en cualquier idioma para intercambiar. Incluye té y cuentos.',
          body:
              'Intercambie novelas, cuentos infantiles o recetarios en varios idiomas. Lectura infantil a las 11:30 AM.',
          actionNeeded: 'Confirmación opcional. Puede donar libros hasta el sábado.',
        ),
      },
    ),
  ];
}
