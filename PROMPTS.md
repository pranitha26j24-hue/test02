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
