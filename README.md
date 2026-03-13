# Launxher — Mobile Theme Ecosystem

<p align="center">
  <img src="https://github.com/user-attachments/assets/606e17ab-bf47-425b-bdcc-870649c6b748" width="80%" />
</p>

A modern mobile theme ecosystem for Android that lets users transform their home screen with a consistent, elegant visual style — featuring custom icons, KWGT widgets, curated wallpapers, and a companion Flutter app.

---

## ✨ Features

| Feature | Details |
|---|---|
| **Companion App** | Flutter application with theme previews, guided installation, widget library, wallpaper gallery, and settings |
| **Icon Pack** | 200+ themed icons in adaptive format (squircle shape, flat style, 512px+ source) |
| **KWGT Widgets** | 8 widgets: digital clock, battery ring, music player, calendar, weather, system status, notes, step counter |
| **Wallpapers** | 10 wallpapers (light + dark variants) across Abstract, Nature, Minimal, Urban, and Floral categories |
| **Launcher Support** | Nova Launcher, Smart Launcher, Lawnchair, Niagara Launcher |
| **Theme Variants** | Aurora Light, Midnight Pro, Rose Garden, Forest Dark, Golden Hour |

---

## 📱 Companion App Screens

### Home
Displays theme previews with color palettes, quick stats (icon count, widget count, wallpaper count, launcher count), quick action shortcuts, a featured widget list, and launcher compatibility.

### Theme Installer
Step-by-step guided installation wizard:
1. Choose and install a compatible launcher
2. Apply the Launxher icon pack
3. Install KWGT and add widgets
4. Set a wallpaper from the gallery
5. Configure the grid layout
6. Enjoy your theme!

Includes a per-launcher settings summary (grid, icon size, gestures).

### Widget Library
Browse all 8 KWGT widgets filtered by category (Clock, System, Media, Weather, Productivity, Health). Expand any widget card to see launcher compatibility and step-by-step placement instructions.

### Wallpaper Gallery
2-column grid of 10 wallpapers with dark/light filter. Tap any wallpaper to preview it on a phone mockup and choose to set it as the home screen, lock screen, or both.

### Settings
- Theme mode (System / Light / Dark)
- Icon style (Rounded / Square / Circle / Squircle)
- Icon size slider (40–72dp)
- Show/hide app labels
- Grid columns slider (3–6)
- Accent color picker (8 colors)
- Gesture navigation toggle
- App info & links (Rate, Feedback, Privacy, Terms)

---

## 🗂️ Project Structure

```
launxher/
├── lib/
│   ├── main.dart               # App entry point
│   ├── app.dart                # Router & navigation shell
│   ├── theme/
│   │   └── app_theme.dart      # Light/dark themes, decorations
│   ├── models/
│   │   └── theme_models.dart   # Data models (ThemePreview, WidgetItem, etc.)
│   ├── data/
│   │   └── app_data.dart       # Static app content (themes, widgets, wallpapers)
│   ├── providers/
│   │   ├── theme_provider.dart     # Theme mode state
│   │   └── settings_provider.dart  # User settings state
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── installer_screen.dart
│   │   ├── widget_library_screen.dart
│   │   ├── wallpaper_screen.dart
│   │   └── settings_screen.dart
│   └── widgets/
│       └── common_widgets.dart  # Shared UI components
│
├── android/
│   ├── app/
│   │   ├── build.gradle
│   │   └── src/main/
│   │       ├── AndroidManifest.xml   # Icon pack intent filters
│   │       ├── java/com/launxher/app/
│   │       │   ├── MainActivity.kt
│   │       │   └── IconPackActivity.kt
│   │       └── res/
│   │           ├── drawable/         # App icon layers, launch screen
│   │           └── drawable-v26/     # Adaptive icons
│   └── build.gradle
│
├── icon_pack/
│   ├── xml/
│   │   ├── AppFilter.xml    # Component → drawable mappings (200+ entries)
│   │   ├── IconPack.xml     # Pack manifest
│   │   └── drawable.xml     # Categorized drawable listing
│   └── drawables/
│       ├── ic_whatsapp.xml  # Sample vector icon (WhatsApp)
│       └── ic_spotify.xml   # Sample vector icon (Spotify)
│
├── widgets/kwgt/
│   └── widget_specs.yaml   # KWGT widget specs, formulas, globals
│
├── launcher_config/
│   └── launcher_settings.yaml  # Per-launcher config + widget layout guide
│
├── assets/
│   ├── wallpapers/  # Wallpaper assets (WebP, 2160×3840)
│   ├── icons/       # Icon preview assets
│   └── fonts/       # Inter font family
│
├── test/
│   └── widget_test.dart  # Unit tests for data models & theme
│
└── pubspec.yaml
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter 3.10.0+
- Android Studio (Hedgehog or later)
- Android SDK with API level 26+ (Android 8.0+)

### Setup

```bash
# Clone the repository
git clone https://github.com/0324080078-cyber/Launxher.git
cd Launxher

