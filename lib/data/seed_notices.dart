import '../models/app_language.dart';
import '../models/notice.dart';

List<CommunityNotice> buildSeedNotices() {
  final now = DateTime(2026, 12, 30, 14, 0);
  return [
    CommunityNotice(
      id: 'notice-water-01',
      category: NoticeCategory.utilities,
      urgency: NoticeUrgency.urgent,
      neighbourhood: 'Oakwood East',
      issuer: 'Municipal Water Board',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(minutes: 38)),
      originalLanguage: AppLanguage.en,
      effectiveDate: 'Thu, Dec 31',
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
        AppLanguage.es: NoticeTranslation(
          title: 'Interrupción programada del agua',
          summary:
              'Mantenimiento de válvula principal mañana. Almacene agua antes de las 9:00 AM.',
          body:
              'El suministro de agua potable se suspenderá temporalmente en Oakwood East (bloques A–D) mañana por reemplazo urgente de válvula. Habrá dos camiones cisterna gratuitos cerca de la Puerta 2 y la escuela primaria desde las 11:00 AM.',
          actionNeeded: 'Almacene agua esta noche. Hierva el agua tras el restablecimiento.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Coupure d’eau programmée',
          summary:
              'Maintenance de la vanne principale demain matin. Faites des réserves avant 9h00.',
          body:
              'La distribution d’eau potable sera temporairement interrompue à Oakwood East (blocs A–D) demain pour le remplacement urgent d’une vanne. Deux camions-citernes gratuits seront placés près de la porte 2 et de l’école primaire dès 11h00.',
          actionNeeded: 'Stockez de l’eau ce soir. Faites bouillir l’eau à la reprise.',
        ),
        AppLanguage.zh: NoticeTranslation(
          title: '计划内停水通知',
          summary: '明天上午主管道阀门维护，请在上午 9:00 前储备足够饮用水。',
          body:
              '因紧急更换主管道阀门，Oakwood East（A–D 区）明天将暂停供水。上午 11:00 起，2 号门和小学操场旁将停放两辆免费送水车。',
          actionNeeded: '今晚请提前蓄水，恢复供水后请煮沸饮用。',
        ),
        AppLanguage.ar: NoticeTranslation(
          title: 'انقطاع مجدول لإمدادات المياه',
          summary:
              'صيانة الصمام الرئيسي صباح الغد. يرجى تخزين كمية كافية من المياه قبل الساعة 9:00 صباحًا.',
          body:
              'سيتم تعليق إمدادات مياه الشرب مؤقتًا في أوكوود إيست (المربعات A–D) غدًا لاستبدال صمام رئيسي عاجل. سيتوفر صهريجا مياه مجانيان بالقرب من البوابة 2 وساحة المدرسة الابتدائية اعتبارًا من الساعة 11:00 صباحًا.',
          actionNeeded: 'خزّن المياه الليلة. يُنصح بغلي الماء بعد عودة الضخ.',
        ),
      },
    ),
    CommunityNotice(
      id: 'notice-health-02',
      category: NoticeCategory.health,
      urgency: NoticeUrgency.important,
      neighbourhood: 'Green Park',
      issuer: 'Green Park Community Clinic',
      isVerifiedIssuer: true,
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
              'Nurses from the Community Clinic will offer free seasonal flu vaccinations, blood pressure readings, and diabetes screening this Saturday. Multilingual volunteer translators for Tamil, Hindi, Spanish, and Arabic will be present at the registration desk.',
          actionNeeded: 'Bring a photo ID or clinic card. No prior appointment needed.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'இலவச காய்ச்சல் தடுப்பூசி மற்றும் மருத்துவ முகாம்',
          summary:
              '12 வயதுக்கு மேற்பட்ட அனைவருக்கும் இலவச தடுப்பூசி, இரத்த அழுத்தம் மற்றும் சர்க்கரை பரிசோதனை.',
          body:
              'சமூக மருத்துவமனையின் செவிலியர்கள் இந்த சனிக்கிழமை இலவச பருவகால காய்ச்சல் தடுப்பூசி மற்றும் உடல்நலப் பரிசோதனைகளை வழங்குவர். தமிழ், இந்தி, ஸ்பானிஷ், அரபு மொழிபெயர்ப்பாளர்கள் பதிவு மேசையில் இருப்பர்.',
          actionNeeded: 'புகைப்பட அடையாள அட்டை கொண்டு வரவும். முன்பதிவு தேவையில்லை.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'निःशुल्क फ्लू टीकाकरण और स्वास्थ्य जाँच शिविर',
          summary:
              '12+ आयु के सभी निवासियों के लिए निःशुल्क फ्लू टीका, रक्तचाप और शुगर जाँच।',
          body:
              'सामुदायिक क्लिनिक की नर्सें इस शनिवार निःशुल्क फ्लू टीकाकरण और स्वास्थ्य जाँच करेंगी। पंजीकरण डेस्क पर हिंदी, तमिल, स्पेनिश और अरबी अनुवादक उपलब्ध रहेंगे।',
          actionNeeded: 'फोटो पहचान पत्र साथ लाएँ। पूर्व अपॉइंटमेंट की आवश्यकता नहीं।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Jornada gratuita de vacunación y chequeo',
          summary:
              'Vacuna contra la gripe, presión arterial y glucosa sin costo para mayores de 12 años.',
          body:
              'Enfermeras de la clínica comunitaria ofrecerán vacunas y chequeos este sábado. Habrá voluntarios intérpretes en español, tamil, hindi y árabe en la mesa de registro.',
          actionNeeded: 'Lleve una identificación con foto. No requiere cita previa.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Campagne gratuite de vaccination et dépistage',
          summary:
              'Vaccin antigrippal, tension et glycémie gratuits pour tous les résidents dès 12 ans.',
          body:
              'Les infirmières de la clinique proposeront des vaccinations et des dépistages ce samedi. Des interprètes bénévoles seront présents à l’accueil.',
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
              'ستقدم ممرضات العيادة المجتمعية لقاحات مجانية وفحوصات صحية يوم السبت. سيتواجد مترجمون متطوعون في مكتب التسجيل.',
          actionNeeded: 'أحضر بطاقة هوية بصورة. لا حاجة لموعد مسبق.',
        ),
      },
    ),
    CommunityNotice(
      id: 'notice-waste-03',
      category: NoticeCategory.waste,
      urgency: NoticeUrgency.info,
      neighbourhood: 'Market Square',
      issuer: 'City Sanitation Dept',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(hours: 6)),
      originalLanguage: AppLanguage.es,
      effectiveDate: 'Starting Mon, Jan 4',
      timeWindow: '6:30 AM Pickup',
      location: 'All Market Square Lanes',
      contact: 'Sanitation Line: 555-0115',
      acknowledgedCount: 29,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'New Recycling Segregation & Pickup Days',
          summary:
              'Green bins (wet waste) daily; blue bins (dry recycling) now collected Mon, Wed & Fri.',
          body:
              'To reduce landfill waste across Market Square, sanitation crews will collect rinsed plastic, cardboard, and metal in blue bins every Monday, Wednesday, and Friday. Mixed bags will be left behind with a reminder tag.',
          actionNeeded: 'Place bins outside by 6:30 AM. Keep e-waste separate.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'புதிய குப்பை பிரிப்பு மற்றும் சேகரிப்பு நாட்கள்',
          summary:
              'பச்சைத் தொட்டி (ஈரக் குப்பை) தினமும்; நீலத் தொட்டி (மறுசுழற்சி) திங்கள், புதன், வெள்ளி.',
          body:
              'மார்க்கெட் சதுக்கத்தில் குப்பைகளை குறைக்க சுத்தமான பிளாஸ்டிக், அட்டை மற்றும் உலோகங்கள் நீலத் தொட்டியில் திங்கள், புதன், வெள்ளி ஆகிய நாட்களில் சேகரிக்கப்படும்.',
          actionNeeded: 'காலை 6:30 மணிக்குள் தொட்டிகளை வெளியே வைக்கவும்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'नए रीसाइक्लिंग और कचरा संग्रहण दिन',
          summary:
              'हरा डिब्बा (गीला कचरा) रोज़; नीला डिब्बा (सूखा कचरा) सोम, बुध और शुक्र।',
          body:
              'मार्केट स्क्वायर में कचरा कम करने के लिए साफ प्लास्टिक, गत्ता और धातु को हर सोमवार, बुधवार और शुक्रवार नीले डिब्बे में एकत्र किया जाएगा।',
          actionNeeded: 'सुबह 6:30 बजे तक डिब्बे बाहर रखें।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Nuevos días de reciclaje y recolección',
          summary:
              'Contenedor verde (orgánico) diario; contenedor azul (reciclaje) lunes, miércoles y viernes.',
          body:
              'Para reducir los residuos en Market Square, el equipo recogerá plástico limpio, cartón y metal en contenedores azules cada lunes, miércoles y viernes. Las bolsas mezcladas no serán retiradas.',
          actionNeeded: 'Saque los contenedores antes de las 6:30 AM.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Nouveaux jours de tri et collecte',
          summary:
              'Bac vert (organique) quotidien ; bac bleu (recyclage) lundi, mercredi et vendredi.',
          body:
              'Les équipes collecteront plastiques rincés, cartons et métaux dans les bacs bleus trois fois par semaine à Market Square.',
          actionNeeded: 'Sortez les bacs avant 6h30.',
        ),
        AppLanguage.zh: NoticeTranslation(
          title: '新垃圾分类与清运时间表',
          summary: '绿色厨余桶每日清运；蓝色可回收桶每周一、三、五清运。',
          body: '为减少垃圾填埋，市场广场区域将于每周一、三、五回收冲洗干净的塑料、纸板和金属。混合袋将不予清运。',
          actionNeeded: '请在早上 6:30 前将垃圾桶放到门外。',
        ),
        AppLanguage.ar: NoticeTranslation(
          title: 'مواعيد جديدة لفرز وجمع النفايات',
          summary:
              'الحاوية الخضراء يوميًا؛ الحاوية الزرقاء (إعادة التدوير) الإثنين والأربعاء والجمعة.',
          body:
              'لتقليل النفايات في ساحة السوق، سيتم جمع البلاستيك والكرتون والمعادن النظيفة في الحاويات الزرقاء ثلاثة أيام أسبوعيًا.',
          actionNeeded: 'ضع الحاويات في الخارج بحلول الساعة 6:30 صباحًا.',
        ),
      },
    ),
    CommunityNotice(
      id: 'notice-transit-04',
      category: NoticeCategory.transit,
      urgency: NoticeUrgency.important,
      neighbourhood: 'Riverbend',
      issuer: 'Metro Local Transit',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(hours: 9)),
      originalLanguage: AppLanguage.hi,
      effectiveDate: 'Jan 3 – Jan 10',
      timeWindow: 'All Service Hours',
      location: 'Route 14B — Riverbend Bridge',
      contact: 'Transit Desk: 555-0174',
      acknowledgedCount: 33,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'Route 14B Bus Stop Temporarily Relocated',
          summary:
              'Bridge resurfacing work shifts the Riverbend East stop 150m north to Maple Corner.',
          body:
              'During road resurfacing on Riverbend Bridge, buses on Route 14B will stop at the temporary shelter near Maple Corner Pharmacy. Expect 5–8 minutes of extra travel time during peak morning hours.',
          actionNeeded: 'Use the Maple Corner temporary stop for one week.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'வழித்தடம் 14B பேருந்து நிறுத்தம் தற்காலிக மாற்றம்',
          summary:
              'பாலம் சீரமைப்பு காரணமாக நிறுத்தம் 150மீ வடக்கே மேப்பிள் கார்னருக்கு மாற்றப்பட்டுள்ளது.',
          body:
              'ரிவர்பெண்ட் பாலப் பணிகளால் வழித்தடம் 14B பேருந்துகள் மேப்பிள் கார்னர் மருந்தகம் அருகே உள்ள தற்காலிக நிறுத்தத்தில் நிற்கும். காலை நேரங்களில் 5–8 நிமிட தாமதம் ஏற்படலாம்.',
          actionNeeded: 'ஒரு வாரத்திற்கு மேப்பிள் கார்னர் நிறுத்தத்தை பயன்படுத்தவும்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'रूट 14B बस स्टॉप अस्थायी रूप से स्थानांतरित',
          summary:
              'पुल मरम्मत कार्य के कारण रिवरबेंड ईस्ट स्टॉप 150 मीटर उत्तर मेपल कॉर्नर पर शिफ्ट।',
          body:
              'रिवरबेंड पुल की सड़क मरम्मत के दौरान रूट 14B की बसें मेपल कॉर्नर फार्मेसी के पास अस्थायी शेल्टर पर रुकेंगी। सुबह के व्यस्त समय में 5–8 मिनट अतिरिक्त लग सकते हैं।',
          actionNeeded: 'एक सप्ताह तक मेपल कॉर्नर अस्थायी स्टॉप का उपयोग करें।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Parada del autobús 14B reubicada temporalmente',
          summary:
              'Por obras en el puente, la parada se mueve 150 m al norte hacia Maple Corner.',
          body:
              'Durante la repavimentación del puente Riverbend, la ruta 14B parará junto a la farmacia Maple Corner. Prevea de 5 a 8 minutos adicionales en horas pico.',
          actionNeeded: 'Use la parada temporal en Maple Corner durante una semana.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Arrêt de bus 14B temporairement déplacé',
          summary:
              'Travaux sur le pont : arrêt déplacé 150 m au nord à Maple Corner.',
          body:
              'Pendant les travaux sur le pont de Riverbend, la ligne 14B s’arrêtera devant la pharmacie Maple Corner. Prévoyez 5 à 8 minutes supplémentaires.',
          actionNeeded: 'Utilisez l’arrêt temporaire Maple Corner pendant une semaine.',
        ),
        AppLanguage.zh: NoticeTranslation(
          title: '14B 路公交站临时迁移',
          summary: '因桥梁路面维护，河湾东站北移 150 米至枫树角。',
          body: '施工期间 14B 路公交车将停靠在枫树角药房旁的临时站台，早高峰可能延长 5–8 分钟。',
          actionNeeded: '未来一周请前往枫树角临时站台候车。',
        ),
        AppLanguage.ar: NoticeTranslation(
          title: 'نقل مؤقت لمحطة حافلة رقم 14B',
          summary:
              'بسبب أعمال رصف الجسر، تم نقل المحطة 150 مترًا شمالًا إلى مابل كورنر.',
          body:
              'ستتوقف حافلات المسار 14B مؤقتًا قرب صيدلية مابل كورنر لمدة أسبوع مع احتمال تأخير 5–8 دقائق في ساعات الذروة.',
          actionNeeded: 'استخدم المحطة المؤقتة في مابل كورنر لمدة أسبوع.',
        ),
      },
    ),
    CommunityNotice(
      id: 'notice-safety-05',
      category: NoticeCategory.safety,
      urgency: NoticeUrgency.info,
      neighbourhood: 'Green Park',
      issuer: 'Green Park Residents Assoc.',
      isVerifiedIssuer: true,
      postedAt: now.subtract(const Duration(days: 1)),
      originalLanguage: AppLanguage.en,
      effectiveDate: 'Tue, Jan 5',
      timeWindow: '6:00 PM – 8:00 PM',
      location: 'West & South Perimeter Lanes',
      contact: 'RWA Office: 555-0131',
      acknowledgedCount: 22,
      translations: const {
        AppLanguage.en: NoticeTranslation(
          title: 'LED Streetlight Upgrade on Evening Walk Path',
          summary:
              'Old lamps along the south loop will be upgraded to brighter solar LED fixtures.',
          body:
              'Electrical technicians will replace 18 aging streetlamps along the Green Park evening walking path to improve nighttime visibility for seniors and children. Some sections may be briefly dimmed during testing.',
          actionNeeded: 'Use the lit central path if walking after 6:00 PM on Tuesday.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'நடைபாதையில் புதிய LED தெருவிளக்கு மேம்பாடு',
          summary:
              'தெற்கு நடைபாதையில் பழைய விளக்குகளுக்கு பதிலாக சூரிய சக்தி LED விளக்குகள் பொருத்தப்படும்.',
          body:
              'முதியவர்கள் மற்றும் குழந்தைகளின் பாதுகாப்பிற்காக 18 பழைய தெருவிளக்குகள் மாற்றப்படும். சோதனையின்போது சில பகுதிகள் சிறிது நேரம் மங்கலாக இருக்கலாம்.',
          actionNeeded: 'செவ்வாய் மாலை 6:00 மணிக்குப் பிறகு மைய பாதையை பயன்படுத்தவும்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'वॉकिंग पाथ पर नई LED स्ट्रीटलाइट लगाने का कार्य',
          summary:
              'दक्षिणी पथ के पुराने लैंप सोलर LED लाइटों से बदले जाएँगे।',
          body:
              'वरिष्ठ नागरिकों और बच्चों की सुरक्षा के लिए 18 पुरानी स्ट्रीटलाइटें बदली जाएँगी। जाँच के दौरान कुछ हिस्सों में रोशनी कुछ समय के लिए कम हो सकती है।',
          actionNeeded: 'मंगलवार शाम 6:00 बजे के बाद बीच वाले रास्ते का उपयोग करें।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Actualización de luminarias LED en el paseo',
          summary:
              'Las farolas antiguas del tramo sur se cambiarán por luces LED solares más brillantes.',
          body:
              'Técnicos reemplazarán 18 lámparas antiguas para mejorar la visibilidad nocturna de adultos mayores y niños.',
          actionNeeded: 'Use el sendero central iluminado el martes después de las 6:00 PM.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Installation d’éclairage LED sur la promenade',
          summary:
              'Les anciens lampadaires du circuit sud seront remplacés par des LED solaires.',
          body:
              '18 lampadaires seront remplacés pour améliorer la sécurité nocturne des seniors et des enfants.',
          actionNeeded: 'Empruntez l’allée centrale mardi après 18h00.',
        ),
        AppLanguage.zh: NoticeTranslation(
          title: '步道太阳能 LED 路灯升级',
          summary: '南侧晚间步道的旧路灯将更换为更亮的太阳能 LED 灯具。',
          body: '技术人员将更换 18 盏旧路灯，提升夜间照明与安全性。测试期间部分路段可能短暂调暗。',
          actionNeeded: '周二晚 6:00 后请走照明充足的中央步道。',
        ),
        AppLanguage.ar: NoticeTranslation(
          title: 'تحديث إنارة الشوارع بمصابيح LED',
          summary:
              'سيتم استبدال المصابيح القديمة في المسار الجنوبي بمصابيح شمسية أكثر سطوعًا.',
          body:
              'سيستبدل الفنيون 18 عمود إنارة لتحسين الرؤية الليلية لكبار السن والأطفال.',
          actionNeeded: 'استخدم المسار الأوسط المضاء مساء الثلاثاء بعد 6:00.',
        ),
      },
    ),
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
              'Celebrate our diverse neighbourhood! Exchange novels, children’s picture books, or cookbooks in English, Tamil, Hindi, Spanish, French, Chinese, or Arabic. Live storytelling sessions for ages 4–9 start at 11:30 AM.',
          actionNeeded: 'RSVP optional. Drop off extra books before Saturday.',
        ),
        AppLanguage.ta: NoticeTranslation(
          title: 'பலமொழி புத்தகப் பரிமாற்றம் மற்றும் தேநீர் காலை',
          summary:
              'எந்த மொழியிலும் 3 புத்தகங்கள் கொண்டு வந்து மாற்றலாம். தேநீர் மற்றும் குழந்தைகளுக்கான கதை நேரம்!',
          body:
              'தமிழ், ஆங்கிலம், இந்தி, ஸ்பானிஷ், பிரெஞ்சு, சீனம், அரபு ஆகிய மொழிகளில் புத்தகங்களை பரிமாறிக்கொள்ளலாம். 4–9 வயது குழந்தைகளுக்கான கதை சொல்லும் அமர்வு காலை 11:30 மணிக்கு தொடங்கும்.',
          actionNeeded: 'முன்பதிவு விருப்பத்தேர்வு. கூடுதல் புத்தகங்களை சனிக்கிழமைக்குள் வழங்கலாம்.',
        ),
        AppLanguage.hi: NoticeTranslation(
          title: 'बहुभाषी पुस्तक विनिमय और चाय सुबह',
          summary:
              'किसी भी भाषा की 3 किताबें लाएँ और बदलें। गरम चाय और बच्चों की कहानी सत्र शामिल!',
          body:
              'अपने बहुसांस्कृतिक समुदाय का जश्न मनाएँ! हिंदी, तमिल, अंग्रेज़ी, स्पेनिश, फ्रेंच, चीनी और अरबी में किताबें बदलें। सुबह 11:30 बजे बच्चों के लिए कहानी सत्र होगा।',
          actionNeeded: 'पंजीकरण वैकल्पिक है। अतिरिक्त किताबें शनिवार से पहले दे सकते हैं।',
        ),
        AppLanguage.es: NoticeTranslation(
          title: 'Intercambio multilingüe de libros y té',
          summary:
              'Traiga hasta 3 libros en cualquier idioma para intercambiar. Incluye té y cuentos.',
          body:
              'Intercambie novelas, cuentos infantiles o recetarios en varios idiomas. Habrá lectura de cuentos para niños de 4 a 9 años a las 11:30 AM.',
          actionNeeded: 'Confirmación opcional. Puede donar libros hasta el sábado.',
        ),
        AppLanguage.fr: NoticeTranslation(
          title: 'Échange de livres multilingue et thé',
          summary:
              'Apportez jusqu’à 3 livres dans n’importe quelle langue. Thé chaud et contes inclus.',
          body:
              'Échangez romans, albums jeunesse et livres de cuisine en plusieurs langues. Séance de contes à 11h30 pour les 4–9 ans.',
          actionNeeded: 'Inscription facultative.',
        ),
        AppLanguage.zh: NoticeTranslation(
          title: '多语种换书与冬日茶会',
          summary: '携带最多 3 本任意语言书籍参与交换，现场提供热茶和儿童故事时间。',
          body: '欢迎用英语、泰米尔语、印地语、西班牙语、法语、中文或阿拉伯语书籍进行交换，上午 11:30 为儿童绘本共读。',
          actionNeeded: '无需强制报名，多余书籍可于周六前送至活动亭。',
        ),
        AppLanguage.ar: NoticeTranslation(
          title: 'تبادل كتب متعدد اللغات وصباح شاي دافئ',
          summary:
              'أحضر حتى 3 كتب بأي لغة لتبادلها. يشمل الشاي الساخن وقصص للأطفال.',
          body:
              'احتفل بتنوع حينا! تبادل الروايات وكتب الأطفال وكتب الطبخ بسبع لغات. تبدأ جلسة الحكايات للأطفال في 11:30 صباحًا.',
          actionNeeded: 'الحجز اختياري.',
        ),
      },
    ),
  ];
}
