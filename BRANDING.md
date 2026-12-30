# NotiLingo Brand Guidelines

![NotiLingo Brand Banner](./assets/branding/notilingo-banner.png)

## Brand Positioning

**NotiLingo** bridges diverse neighbourhoods through **clear community notices** and **accessible local classes**. Our visual identity pairs **Civic Blue** (trust, clarity, official alerts), **Pure White** (legibility, neutrality, openness), and **Community Green** (growth, local learning, belonging).

---

## Logo Assets

| Asset | Path | Usage |
| :--- | :--- | :--- |
| **App Icon (1024×1024 PNG)** | [`assets/branding/notilingo-logo.png`](./assets/branding/notilingo-logo.png) | App stores, avatars, splash screens |
| **Brand Banner (Horizontal PNG)** | [`assets/branding/notilingo-banner.png`](./assets/branding/notilingo-banner.png) | README, presentations, press headers |
| **Vector Logo & Wordmark (Flutter)** | [`lib/widgets/notilingo_logo.dart`](./lib/widgets/notilingo_logo.dart) | Crisp in-app headers & brand cards at any DPI |
| **Android Launcher Icons** | `android/app/src/main/res/mipmap-*/ic_launcher.png` | `mdpi` (48px) through `xxxhdpi` (192px) |
| **Web Icons & Favicon** | `web/favicon.png`, `web/icons/Icon-*.png` | Browser tab & PWA manifest (`#145DA0` theme) |
| **Windows App Icon** | `windows/runner/resources/app_icon.ico` | Multi-resolution `.ico` (16–256px) |

### Symbol Meaning
- **Two interlocking speech bubbles** represent instant translation across languages and neighbours talking with one another.
- **Globe meridian & notice lines** represent multilingual civic alerts delivered clearly to every resident.
- **Diagonal Blue → Sky → Green gradient** symbolizes moving from official information (blue) into thriving community participation (green).

---

## Official Color Palette (Blue • White • Green)

### Light Mode (Default)

| Role | Name | Hex | Usage |
| :--- | :--- | :--- | :--- |
| **Primary** | Civic Royal Blue | `#145DA0` | App bars, primary buttons, active tabs, `"Noti"` wordmark |
| **Accent Blue** | Sky Bridge Blue | `#2E8BC0` | Gradient midpoint, info tags, secondary highlights |
| **Secondary** | Community Leaf Green | `#1F8A5B` | Confirmed registrations, class highlights, `"Lingo"` wordmark |
| **Soft Blue** | Ice Blue Tint | `#E5F1FA` | Active tab pills, language selector chips |
| **Soft Green** | Fresh Mint Tint | `#E5F5EE` | Success badges, class confirmation cards |
| **Surface** | Pure White | `#FFFFFF` | Cards, sheets, bottom navigation, logo foreground |
| **Canvas** | Crisp Ice Canvas | `#F4F8FB` | Main screen background |
| **Border** | Cool Mist | `#D6E2EC` | Subtle 1px card and divider outlines |
| **Ink (Primary)** | Deep Civic Navy | `#102438` | Headings and high-contrast body text |
| **Ink (Muted)** | Slate Blue-Grey | `#536B82` | Captions, metadata, timestamps |

### Dark Mode

| Role | Name | Hex |
| :--- | :--- | :--- |
| **Primary** | Bright Sky Blue | `#5AA9E6` |
| **Secondary** | Fresh Emerald Green | `#47C48B` |
| **Canvas** | Deep Navy Slate | `#0B1622` |
| **Surface** | Midnight Blue Card | `#132333` |
| **Ink (Primary)** | Crisp Off-White | `#F2F7FB` |
| **Ink (Muted)** | Soft Mist Blue | `#9EB5CA` |

### Semantic Status
- **Urgent Alerts:** `#C0392B` (soft background `#FDECEB`) — reserved strictly for high-priority safety and utility interruptions so blue/green stays calm and unambiguous.

### Brand Gradient
```css
background: linear-gradient(135deg, #145DA0 0%, #2E8BC0 50%, #1F8A5B 100%);
```

---

## Wordmark & Typography

- **Wordmark:** `Noti` in Civic Royal Blue (`#145DA0`) + `Lingo` in Community Leaf Green (`#1F8A5B`), bold sans-serif (`FontWeight.w800`, tight `-0.4` tracking).
- **On Dark / Gradient Backgrounds:** `Noti` in Pure White (`#FFFFFF`) + `Lingo` in Soft Mint (`#BDF5DB`).
- **Tagline:** `COMMUNITY NOTICES • LOCAL CLASSES` (tracked uppercase in muted slate `#536B82`).
- **UI Scale:** Respects live accessibility text scaling (`Normal 1.0x`, `Large 1.15x`, `XL 1.28x`) and right-to-left (RTL) layout for Arabic.

---

## Usage Rules

1. **Clear Space:** Keep at least 20% padding around the emblem relative to its width.
2. **Minimum Size:** Display the app icon at **28px minimum** in UI headers (`36–46px` recommended).
3. **Do Not:** Recolor the wordmark outside the approved Blue/White/Green palette, stretch the aspect ratio, or place the blue/green wordmark on low-contrast busy photos.