# Install dependencies
flutter pub get

# Run on a connected device or emulator
flutter run

# Build release APK
flutter build apk --release

# Build release AAB for Play Store
flutter build appbundle --release
```

### Running Tests

```bash
flutter test
```

---

## 🎨 Design Language

| Property | Value |
|---|---|
| **Primary color (light)** | Indigo `#6366F1` |
| **Primary color (dark)** | Light Indigo `#818CF8` |
| **Corner radius** | 20dp (cards), 16dp (chips) |
| **Icon shape** | Squircle, ~40% radius |
| **Shadow** | Soft, 6–20dp blur, 4–8px Y offset |
| **Typography** | Inter (Regular, Medium, SemiBold, Bold) |
| **Gradients** | Purple, Teal, Rose, Amber, Green pairs |
| **Animation** | Spring physics (stiffness 200, damping 0.75) |

---

## 📦 Icon Pack Integration

The icon pack is exposed to launchers via `AndroidManifest.xml` intent filters and three XML files:

- **`AppFilter.xml`** — Maps `ComponentInfo{pkg/activity}` to `ic_*` drawable names
- **`IconPack.xml`** — Lists all available icon names
- **`drawable.xml`** — Categorized icon listing for picker UIs

All icons follow the squircle shape with a consistent flat/semi-flat style. Vector source files are in `icon_pack/drawables/`.

---

## 🔧 KWGT Widgets

All widgets are installed via KWGT Kustom Widget Maker:

1. Install [KWGT](https://play.google.com/store/apps/details?id=org.kustom.widget)
2. Copy `.kwgt` files from `widgets/kwgt/` to `/sdcard/KWGT/Komponents/`
3. Long-press home screen → Widgets → KWGT Custom Widget
4. Tap the placed widget → Folder icon → select preset

See `widgets/kwgt/widget_specs.yaml` for formula bindings and style specs.

---

## 🖼️ Wallpapers

Wallpapers are provided in WebP format at `2160×3840` resolution. Available categories: Abstract, Nature, Minimal, Urban, Floral. Each wallpaper has a light and dark variant where applicable.

---

## 📋 Launcher Configuration

See `launcher_config/launcher_settings.yaml` for per-launcher configuration and recommended widget placement layouts. Pre-built backup files are provided for Nova Launcher and Smart Launcher.

---

## 📋 Requirements Addressed

- [x] Flutter companion application with 5 screens
- [x] Adaptive icon pack structure (AppFilter.xml, IconPack.xml, 200+ entries)
- [x] KWGT widget collection (8 widgets with formula specs)
- [x] Wallpaper gallery with light/dark variants
- [x] Launcher configuration for Nova, Smart, Lawnchair, Niagara
- [x] Performance recommendations (Android 8+, battery-aware refresh)
- [x] Google Play Store-ready build configuration
- [x] Material 3 design with soft shadows, gradients, rounded shapes

---

## 📄 License

MIT © Launxher Contributors
