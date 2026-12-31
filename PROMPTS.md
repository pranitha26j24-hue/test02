# Prompts Log — NotiLingo

This file records the exact prompt submitted to create **NotiLingo** in `pranitha26j24-hue/test02`.

---

## Prompt 1 — Application Creation

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-30

### Prompt Text

> `1.APPLICATION CREATION :create a mobile application named notilingo for comunity notice translation and neighbourhood class registration push and commit this prompt in username pranitha26j24-hue ,repository:github.com/pranitha26j24-hue/test02`

### Outcome Summary

Created **NotiLingo**, an offline-first Flutter mobile application for:
- **Community Notice Translation** across 7 languages (English, Tamil, Hindi, Spanish, French, Chinese, and Arabic with RTL support), urgent pinned alerts, Original / Translated / Compare views, community translation improvements, voice preview toggle, bookmarks, read acknowledgements, and posting new notices.
- **Neighbourhood Class Registration** with live seat tracking, one-tap registration & waitlist flow, digital check-in pass with deterministic QR-style code, cancellation releasing seats, multilingual class details, and hosting new neighbourhood classes.
- **Instant Notice Translator** with Unicode script auto-detection, curated sample alerts, offline civic glossary fallback, extracted key facts (times, dates, contacts, priority), translation history, and a multilingual community phrasebook.
- **Accessibility & Persistence** with light/dark/system themes, scalable reading text sizes (`Normal`, `Large`, `XL`), and local JSON persistence.

---

## Prompt 2 — App Branding

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-30

### Prompt Text

> `2. App Branding  -design a professional logo and branding for notilingo using blue,white and green colours  commit and push same as process followed in prompt 1`

### Outcome Summary

Designed and integrated a cohesive **Blue, White & Green** brand system across **NotiLingo**:
- Created high-resolution brand assets in `assets/branding/notilingo-logo.png` (1024×1024 app icon) and `assets/branding/notilingo-banner.png` (horizontal brand wordmark banner).
- Generated and replaced real launcher/app icons for **Android** (`mipmap-mdpi` through `xxxhdpi`), **Web** (`favicon.png`, `Icon-192/512`, maskable icons, updated `manifest.json`), and **Windows** (multi-size `app_icon.ico`).
- Added a resolution-independent Flutter vector `NotiLingoLogoMark` & two-tone `NotiLingoWordmark` widget (`lib/widgets/notilingo_logo.dart`).
- Re-themed the entire Material 3 light & dark UI (`lib/theme/app_theme.dart`) to Civic Royal Blue (`#145DA0`), Sky Bridge Blue (`#2E8BC0`), Pure White (`#FFFFFF` / `#F4F8FB`), and Community Leaf Green (`#1F8A5B`), harmonized category colors, and added a brand identity card in Profile.
- Published complete brand guidelines in [`BRANDING.md`](./BRANDING.md) and updated [`README.md`](./README.md).

---

## Prompt 3 — UI/UX Design

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `3 . UI/UX Design: Create a modern, attractive, responsive and user-friendly mobile application interface. push and commit in username pranitha26j24-hue repository :github.com/pranitha26j24-hue/test02`

### Outcome Summary

Upgraded **NotiLingo** with a modern, cohesive, responsive, and user-friendly UI/UX across phone, tablet, and desktop web viewports:
- **Adaptive Navigation Shell** (`lib/app_shell.dart`): polished bottom `NavigationBar` on phones (`< 720px`) that smoothly adapts to a left `NavigationRail` with brand emblem on tablets & desktop (`>= 720px`).
- **Responsive Layout Utilities** (`lib/widgets/responsive_layout.dart`): `ResponsiveLayout` breakpoints, `ResponsiveCenter` max-width containers, and `TintedIconBox` menu tiles.
- **Interactive Welcome Tour** (`lib/screens/onboarding_screen.dart`): 3-step swipeable onboarding introducing Community Notices, Local Classes, and live preferred language selection — accessible anytime from the Notices header or Profile.
- **Elevated Notices & Classes Screens**: added a welcoming Blue-to-Green gradient hero card on Notices with quick actions, animated filter chips, interactive stat tiles on Classes, and responsive 2-column grids on wider screens.
- **Side-by-Side Translator & Refined Profile**: responsive 2-column input/output translation workspace and phrasebook grid on wide viewports, elevated rounded card hierarchy, soft brand-tinted shadows, `SegmentedButton` styling, and smooth platform page transitions in `lib/theme/app_theme.dart`.

---

