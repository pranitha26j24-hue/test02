import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notilingo/main.dart';
import 'package:notilingo/models/app_language.dart';
import 'package:notilingo/models/community_class.dart';
import 'package:notilingo/models/notice.dart';
import 'package:notilingo/services/storage_service.dart';
import 'package:notilingo/services/translator_service.dart';
import 'package:notilingo/services/voice_service.dart';
import 'package:notilingo/screens/login_screen.dart';
import 'package:notilingo/screens/onboarding_screen.dart';
import 'package:notilingo/screens/signup_screen.dart';
import 'package:notilingo/screens/splash_screen.dart';
import 'package:notilingo/screens/welcome_screen.dart';
import 'package:notilingo/widgets/notilingo_logo.dart';
import 'package:notilingo/state/app_state.dart';

AppState _makeTestState() => AppState(
      storage: StorageService(enableDiskStorage: false),
    );

void main() {
  group('TranslatorService', () {
    const translator = TranslatorService();

    test('detects Tamil, Hindi, Arabic, Chinese, Spanish, and English scripts', () {
      expect(
        translator.detectLanguage('அவசர அறிவிப்பு: மின்சாரம் நிறுத்தப்படும்'),
        AppLanguage.ta,
      );
      expect(
        translator.detectLanguage('मुफ़्त सामुदायिक योग कक्षा'),
        AppLanguage.hi,
      );
      expect(
        translator.detectLanguage('انقطاع مجدول لإمدادات المياه'),
        AppLanguage.ar,
      );
      expect(
        translator.detectLanguage('明天上午暂停供水'),
        AppLanguage.zh,
      );
      expect(
        translator.detectLanguage(
          'Aviso importante: La limpieza de calles será el jueves',
        ),
        AppLanguage.es,
      );
      expect(
        translator.detectLanguage('അടിയന്തര അറിയിപ്പ്: കുടിവെള്ള വിതരണം തടസ്സപ്പെടും'),
        AppLanguage.ml,
      );
      expect(
        translator.detectLanguage('ఉచిత ఆరోగ్య శిబిరం శనివారం'),
        AppLanguage.te,
      );
      expect(
        translator.detectLanguage('ತುರ್ತು ಸೂಚನೆ: ನೀರು ಪೂರೈಕೆ ಸ್ಥಗಿತ'),
        AppLanguage.kn,
      );
      expect(
        translator.detectLanguage('জরুরি বিজ্ঞপ্তি: জল সরবরাহ বন্ধ থাকবে'),
        AppLanguage.bn,
      );
      expect(
        translator.detectLanguage('तात्काळ सूचना: उद्या पाणीपुरवठा बंद आहे'),
        AppLanguage.mr,
      );
      expect(
        translator.detectLanguage('Water supply will stop tomorrow morning.'),
        AppLanguage.en,
      );
    });

    test('translates sample water notice accurately to Tamil and extracts facts', () {
      final result = translator.translate(
        input:
            'Urgent Notice: Drinking water supply will be interrupted tomorrow from 9:00 AM to 4:00 PM in Oakwood East. Helpline: 555-0148.',
        target: AppLanguage.ta,
      );

      expect(result.detectedSource, AppLanguage.en);
      expect(result.qualityLabel, 'Verified Community Match');
      expect(result.translatedText, contains('ஓக்வுட்'));
      expect(result.extractedFacts, contains('Priority: Urgent alert'));
      expect(result.extractedFacts.any((f) => f.contains('555-0148')), isTrue);
    });

    test('provides offline phrase assist for custom civic text', () {
      final result = translator.translate(
        input: 'Free community meeting about water safety tomorrow at 6:00 PM',
        target: AppLanguage.es,
      );

      expect(result.qualityLabel, 'Offline Phrase Assist');
      expect(result.translatedText.toLowerCase(), contains('agua'));
      expect(result.extractedFacts, contains('Cost: Free for residents'));
    });

    test('converts community notice dynamically into Malayalam and Telugu', () {
      final state = _makeTestState();
      final waterNotice = state.findNoticeById('notice-water-01')!;

      final mlVersion = waterNotice.translationFor(AppLanguage.ml);
      expect(mlVersion.body, isNot(waterNotice.originalTranslation.body));
      expect(mlVersion.body, contains('വിവർത്തനം'));

      final teVersion = waterNotice.translationFor(AppLanguage.te);
      expect(teVersion.body, isNot(waterNotice.originalTranslation.body));
      expect(teVersion.body, contains('అనువదించబడిన'));
    });
  });

  group('VoiceService', () {
    test('toggles speaking/paused, cycles speed, and stops cleanly', () {
      final voice = VoiceService();
      voice.toggleSpeak(
        key: 'n1',
        text: 'Water supply will stop tomorrow morning at 9 AM.',
        language: AppLanguage.en,
      );
      expect(voice.isSpeakingFor('n1'), isTrue);
      expect(voice.rateLabel, '1.0×');

      voice.cycleSpeechRate();
      expect(voice.rateLabel, '1.25×');

      voice.toggleSpeak(
        key: 'n1',
        text: 'Water supply will stop tomorrow morning at 9 AM.',
        language: AppLanguage.en,
      );
      expect(voice.isPaused, isTrue);

      voice.stop();
      expect(voice.status, SpeechStatus.idle);
      voice.dispose();
    });
  });

  group('AppState', () {
    test('registers and cancels neighbourhood class while updating seats', () {
      final state = _makeTestState();
      final yoga = state.findClassById('class-yoga-03')!;
      final beforeSeats = yoga.seatsRemaining;

      final reg = state.registerForClass(
        classId: yoga.id,
        attendeeName: 'Asha Kumar',
        contactInfo: '555-0123',
        seats: 2,
        supportLanguage: AppLanguage.hi,
      );

      expect(reg.status, RegistrationStatus.confirmed);
      expect(state.findClassById(yoga.id)!.seatsRemaining, beforeSeats - 2);

      state.cancelRegistration(yoga.id);
      expect(state.registrationFor(yoga.id), isNull);
      expect(state.findClassById(yoga.id)!.seatsRemaining, beforeSeats);
    });

    test('waitlists registration when class is full', () {
      final state = _makeTestState();
      final fullClass = state.findClassById('class-digital-02')!;
      expect(fullClass.isFull, isTrue);

      final reg = state.registerForClass(
        classId: fullClass.id,
        attendeeName: 'Rohan Iyer',
        contactInfo: '555-0188',
        seats: 1,
        supportLanguage: AppLanguage.en,
      );

      expect(reg.status, RegistrationStatus.waitlisted);
      expect(state.waitlistedClassCount, 1);
    });

    test('posts a custom notice with translations for all 7 languages', () {
      final state = _makeTestState();
      final initialCount = state.notices.length;

      final created = state.postNotice(
        title: 'Overhead Tank Cleaning',
        body: 'Water tank cleaning tomorrow morning at 8:00 AM.',
        category: NoticeCategory.government,
        urgency: NoticeUrgency.urgent,
        neighbourhood: 'Green Park',
        sourceLanguage: AppLanguage.en,
        effectiveDate: 'Tomorrow',
        timeWindow: '8:00 AM – 10:00 AM',
        location: 'Block C Terrace',
        contact: '555-0144',
      );

      expect(state.notices.length, initialCount + 1);
      expect(created.translations.length, AppLanguage.values.length);
      expect(state.isRead(created.id), isTrue);
    });

    test('uploads verified admin notice with PDF attachment metadata', () {
      final state = _makeTestState();
      final created = state.postNotice(
        title: 'Ward Water Tank Schedule PDF',
        body: 'Official 3-page PDF circular with tank cleaning dates.',
        category: NoticeCategory.government,
        urgency: NoticeUrgency.important,
        neighbourhood: 'Oakwood East',
        sourceLanguage: AppLanguage.en,
        effectiveDate: 'Jan 5',
        timeWindow: '9:00 AM – 4:00 PM',
        location: 'Ward Office',
        contact: '555-0101',
        isAdminUpload: true,
        attachment: const NoticeAttachment(
          type: NoticeAttachmentType.pdf,
          fileName: 'water_schedule.pdf',
          sizeLabel: '420 KB',
          pageCount: 3,
        ),
      );

      expect(created.isAdminUpload, isTrue);
      expect(created.isVerifiedIssuer, isTrue);
      expect(created.attachment?.type, NoticeAttachmentType.pdf);
      expect(created.attachment?.fileName, 'water_schedule.pdf');
      expect(created.attachment?.pageCount, 3);
    });

    test('organizes notices across all 6 required categories with legacy mapping', () {
      final state = _makeTestState();
      expect(
        NoticeCategory.values.map((c) => c.label).toList(),
        [
          'Education',
          'Health',
          'Employment',
          'Events',
          'Government Announcements',
          'Community Activities',
        ],
      );
      for (final cat in NoticeCategory.values) {
        expect(state.countNoticesByCategory(cat), greaterThanOrEqualTo(1));
      }
      expect(NoticeCategory.fromName('utilities'), NoticeCategory.government);
      expect(NoticeCategory.fromName('safety'), NoticeCategory.community);
    });
  });

  group('NotiLingo Widget Flows', () {
    testWidgets('renders Notices feed and switches tabs cleanly', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: false),
      );
      await tester.pumpAndSettle();

      expect(find.byType(NotiLingoLogoMark), findsWidgets);
      expect(find.byType(NotiLingoWordmark), findsWidgets);
      expect(find.text('Quick Access'), findsOneWidget);
      expect(find.text('Announcements'), findsOneWidget);
      expect(find.text('Upcoming Classes'), findsOneWidget);
      expect(find.text('Scheduled Water Supply Interruption'), findsWidgets);

      // Navigate to Notices tab
      await tester.tap(find.text('Notices'));
      await tester.pumpAndSettle();
      expect(find.text('Post Notice'), findsOneWidget);

      // Navigate to Classes tab
      await tester.tap(find.text('Classes'));
      await tester.pumpAndSettle();
      expect(find.text('Neighbourhood Classes'), findsOneWidget);
      expect(find.text('Everyday Conversational English'), findsOneWidget);

      // Navigate to Translate tab
      await tester.tap(find.text('Translate'));
      await tester.pumpAndSettle();
      expect(find.text('Instant Translator'), findsOneWidget);

      // Tap sample prompt and verify output appears
      await tester.tap(find.text('Water Cut'));
      await tester.pumpAndSettle();
      expect(find.text('Verified Community Match'), findsOneWidget);

      // Navigate to Profile tab
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('My NotiLingo'), findsOneWidget);
      expect(find.text('Pranitha Rao'), findsOneWidget);
    });

    testWidgets('switches reading language live on Notices screen', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: false),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Español'));
      await tester.pumpAndSettle();

      expect(find.text('Interrupción programada del agua'), findsWidgets);
    });

    testWidgets('language picker groups regional languages and filters via search', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: false),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();

      expect(find.text('ENGLISH & REGIONAL LANGUAGES'), findsOneWidget);
      expect(find.text('മലയാളം'), findsOneWidget);
      expect(find.text('తెలుగు'), findsOneWidget);
      expect(find.text('ಕನ್ನಡ'), findsOneWidget);
      expect(find.text('বাংলা'), findsOneWidget);
      expect(find.text('मराठी'), findsOneWidget);

      await tester.tap(find.text('മലയാളം'));
      await tester.pumpAndSettle();
      expect(state.preferredLanguage, AppLanguage.ml);
    });

    testWidgets('opens notice detail and toggles Compare view', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: false),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Scheduled Water Supply Interruption').first);
      await tester.pumpAndSettle();

      expect(find.text('Notice Details'), findsOneWidget);
      await tester.tap(find.text('Compare'));
      await tester.pumpAndSettle();

      expect(find.text('Key Notice Facts'), findsOneWidget);
      expect(find.text('Water Helpline: 555-0148'), findsOneWidget);
    });

    testWidgets('supports dark mode toggle in Profile', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: false),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(find.text('Dark'), 200);
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      expect(state.profile.themeMode, ThemeMode.dark);
    });

    testWidgets('uses NavigationRail on wide tablet viewport', (tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: false),
      );
      await tester.pumpAndSettle();

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
    });

    testWidgets('opens interactive welcome tour and switches slides', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(
          state: state,
          showSplash: false,
          showWelcome: false,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('App tour & tips'));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.text('COMMUNITY NOTICES'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('LOCAL CLASSES'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Start Exploring'), findsOneWidget);
    });

    testWidgets('renders animated SplashScreen and transitions to WelcomeScreen', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(NotiLingoApp(state: state));
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(NotiLingoLogoMark), findsOneWidget);
      expect(find.text('COMMUNITY NOTICES • LOCAL CLASSES'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 2600));
      await tester.pumpAndSettle();
      expect(find.byType(WelcomeScreen), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
      expect(find.text('Login'), findsOneWidget);
    });

    testWidgets('WelcomeScreen opens LoginScreen, tests Forgot Password, and logs in', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: true),
      );
      await tester.pumpAndSettle();

      expect(find.text('Understand every notice.\nJoin every class.'), findsOneWidget);

      // Open full-page LoginScreen
      await tester.ensureVisible(find.text('Login'));
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text('Forgot Password?'), findsOneWidget);

      // Test Forgot Password flow
      await tester.tap(find.text('Forgot Password?'));
      await tester.pumpAndSettle();
      expect(find.text('Reset Password'), findsOneWidget);
      await tester.tap(find.text('Send Reset Link'));
      await tester.pumpAndSettle();
      expect(find.text('Reset Link Sent'), findsOneWidget);
      await tester.tap(find.text('Back to Log In'));
      await tester.pumpAndSettle();

      // Guest sign-in enters AppShell
      await tester.ensureVisible(find.text('Continue as Guest'));
      await tester.tap(find.text('Continue as Guest'));
      await tester.pumpAndSettle();
      // Verify Dashboard displays notices, classes, announcements & quick-access buttons
      expect(find.text('Quick Access'), findsOneWidget);
      expect(find.text('Announcements'), findsOneWidget);
      expect(find.text('Upcoming Classes'), findsOneWidget);
      expect(find.text('Community Notices'), findsOneWidget);
    });

    testWidgets('SignupScreen registers user with name, email, mobile, password & language', (tester) async {
      final state = _makeTestState();
      await tester.pumpWidget(
        NotiLingoApp(state: state, showSplash: false, showWelcome: true),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Get Started'));
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.byType(SignupScreen), findsOneWidget);
      expect(find.text('Create Account'), findsWidgets);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full Name'),
        'Ananya Patel',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email Address'),
        'ananya@example.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Mobile Number'),
        '+91 9876543210',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Password'),
        'Strong#2026',
      );
      await tester.pump();
      expect(find.text('Strong password'), findsOneWidget);

      await tester.ensureVisible(find.text('Create Account').last);
      await tester.tap(find.text('Create Account').last);
      await tester.pumpAndSettle();

      expect(state.profile.displayName, 'Ananya Patel');
      expect(state.profile.email, 'ananya@example.com');
      expect(state.profile.mobileNumber, '+91 9876543210');
      expect(state.profile.isRegistered, isTrue);
      // Verify Dashboard displays notices, classes, announcements & quick-access buttons
      expect(find.text('Quick Access'), findsOneWidget);
      expect(find.text('Announcements'), findsOneWidget);
      expect(find.text('Upcoming Classes'), findsOneWidget);
      expect(find.text('Community Notices'), findsOneWidget);
    });
  });
}
