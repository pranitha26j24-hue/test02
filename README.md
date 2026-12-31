<p align="center">
  <img src="./assets/branding/notilingo-banner.png" alt="NotiLingo — Community Notices & Local Classes" width="100%" />
</p>

# NotiLingo

**Community Notice Translation & Neighbourhood Class Registration** — an offline-first Flutter mobile app built to help diverse neighbourhoods read important civic alerts in their own language and easily join local classes.

> Prompt history is recorded in [`PROMPTS.md`](./PROMPTS.md) • Logo & color system in [`BRANDING.md`](./BRANDING.md).

## Key Features

### 1. Community Notice Translation (`Notices`)
- Browse verified local alerts organized across **6 categories**: **Education, Health, Employment, Events, Government Announcements, and Community Activities** (with live counts and quick-browse category grid on the Dashboard).
- Instant live reading language switching across **12 languages**:
  - **English & Regional (India):** English (`EN`), Tamil (`தமிழ்`), Hindi (`हिन्दी`), Malayalam (`മലയാളം`), Telugu (`తెలుగు`), Kannada (`ಕನ್ನಡ`), Bengali (`বাংলা`), Marathi (`मराठी`).
  - **Global:** Spanish (`Español`), French (`Français`), Chinese (`中文`), and Arabic (`العربية`, with full **RTL** layout).
- Urgent pinned alert banner for high-priority disruptions.
- **Translated / Original / Compare** bilingual detail views with extracted key facts (Date, Time, Location, Contact, Issuer).
- One-tap **Show original / Translate** toggle, **Listen** voice preview indicator, **Bookmark**, **Mark as Read** acknowledgement counter, **Copy**, and **Improve Translation** community edits.
- **Post Notice** modal to publish new neighbourhood notices with automatic 12-language summaries, plus **Admin Upload Center** (`lib/widgets/admin_upload_notice_sheet.dart`) supporting **Text**, **Image Flyer**, and **PDF Document** notice uploads with verified badges and attachment preview cards.

### 2. Neighbourhood Class Registration (`Classes`)
- Discover free and low-cost workshops across **Language, Digital Skills, Health & Yoga, Crafts & Art, Cooking, Youth & Kids, and Money Basics**.
- Live seat capacity bar and automatic **Register** / **Join Waitlist** status handling.
- Full registration flow generating a **Digital Class Pass** with deterministic QR-style check-in code, attendee details, language help request, clipboard copy, and **Cancel Seat** (immediately frees the seat).
- Filter by **All / Registered / Waitlist**, topic, neighbourhood, or search query.
- **Host Class** form so residents can list new community sessions.

### 3. Instant Notice Translator (`Translate`)
- Auto-detects scripts across **12 languages**: English, Tamil, Hindi, Malayalam, Telugu, Kannada, Bengali, Marathi, Spanish, French, Chinese, and Arabic (RTL).
- One-tap **Convert a community notice** strip to translate any posted notice directly into the user's selected language, plus a **12-language quick conversion bar** inside `NoticeDetailScreen`.
- Dynamic regional conversion fallback inside `CommunityNotice.translationFor(...)` so every notice adapts to Malayalam, Telugu, Kannada, Bengali, Marathi, and all other supported languages.
- Quick sample notice chips (`Water Cut`, `Health Camp`, `Street Cleaning`, `Tamil Notice`, `Malayalam`, `Telugu`, `Yoga Class`) for instant testing.
- Transparent quality badges: **Verified Community Match** vs **Offline Phrase Assist** with extracted key facts (priority, cost, times, phone numbers).
- Translation history (persisted locally), clipboard Paste/Copy, **Share Notice** directly to the board, and a 12-language **Community Phrasebook**.
- **Voice Translation (STT & TTS):** Animated **Voice Input** mic sheet (`lib/widgets/voice_input_sheet.dart`) with 12-language dictation & regional speech samples, plus inline **Text-to-Speech** readout bar (`lib/widgets/speech_readout_bar.dart`) with Play/Pause/Stop, progress tracking, and speed control (`0.75×`, `1.0×`, `1.25×`).