## Prompt 4 — Splash Screen

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `4 – Splash Screen`
> `Create a splash screen with the Notilingo logo, tagline and loading animation .push and commit this prompt in username pranitha26j24-hue ,repository:github.com/pranitha26j24-hue/test02`

### Outcome Summary

Created an animated, branded launch **Splash Screen** for **NotiLingo**:
- Built `lib/screens/splash_screen.dart` featuring a full-bleed Blue → Sky → Green gradient, ambient drifting translucent rings, frosted glowing `NotiLingoLogoMark`, animated two-tone `NotiLingoWordmark`, tagline badge (`COMMUNITY NOTICES • LOCAL CLASSES`), subtitle (`Every neighbour informed, in every language.`), pulsing three-dot indicator, cycling status messages, and a sleek linear progress loader synced with state hydration.
- Smooth fade & scale transition directly into `AppShell` once loaded, plus a **Preview Splash Screen** option in `Profile` to replay it anytime.
- Updated Android native launch backgrounds (`launch_background.xml` & `colors.xml`) to `#145DA0` with the centered launcher icon to eliminate white startup flicker.
- Wired `SplashScreen` as the app entry route in `lib/main.dart` and added widget test coverage in `test/notilingo_test.dart`.

---

## Prompt 5 — Welcome Screen

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `5 – Welcome Screen`
> `Create a welcome page explaining the app's purpose with Login and Get Started buttons. push and commit this prompt in username pranitha26j24-hue ,repository:github.com/pranitha26j24-hue/test02`

### Outcome Summary

Built a responsive, welcoming landing experience for **NotiLingo** explaining the app's purpose with both **Get Started** and **Login** actions:
- Created `lib/screens/welcome_screen.dart` with a live language switcher in the header, Blue-to-Green hero panel (`Understand every notice. Join every class.`), three purpose highlights (Community Notice Translation, Neighbourhood Class Registration, Instant Translator & Phrasebook), primary **Get Started** button, secondary **Login** button, and quick tour shortcut. Adapts into a 2-column hero layout on tablets and desktop web (`>= 720px`).
- Created `lib/widgets/login_sheet.dart` providing a validated sign-in bottom sheet (email/phone, password with visibility toggle, remember-me checkbox, and **Continue as Guest** option).
- Connected the launch flow `SplashScreen → WelcomeScreen → AppShell` in `lib/main.dart` and `lib/screens/splash_screen.dart`, and added **View Welcome Page** in `lib/screens/profile_screen.dart`.
- Added widget tests for the Splash → Welcome transition and Login bottom sheet flow in `test/notilingo_test.dart`.

---

## Prompt 6 — User Registration

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `6-User Registration`
> `Develop a signup page with name, email, mobile number, password and preferred language. push and commit this prompt in username pranitha26j24-hue ,repository:github.com/pranitha26j24-hue/test02`

### Outcome Summary

Developed a responsive, fully validated **User Registration (Sign Up)** page for **NotiLingo**:
- Built `lib/screens/signup_screen.dart` with validated inputs for **Full Name**, **Email Address**, **Mobile Number**, **Password** (with show/hide toggle & live strength meter), **Preferred Language** (all 7 languages with native scripts & RTL indicator), optional **Neighbourhood**, and community guidelines consent checkbox.
- Extended `UserProfile` (`lib/models/user_profile.dart`) and `AppState.registerUser(...)` (`lib/state/app_state.dart`) to persist `email`, `mobileNumber`, `preferredLanguage`, and `isRegistered` locally.
- Connected **Get Started** on `WelcomeScreen`, **Create Account** on `LoginSheet`, and **User Registration (Sign Up)** in `ProfileScreen` (plus email/mobile fields in Edit Profile).
- Added widget test coverage verifying full registration, password strength feedback, and navigation into `AppShell` in `test/notilingo_test.dart`.

---

## Prompt 7 — User Login

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `7– User Login:Create a secure login page with email, password and forgot-password functionality. push and commit this prompt in username pranitha26j24-hue ,repository:github.com/pranitha26j24-hue/test02`

### Outcome Summary

Built a full-page, responsive, security-focused **User Login** experience for **NotiLingo**:
- Created `lib/screens/login_screen.dart` featuring validated **Email Address** & **Password** fields (show/hide toggle, autofill hints, submission loading state), **Remember me**, and **never storing plaintext passwords** on device.
- Added brute-force protection with an automatic **30-second lockout cooldown** after 5 failed sign-in attempts and clear inline error banners.
- Implemented an interactive **Forgot Password** modal flow with email validation, masked email confirmation (`p****a@domain`), and resend / try-another-email controls.
- Connected `LoginScreen` from `WelcomeScreen`, `SignupScreen`, and `ProfileScreen` (**User Login / Switch Account**), plus **Continue as Guest** and **Create Account** links.
- Updated `test/notilingo_test.dart` to verify `LoginScreen`, Forgot Password recovery flow, and guest entry into `AppShell`.

