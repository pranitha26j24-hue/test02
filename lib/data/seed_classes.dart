import '../models/app_language.dart';
import '../models/community_class.dart';

List<CommunityClass> buildSeedClasses() {
  return const [
    CommunityClass(
      id: 'class-eng-01',
      category: ClassCategory.language,
      neighbourhood: 'Green Park',
      instructor: 'Meera Sundaram',
      instructorRole: 'Retired ESL Teacher',
      isVerifiedHost: true,
      scheduleDay: 'Tue & Thu',
      scheduleTime: '5:30 PM',
      duration: '75 min',
      venue: 'Green Park Library Room 2',
      capacity: 18,
      enrolledCount: 13,
      feeLabel: 'Free',
      teachingLanguages: [AppLanguage.en, AppLanguage.ta, AppLanguage.hi],
      level: 'Beginner Friendly',
      accessibilityTags: ['Wheelchair Accessible', 'Handouts Included', 'Beginner Friendly'],
      whatToBring: ['Small notebook & pen', 'Water bottle'],
      translations: {
        AppLanguage.en: ClassTranslation(
          title: 'Everyday Conversational English',
          subtitle: 'Practice clinic visits, banking, school talks & shopping with confidence.',
          description:
              'A warm, judgement-free speaking circle focused on real neighbourhood conversations. We role-play everyday scenarios like talking to doctors, teachers, and bus drivers using picture cards and bilingual glossaries.',
        ),
        AppLanguage.ta: ClassTranslation(
          title: 'அன்றாட பேச்சு ஆங்கிலம்',
          subtitle: 'மருத்துவமனை, வங்கி, பள்ளி உரையாடல்களை நம்பிக்கையுடன் பயிற்சி செய்யுங்கள்.',
          description:
              'உண்மையான அன்றாட உரையாடல்களில் கவனம் செலுத்தும் நட்பான பயிற்சி வகுப்பு. படம் மற்றும் இருமொழி சொற்களின் உதவியுடன் எளிதாகப் பேசக் கற்றுக்கொள்ளலாம்.',
        ),
        AppLanguage.hi: ClassTranslation(
          title: 'रोज़मर्रा की बोलचाल अंग्रेज़ी',
          subtitle: 'क्लिनिक, बैंक, स्कूल और बाज़ार की बातचीत आत्मविश्वास से सीखें।',
          description:
              'यह एक सहज बोलचाल अभ्यास समूह है जहाँ हम रोज़ के वास्तविक परिदृश्यों का अभ्यास करते हैं।',
        ),
        AppLanguage.es: ClassTranslation(
          title: 'Inglés conversacional cotidiano',
          subtitle: 'Practica visitas médicas, banco, escuela y compras con confianza.',
          description:
              'Un círculo amigable centrado en conversaciones reales del vecindario con tarjetas ilustradas y glosarios bilingües.',
        ),
        AppLanguage.fr: ClassTranslation(
          title: 'Anglais de conversation quotidienne',
          subtitle: 'Pratiquez les visites médicales, la banque et l’école avec assurance.',
          description:
              'Un atelier bienveillant centré sur les situations réelles du quotidien avec fiches bilingues.',
        ),
        AppLanguage.zh: ClassTranslation(
          title: '日常英语口语交流',
          subtitle: '自信练习就医、银行、学校沟通和日常购物对话。',
          description: '轻松友好的口语练习小组，通过场景角色扮演和双语词汇卡快速上手。',
        ),
        AppLanguage.ar: ClassTranslation(
          title: 'محادثة إنجليزية للحياة اليومية',
          subtitle: 'تدرّب بثقة على زيارات العيادة والبنك والمدرسة والتسوق.',
          description: 'حلقة محادثة ودية تركز على المواقف اليومية باستخدام بطاقات مصورة ومسارد ثنائية اللغة.',
        ),
      },
    ),
    CommunityClass(
      id: 'class-digital-02',
      category: ClassCategory.digital,
      neighbourhood: 'Oakwood East',
      instructor: 'David Alvarez',
      instructorRole: 'Neighbourhood Tech Volunteer',
      isVerifiedHost: true,
      scheduleDay: 'Saturday',
      scheduleTime: '10:30 AM',
      duration: '90 min',
      venue: 'Oakwood Community Lab',
      capacity: 15,
      enrolledCount: 15,
      feeLabel: 'Free',
      teachingLanguages: [AppLanguage.en, AppLanguage.es],
      level: 'Seniors & Beginners',
      accessibilityTags: ['Wheelchair Accessible', 'Large Print Guide', '1-on-1 Helpers'],
      whatToBring: ['Your smartphone & charger', 'Reading glasses if needed'],
      translations: {
        AppLanguage.en: ClassTranslation(
          title: 'Smartphone Safety & Scam Protection',
          subtitle: 'Master UPI/digital bills, WhatsApp privacy & spotting fake alert SMS.',
          description:
              'Hands-on guidance designed for seniors and first-time smartphone users. Learn how to adjust font sizes, translate notices on your phone, block scam callers, and pay utility bills safely.',
        ),
        AppLanguage.ta: ClassTranslation(
          title: 'ஸ்மார்ட்போன் பாதுகாப்பு மற்றும் மோசடி தடுப்பு',
          subtitle: 'ஆன்லைன் கட்டணம், வாட்ஸ்அப் பாதுகாப்பு மற்றும் போலி குறுஞ்செய்திகளை கண்டறியுங்கள்.',
          description:
              'மூத்த குடிமக்கள் மற்றும் புதிய பயனர்களுக்காக வடிவமைக்கப்பட்ட நேரடி பயிற்சி வகுப்பு.',
        ),
        AppLanguage.hi: ClassTranslation(
          title: 'स्मार्टफोन सुरक्षा और ठगी से बचाव',
          subtitle: 'डिजिटल बिल, व्हाट्सएप प्राइवेसी और नकली संदेशों की पहचान सीखें।',
          description:
              'वरिष्ठ नागरिकों और नए उपयोगकर्ताओं के लिए व्यावहारिक प्रशिक्षण कक्षा।',
        ),
        AppLanguage.es: ClassTranslation(
          title: 'Seguridad móvil y protección ante estafas',
          subtitle: 'Domina pagos digitales, privacidad y cómo detectar mensajes falsos.',
          description:
              'Sesión práctica para adultos mayores y principiantes. Aprende a bloquear llamadas sospechosas y traducir avisos en tu teléfono.',
        ),
        AppLanguage.fr: ClassTranslation(
          title: 'Sécurité smartphone et anti-arnaques',
          subtitle: 'Maîtrisez les factures en ligne et la détection de SMS frauduleux.',
          description:
              'Atelier pratique pour seniors et débutants avec aide individuelle.',
        ),
        AppLanguage.zh: ClassTranslation(
          title: '智能手机安全与防诈骗',
          subtitle: '掌握账单缴费、隐私设置与识别虚假短信技巧。',
          description: '专为长辈和智能手机初学者设计的实操课程，现场提供一对一志愿者协助。',
        ),
        AppLanguage.ar: ClassTranslation(
          title: 'أمان الهاتف الذكي والحماية من الاحتيال',
          subtitle: 'تعلّم دفع الفواتير بأمان واكتشاف الرسائل المضللة.',
          description: 'ورشة عملية لكبار السن والمبتدئين مع مساعدة فردية.',
        ),
      },
    ),
    CommunityClass(
      id: 'class-yoga-03',
      category: ClassCategory.wellness,
      neighbourhood: 'Riverbend',
      instructor: 'Ananya Kulkarni',
      instructorRole: 'Certified Yoga Instructor',
      isVerifiedHost: true,
      scheduleDay: 'Mon, Wed & Fri',
      scheduleTime: '7:00 AM',
      duration: '60 min',
      venue: 'Riverbend Pavilion Lawn',
      capacity: 25,
      enrolledCount: 19,
      feeLabel: 'Free',
      teachingLanguages: [AppLanguage.en, AppLanguage.hi],
      level: 'All Levels',
      accessibilityTags: ['Chair Option Available', 'Outdoor Shade', 'Beginner Friendly'],
      whatToBring: ['Yoga mat or towel', 'Water bottle'],
      translations: {
        AppLanguage.en: ClassTranslation(
          title: 'Morning Gentle Yoga & Breathwork',
          subtitle: 'Joint-friendly stretching and calming breathing exercises under the trees.',
          description:
              'Start your morning feeling grounded and energized. Includes gentle neck/back mobility, balance work, and guided pranayama. Chairs are provided for anyone preferring seated yoga.',
        ),
        AppLanguage.ta: ClassTranslation(
          title: 'காலை மென்மையான யோகா மற்றும் மூச்சுப்பயிற்சி',
          subtitle: 'மரங்களின் நிழலில் மூட்டுகளுக்கு இதமான பயிற்சிகள் மற்றும் அமைதியான மூச்சுப்பயிற்சி.',
          description:
              'நாற்காலி யோகா வசதியும் உள்ளது. அனைத்து வயதினருக்கும் ஏற்றது.',
        ),
        AppLanguage.hi: ClassTranslation(
          title: 'प्रातःकालीन सरल योग और प्राणायाम',
          subtitle: 'पेड़ों की छाया में जोड़ों के लिए आरामदायक स्ट्रेचिंग और शांत श्वास अभ्यास।',
          description:
              'सुबह की शुरुआत ऊर्जा के साथ करें। बैठे योग के लिए कुर्सियों की व्यवस्था भी उपलब्ध है।',
        ),
        AppLanguage.es: ClassTranslation(
          title: 'Yoga suave y respiración matutina',
          subtitle: 'Estiramientos amables y ejercicios de respiración al aire libre.',
          description:
              'Comienza tu mañana con energía. Hay sillas disponibles para yoga sentado.',
        ),
        AppLanguage.fr: ClassTranslation(
          title: 'Yoga doux et respiration du matin',
          subtitle: 'Étirements en douceur et exercices de respiration sous les arbres.',
          description: 'Chaises disponibles pour la pratique assise. Tous niveaux.',
        ),
        AppLanguage.zh: ClassTranslation(
          title: '晨间舒缓瑜伽与呼吸练习',
          subtitle: '在树荫下进行柔和伸展与放松呼吸训练。',
          description: '适合所有年龄段，同时提供座椅瑜伽选项。',
        ),
        AppLanguage.ar: ClassTranslation(
          title: 'يوغا صباحية لطيفة وتمارين تنفس',
          subtitle: 'تمارين إطالة مريحة وتنفس هادئ في الهواء الطلق.',
          description: 'تتوفر كراسٍ لمن يفضل ممارسة اليوغا جالسًا. مناسب لجميع المستويات.',
        ),
      },
    ),
    CommunityClass(
      id: 'class-cook-04',
      category: ClassCategory.cooking,
      neighbourhood: 'Market Square',
      instructor: 'Nadia Haddad',
      instructorRole: 'Home Chef & Baker',
      isVerifiedHost: true,
      scheduleDay: 'Sunday',
      scheduleTime: '2:00 PM',
      duration: '120 min',
      venue: 'Market Square Teaching Kitchen',
      capacity: 12,
      enrolledCount: 9,
      feeLabel: '\$5 ingredients',
      teachingLanguages: [AppLanguage.en, AppLanguage.ar, AppLanguage.fr],
      level: 'All Levels',
      accessibilityTags: ['Ingredients Included', 'Vegetarian Options', 'Take-Home Meal'],
      whatToBring: ['Apron', 'Small food container for leftovers'],
      translations: {
        AppLanguage.en: ClassTranslation(
          title: 'Budget-Friendly Mediterranean Kitchen',
          subtitle: 'Cook warm flatbreads, lentil soup & spiced dips using pantry staples.',
          description:
              'Learn three comforting, high-protein family meals under \$3 per serving. Printed recipe cards are available in all 7 NotiLingo languages to take home!',
        ),
        AppLanguage.ta: ClassTranslation(
          title: 'சிக்கனமான மத்தியதரைக் கடல் சமையல்',
          subtitle: 'வீட்டுப் பொருட்களைக் கொண்டு ரொட்டி, பருப்பு சூப் மற்றும் சட்னி சமைக்கக் கற்றுக்கொள்ளுங்கள்.',
          description:
              'அனைத்து 7 மொழிகளிலும் அச்சிடப்பட்ட சமையல் குறிப்புகள் வழங்கப்படும்.',
        ),
        AppLanguage.hi: ClassTranslation(
          title: 'किफायती भूमध्यसागरीय रसोई',
          subtitle: 'घर की सामग्री से फ्लैटब्रेड, दाल सूप और डिप बनाना सीखें।',
          description: 'सभी 7 भाषाओं में रेसिपी कार्ड घर ले जाने के लिए उपलब्ध हैं।',
        ),
        AppLanguage.es: ClassTranslation(
          title: 'Cocina mediterránea económica',
          subtitle: 'Prepara pan plano, sopa de lentejas y salsas con ingredientes básicos.',
          description: 'Incluye tarjetas de recetas traducidas a 7 idiomas.',
        ),
        AppLanguage.fr: ClassTranslation(
          title: 'Cuisine méditerranéenne petit budget',
          subtitle: 'Préparez pains plats, soupe de lentilles et dips faciles.',
          description: 'Fiches recettes disponibles dans les 7 langues NotiLingo.',
        ),
        AppLanguage.zh: ClassTranslation(
          title: '实惠地中海家常料理',
          subtitle: '用常见食材制作烤饼、扁豆汤和特色蘸酱。',
          description: '现场提供 7 种语言的食谱卡片可带回家。',
        ),
        AppLanguage.ar: ClassTranslation(
          title: 'مطبخ متوسطي اقتصادي',
          subtitle: 'اطبخ الخبز الطازج وحساء العدس والمقبلات بمكونات بسيطة.',
          description: 'تتوفر بطاقات وصفات مطبوعة بجميع اللغات السبع.',
        ),
      },
    ),
    CommunityClass(
      id: 'class-craft-05',
      category: ClassCategory.crafts,
      neighbourhood: 'Market Square',
      instructor: 'Lin Wei',
      instructorRole: 'Textile Artist',
      isVerifiedHost: false,
      scheduleDay: 'Wednesday',
      scheduleTime: '4:00 PM',
      duration: '90 min',
      venue: 'Maker Shed, Market Square',
      capacity: 14,
      enrolledCount: 8,
      feeLabel: 'Free',
      teachingLanguages: [AppLanguage.en, AppLanguage.zh],
      level: 'Beginner Friendly',
      accessibilityTags: ['Materials Provided', 'Family Friendly', 'Relaxed Pace'],
      whatToBring: ['Optional: an item of clothing that needs mending'],
      translations: {
        AppLanguage.en: ClassTranslation(
          title: 'Visible Mending & Upcycling Workshop',
          subtitle: 'Turn torn jeans and shirts into creative stitched keepsakes.',
          description:
              'Save money and reduce textile waste! Learn simple sashiko-inspired stitches, button repairs, and fabric patching. Needles, thread, and colourful scrap fabrics are all provided.',
        ),
        AppLanguage.ta: ClassTranslation(
          title: 'ஆடை பழுதுபார்ப்பு மற்றும் மறுசுழற்சி பட்டறை',
          subtitle: 'கிழிந்த ஆடைகளை அழகான தையல் கலைப் பொருட்களாக மாற்றுங்கள்.',
          description: 'ஊசி, நூல் மற்றும் வண்ணத் துணிகள் இலவசமாக வழங்கப்படும்.',
        ),
        AppLanguage.hi: ClassTranslation(
          title: 'कपड़ा मरम्मत और अपसाइक्लिंग कार्यशाला',
          subtitle: 'फटे कपड़ों को सुंदर कढ़ाई से नया रूप दें।',
          description: 'सुई, धागा और कपड़े के टुकड़े कार्यशाला में उपलब्ध रहेंगे।',
        ),
        AppLanguage.es: ClassTranslation(
          title: 'Taller de zurcido visible y reciclaje textil',
          subtitle: 'Repara y transforma prendas con puntadas creativas.',
          description: 'Se incluyen agujas, hilos y retazos de tela.',
        ),
        AppLanguage.fr: ClassTranslation(
          title: 'Atelier de raccommodage créatif',
          subtitle: 'Transformez vos vêtements abîmés avec des points décoratifs.',
          description: 'Aiguilles, fils et tissus fournis sur place.',
        ),
        AppLanguage.zh: ClassTranslation(
          title: '创意织补与旧衣改造工坊',
          subtitle: '用简单针法修补旧衣，环保又充满乐趣。',
          description: '免费提供针线与彩色布料碎块，零基础轻松参加。',
        ),
        AppLanguage.ar: ClassTranslation(
          title: 'ورشة الإصلاح الإبداعي وإعادة تدوير الملابس',
          subtitle: 'حوّل الملابس الممزقة إلى قطع فنية بغرز بسيطة.',
          description: 'تتوفر الإبر والخيوط وقصاصات القماش مجانًا.',
        ),
      },
    ),
    CommunityClass(
      id: 'class-youth-06',
      category: ClassCategory.youth,
      neighbourhood: 'Green Park',
      instructor: 'Priya Menon',
      instructorRole: 'STEM Educator',
      isVerifiedHost: true,
      scheduleDay: 'Saturday',
      scheduleTime: '3:00 PM',
      duration: '75 min',
      venue: 'Green Park Activity Room',
      capacity: 16,
      enrolledCount: 11,
      feeLabel: 'Free',
      teachingLanguages: [AppLanguage.en, AppLanguage.ta],
      level: 'Ages 8–13',
      accessibilityTags: ['Materials Included', 'Parent Seating', 'Bilingual Support'],
      whatToBring: ['Curiosity & water bottle'],
      translations: {
        AppLanguage.en: ClassTranslation(
          title: 'Junior Robotics & Solar Toy Lab',
          subtitle: 'Build a tiny moving solar bug while learning clean energy basics.',
          description:
              'Kids work in friendly pairs to assemble a snap-together mini solar robot they can take home. No coding experience needed — just curiosity and teamwork!',
        ),
        AppLanguage.ta: ClassTranslation(
          title: 'சிறுவர் ரோபாட்டிக்ஸ் மற்றும் சூரிய சக்தி ஆய்வகம்',
          subtitle: 'பசுமை ஆற்றலை கற்றுக்கொண்டு சிறிய சூரிய சக்தி பொம்மையை உருவாக்குங்கள்.',
          description: 'குழந்தைகள் தாங்களே உருவாக்கிய பொம்மையை வீட்டிற்கு எடுத்துச் செல்லலாம்.',
        ),
        AppLanguage.hi: ClassTranslation(
          title: 'जूनियर रोबोटिक्स और सोलर टॉय लैब',
          subtitle: 'स्वच्छ ऊर्जा सीखें और अपना छोटा सोलर रोबोट बनाएँ।',
          description: 'बच्चे बिना किसी कोडिंग अनुभव के मज़ेदार प्रोजेक्ट बनाएँगे।',
        ),
        AppLanguage.es: ClassTranslation(
          title: 'Robótica juvenil y laboratorio solar',
          subtitle: 'Construye un pequeño insecto solar y aprende sobre energía limpia.',
          description: 'Sin experiencia previa. Todos los materiales están incluidos.',
        ),
        AppLanguage.fr: ClassTranslation(
          title: 'Labo robotique junior et jouets solaires',
          subtitle: 'Construisez un petit robot solaire et découvrez l’énergie propre.',
          description: 'Matériel fourni, aucune expérience requise.',
        ),
        AppLanguage.zh: ClassTranslation(
          title: '少儿机器人与太阳能玩具实验室',
          subtitle: '亲手组装迷你太阳能小虫，探索清洁能源奥秘。',
          description: '无需编程基础，包含全部材料，作品可带回家。',
        ),
        AppLanguage.ar: ClassTranslation(
          title: 'مختبر الروبوتات والألعاب الشمسية للصغار',
          subtitle: 'اصنع حشرة شمسية صغيرة وتعلّم أساسيات الطاقة النظيفة.',
          description: 'جميع الأدوات متوفرة ولا يشترط خبرة مسبقة.',
        ),
      },
    ),
    CommunityClass(
      id: 'class-finance-07',
      category: ClassCategory.finance,
      neighbourhood: 'Oakwood East',
      instructor: 'Samuel Okafor',
      instructorRole: 'Credit Union Advisor',
      isVerifiedHost: true,
      scheduleDay: 'Thursday',
      scheduleTime: '6:30 PM',
      duration: '75 min',
      venue: 'Oakwood Civic Center Hall B',
      capacity: 20,
      enrolledCount: 14,
      feeLabel: 'Free',
      teachingLanguages: [AppLanguage.en, AppLanguage.fr, AppLanguage.es],
      level: 'All Adults',
      accessibilityTags: ['Wheelchair Accessible', 'Worksheets in 7 Langs', 'Q&A Session'],
      whatToBring: ['Notebook (no personal bank info needed)'],
      translations: {
        AppLanguage.en: ClassTranslation(
          title: 'Household Budgeting & Tenant Rights',
          subtitle: 'Practical templates for rent planning, utility rebates & lease basics.',
          description:
              'A clear, practical evening session covering monthly budgeting, understanding electricity/water subsidy forms, and knowing your rights when signing or renewing a rental lease.',
        ),
        AppLanguage.ta: ClassTranslation(
          title: 'குடும்ப வரவு-செலவு மற்றும் வாடகை உரிமைகள்',
          subtitle: 'வாடகை திட்டமிடல், மானிய விண்ணப்பம் மற்றும் ஒப்பந்த விவரங்களை அறியுங்கள்.',
          description: 'மாதாந்திர சேமிப்பு மற்றும் வாடகைதாரர் பாதுகாப்பு குறித்து எளிமையாக விளக்கப்படும்.',
        ),
        AppLanguage.hi: ClassTranslation(
          title: 'घरेलू बजट और किरायेदार अधिकार',
          subtitle: 'किराया योजना, बिजली-पानी सब्सिडी और लीज समझौते की सरल जानकारी।',
          description: 'मासिक बजट बनाने और किरायेदार के अधिकार जानने का व्यावहारिक सत्र।',
        ),
        AppLanguage.es: ClassTranslation(
          title: 'Presupuesto familiar y derechos de inquilinos',
          subtitle: 'Plantillas prácticas para alquiler, subsidios y contratos.',
          description: 'Sesión clara sobre ahorro mensual y renovación de contratos de vivienda.',
        ),
        AppLanguage.fr: ClassTranslation(
          title: 'Budget familial et droits des locataires',
          subtitle: 'Modèles pratiques pour le loyer, les aides et le bail.',
          description: 'Atelier clair sur la gestion mensuelle et les droits locatifs.',
        ),
        AppLanguage.zh: ClassTranslation(
          title: '家庭理财预算与租户权益',
          subtitle: '了解房租规划、水电补贴申请与租房合同要点。',
          description: '实用的晚间讲座，帮助家庭掌握预算模板与合法权益。',
        ),
        AppLanguage.ar: ClassTranslation(
          title: 'ميزانية الأسرة وحقوق المستأجرين',
          subtitle: 'نماذج عملية لتخطيط الإيجار والدعم وفهم عقد السكن.',
          description: 'جلسة واضحة حول الادخار الشهري وحقوق المستأجرين.',
        ),
      },
    ),
  ];
}