### 4. Accessibility & Profile (`Profile`)
- Editable member profile and home neighbourhood.
- Live **Reading Text Size** (`Normal` / `Large` / `XL`) scaling across the entire app.
- **Light / Dark / System** Material 3 themes.
- Quick access to **My Class Registrations**, **Saved Notices**, **Replay Welcome Tour**, and **Reset Demo Data**.

### 5. Responsive UI/UX Design
- **Branded Animated Splash Screen:** Full-bleed Blue-White-Green launch screen (`lib/screens/splash_screen.dart`) with animated logo, two-tone wordmark, tagline, pulsing dots, progress loader, cycling status text, and matching Android native launch background (`#145DA0`).
- **Welcome Page & Login Sheet:** Purpose-driven landing screen (`lib/screens/welcome_screen.dart`) featuring **Get Started** and **Login** buttons (`lib/widgets/login_sheet.dart`), live language switching, and responsive 2-column desktop/tablet layout.
- **User Registration (Sign Up):** Validated signup page (`lib/screens/signup_screen.dart`) with **Full Name**, **Email**, **Mobile Number**, **Password** (with live strength indicator), **Preferred Language**, optional neighbourhood picker, and local profile persistence.
- **Secure User Login:** Full-page responsive login screen (`lib/screens/login_screen.dart`) with **Email**, **Password** (show/hide toggle, never stored in plain text), 5-attempt lockout cooldown, **Remember me**, and interactive **Forgot Password** email recovery flow.
- **User Dashboard (`Home`):** Central dashboard (`lib/screens/dashboard_screen.dart`) displaying personalized greeting & live metrics, **Quick Access** buttons (Translate, Post Notice, Join Class, Host Class), **Announcements** carousel, **Upcoming Classes** with instant Pass access, and **Community Notices**.
- **Adaptive Navigation:** Bottom 5-tab `NavigationBar` on phones (`< 720px`) and left `NavigationRail` on tablets & desktop web (`>= 720px`).
- **Responsive Grids & Centering:** 2-column card grids on Notices, Classes, Translator workspace, and Phrasebook for larger viewports with comfortable max-width reading containers.
- **Interactive App Tour:** 3-step swipeable walkthrough with instant reading language selection (`lib/screens/onboarding_screen.dart`).
- **Refined Visual Hierarchy:** Soft brand-tinted shadows, rounded 20–22px card surfaces, `TintedIconBox` grouped menu items, animated filter pills, welcoming hero quick-actions banner, and smooth platform page transitions.

## Tech Stack & Architecture

- **Framework:** Flutter (Material 3, Dart 3)
- **State & Storage:** `provider` (`ChangeNotifier`) + offline JSON persistence (pure Dart with safe in-memory fallback on web/tests — zero native plugin symlinks required)
- **Platforms:** Android, Web, Windows

```
lib/
  main.dart                   # App entry & Material 3 theme/scaler wiring
  app_shell.dart              # 4-tab bottom navigation shell
  theme/app_theme.dart        # Warm civic-community light & dark design tokens
  models/                     # AppLanguage, CommunityNotice, CommunityClass, TranslationRecord, UserProfile
  data/                       # Multilingual seed notices, seed classes, and community phrasebook
  services/                   # Offline TranslatorService & StorageService
  state/app_state.dart        # Reactive ChangeNotifier store
  widgets/                    # NoticeCard, ClassCard, LanguageChip, sheets & pass graphic
  screens/                    # Notices, NoticeDetail, Classes, ClassDetail, Translate, Profile
test/
  notilingo_test.dart         # Unit & widget tests covering translation, registration, RTL & themes
```

## Getting Started

```powershell
flutter pub get
flutter test
flutter run
```

To build a release Android APK:

```powershell
flutter build apk --release
```