---

## Prompt 8 — User Dashboard

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `8 – User Dashboard:Create a dashboard displaying community notices, upcoming classes, announcements and quick-access buttons.push and commit this prompt in username pranitha26j24-hue ,repository:github.com/pranitha26j24-hue/test02`

### Outcome Summary

Created a cohesive, responsive **User Dashboard (`Home`)** bringing together all core NotiLingo workflows in one view:
- Built `lib/screens/dashboard_screen.dart` with:
  - Dynamic time-of-day **Hero Card** showing unread alerts, joined classes, saved count, neighbourhood, and active reading language.
  - **Quick Access** button grid (**Translate Notice**, **Post Notice**, **Join a Class**, **Host Class**) — 2×2 on phones, 4-across on tablets/desktop.
  - Horizontal **Announcements** carousel highlighting urgent and important neighbourhood alerts.
  - **Upcoming Classes** section prioritizing confirmed registrations (with instant **Pass** button) alongside live seat availability bars.
  - **Community Notices** feed using `NoticeCard` with auto-translation, bookmarking, and read-aloud preview.
- Added **Home** as the primary tab in the adaptive 5-tab `AppShell` (`NavigationBar` on phones, `NavigationRail` on tablets/desktop) and updated tab navigation indices across `NoticesScreen` and `ProfileScreen`.
- Updated `test/notilingo_test.dart` to cover all Dashboard sections and 5-tab navigation.

---

## Prompt 9 — Language Selection

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `9 – Language Selection:Support English, Tamil, Hindi, Malayalam, Telugu and other regional languages.`

### Outcome Summary

Expanded **NotiLingo** language selection from 7 to **12 languages** with a searchable, grouped picker:
- Updated `AppLanguage` (`lib/models/app_language.dart`) to include **English** (`EN`), **Tamil** (`TA` • தமிழ்), **Hindi** (`HI` • हिन्दी), **Malayalam** (`ML` • മലയാളം), **Telugu** (`TE` • తెలుగు), **Kannada** (`KN` • ಕನ್ನಡ), **Bengali** (`BN` • বাংলা), **Marathi** (`MR` • मराठी), **Spanish** (`ES`), **French** (`FR`), **Chinese** (`ZH`), and **Arabic** (`AR` • RTL), with `regionalLanguages` and `globalLanguages` groupings.
- Upgraded `showLanguagePickerSheet` (`lib/widgets/language_chip.dart`) into a `DraggableScrollableSheet` with live **search**, **English & Regional Languages** and **More Global Languages** sections, native scripts, and region badges.
- Updated UI copy across Dashboard, Welcome, Onboarding, Sign Up, Splash, and Post Notice screens to reflect all 12 supported languages.

---

## Prompt 10 — Notice Translation

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `10 – Notice Translation`
> `Develop a translation feature that converts community notices into the user's selected language.`

### Outcome Summary

Upgraded **NotiLingo** notice translation so any community notice converts seamlessly into the user's selected language (including all regional Indian languages):
- Expanded `TranslatorService` (`lib/services/translator_service.dart`) with Unicode script auto-detection for **Malayalam**, **Telugu**, **Kannada**, **Bengali**, and **Marathi vs Hindi** (Devanagari keyword scoring), plus full 12-language verified templates, civic glossary entries, headers, and key-fact extraction.
- Updated `CommunityNotice.translationFor(lang)` (`lib/models/notice.dart`) to dynamically convert notices into the selected regional language when a pre-authored entry isn't bundled yet instead of falling back silently to English.
- Added a one-tap **12-language quick conversion bar** in `NoticeDetailScreen` (`lib/screens/notice_detail_screen.dart`) and a **Convert a community notice** strip in `TranslateScreen` (`lib/screens/translate_screen.dart`).
- Added Malayalam & Telugu sample prompts and complete 12-language translations for every entry in `lib/data/phrasebook_data.dart`.
- Added unit & widget tests in `test/notilingo_test.dart` covering regional script detection, dynamic Malayalam/Telugu notice conversion, and the notice detail language bar.

---

## Prompt 11 — Voice Translation

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `11 – Voice Translation`
> `Add voice input and text-to-speech functionality to help users understand translated notices.`

### Outcome Summary

Added end-to-end **Voice Input** and **Text-to-Speech (TTS)** controls to help residents listen to and dictate translated community notices:
- Built `VoiceService` (`lib/services/voice_service.dart`) providing cross-platform TTS playback state (`idle`, `speaking`, `paused`), adjustable speed (`0.75×`, `1.0×`, `1.25×`), live reading progress, and highlighted spoken snippet readout.
- Built `SpeechReadoutBar` (`lib/widgets/speech_readout_bar.dart`) embedded inside `NoticeDetailScreen` and `TranslateScreen`, and upgraded `NoticeCard` **Listen** buttons to use live `VoiceService` state.
- Built `VoiceInputSheet` (`lib/widgets/voice_input_sheet.dart`) featuring an animated pulsing microphone & waveform, 12-language selector, regional spoken presets (English, Tamil, Hindi, Malayalam, Telugu), editable live transcript, and one-tap **Translate Speech** directly into `TranslateScreen`.
- Wired `VoiceService` globally via `MultiProvider` in `lib/main.dart` and added unit/widget tests in `test/notilingo_test.dart`.

---

## Prompt 12 — Upload Community Notices

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `12 – Upload Community Notices:Allow administrators to upload notices as text, images and PDF documents.`

### Outcome Summary

Implemented an **Admin Upload Center** enabling administrators to upload verified community notices as **Text**, **Image Flyers**, or **PDF Documents**:
- Extended `CommunityNotice` (`lib/models/notice.dart`) with `NoticeAttachmentType` (`text`, `image`, `pdf`), `NoticeAttachment` metadata (file name, path, size, page count, preview caption), and `isAdminUpload` with backward-compatible JSON serialization.
- Built `showAdminUploadNoticeSheet` (`lib/widgets/admin_upload_notice_sheet.dart`) with a `Text / Image / PDF` format switcher, file metadata inputs, sample flyer image & sample PDF circular presets, issuer authority, category/priority/area/language selectors, and automatic 12-language summaries.
- Added `isAdminMode` state in `AppState`, **Administrator Mode** & **Upload Community Notice** controls in `ProfileScreen`, upload icon in `NoticesScreen`, and **Admin Upload** quick-access button in `DashboardScreen`.
- Displayed attachment badges (`Image` / `PDF`) on `NoticeCard` and a dedicated `_AttachmentPreviewCard` with copyable file reference in `NoticeDetailScreen`.

---

## Prompt 13 — Notice Categories

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `13 – Notice Categories`
> `Organize notices into education, health, employment, events, government announcements and community activities.`

### Outcome Summary

Reorganized **NotiLingo** community notices into the 6 structured categories with live counts and cross-screen filtering:
- Updated `NoticeCategory` (`lib/models/notice.dart`) to **Education**, **Health**, **Employment**, **Events**, **Government Announcements**, and **Community Activities**, with backward-compatible `fromName(...)` mapping for previously saved notices (`utilities`, `transit`, `waste` → `government`; `safety` → `community`).
- Updated seed data (`lib/data/seed_notices.dart`) so every single category has a rich multilingual notice (including a PDF circular for Government Announcements and an image flyer poster for Health).
- Added a **Notice Categories** browse grid on `DashboardScreen` with live notice counts that open `NoticesScreen` pre-filtered to the tapped category (`AppState.openNoticesForCategory(...)`), and added category counts to filter chips in `NoticesScreen`.
- Added unit tests in `test/notilingo_test.dart` verifying all 6 categories, seed distribution, and legacy mapping.

---

## Prompt 14 — Class Registration

- **Author / GitHub Username:** `pranitha26j24-hue`
- **Repository:** `https://github.com/pranitha26j24-hue/test02`
- **Date:** 2026-12-31

### Prompt Text

> `14 – Class Registration`
> `Create a class registration form with student name, class name, contact details and registration date.`

### Outcome Summary

Built a full-page **Class Registration Form** and upgraded the quick-register sheet:
- Created `lib/screens/class_registration_screen.dart` with validated **Student Name**, **Class Name** dropdown (showing fees, schedule & available seats), **Contact Details** (phone or email), interactive **Registration Date** picker (`showDatePicker`), seat count, language help selector, and optional notes.
- Updated `AppState.registerForClass(...)` (`lib/state/app_state.dart`) to accept and persist custom `registrationDate` values.
- Upgraded `lib/widgets/register_class_sheet.dart` with **Student Name**, **Contact Details**, and **Registration Date** picker.
- Added direct access via the **Registration Form** icon in `ClassesScreen`.
