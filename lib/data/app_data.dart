import 'package:flutter/material.dart';
import '../models/theme_models.dart';
import '../theme/app_theme.dart';

class AppData {
  // ── Theme Previews ──────────────────────────────────────────────────────────
  static const List<ThemePreview> themePreviews = [
    ThemePreview(
      id: 'aurora_light',
      name: 'Aurora Light',
      description:
          'A soft, minimal light theme with gentle indigo and violet accents.',
      palette: [Color(0xFF6366F1), Color(0xFF8B5CF6), Color(0xFFF3F4F8)],
      previewImagePath: 'assets/icons/preview_aurora_light.png',
      isDark: false,
      downloadCount: 12450,
      rating: 4.8,
      tags: ['minimal', 'light', 'indigo', 'clean'],
    ),
    ThemePreview(
      id: 'midnight_pro',
      name: 'Midnight Pro',
      description:
          'Deep dark theme with electric blue highlights for an immersive look.',
      palette: [Color(0xFF818CF8), Color(0xFF06B6D4), Color(0xFF0D1117)],
      previewImagePath: 'assets/icons/preview_midnight_pro.png',
      isDark: true,
      downloadCount: 18920,
      rating: 4.9,
      tags: ['dark', 'blue', 'neon', 'premium'],
    ),
    ThemePreview(
      id: 'rose_garden',
      name: 'Rose Garden',
      description:
          'Warm pink and coral tones for a cheerful, modern home screen.',
      palette: [Color(0xFFF43F5E), Color(0xFFEC4899), Color(0xFFFFF1F2)],
      previewImagePath: 'assets/icons/preview_rose_garden.png',
      isDark: false,
      downloadCount: 9870,
      rating: 4.7,
      tags: ['pink', 'warm', 'light', 'feminine'],
    ),
    ThemePreview(
      id: 'forest_dark',
      name: 'Forest Dark',
      description:
          'Earthy greens and deep charcoal for a calm, natural dark theme.',
      palette: [Color(0xFF10B981), Color(0xFF059669), Color(0xFF111827)],
      previewImagePath: 'assets/icons/preview_forest_dark.png',
      isDark: true,
      downloadCount: 7640,
      rating: 4.6,
      tags: ['green', 'dark', 'nature', 'calm'],
    ),
    ThemePreview(
      id: 'golden_hour',
      name: 'Golden Hour',
      description:
          'Warm amber and orange gradients inspired by a perfect sunset.',
      palette: [Color(0xFFF59E0B), Color(0xFFEF4444), Color(0xFFFFF7ED)],
      previewImagePath: 'assets/icons/preview_golden_hour.png',
      isDark: false,
      downloadCount: 6210,
      rating: 4.5,
      tags: ['amber', 'warm', 'gradient', 'sunset'],
    ),
  ];

  // ── Widget Items ────────────────────────────────────────────────────────────
  static const List<WidgetItem> widgets = [
    WidgetItem(
      id: 'clock_digital',
      name: 'Digital Clock',
      description:
          'A clean digital clock widget with date and time, supporting both 12h and 24h formats.',
      category: 'Clock',
      previewPath: 'assets/icons/widget_clock.png',
      size: WidgetSize.wide,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher', 'Lawnchair', 'Niagara'],
    ),
    WidgetItem(
      id: 'battery_ring',
      name: 'Battery Ring',
      description:
          'Circular battery indicator with animated arc and percentage display.',
      category: 'System',
      previewPath: 'assets/icons/widget_battery.png',
      size: WidgetSize.small,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher', 'Lawnchair'],
    ),
    WidgetItem(
      id: 'music_player',
      name: 'Music Player',
      description:
          'Full-featured music player widget with album art, track info, and playback controls.',
      category: 'Media',
      previewPath: 'assets/icons/widget_music.png',
      size: WidgetSize.extraLarge,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher', 'Lawnchair', 'Niagara'],
    ),
    WidgetItem(
      id: 'calendar_preview',
      name: 'Calendar Preview',
      description:
          'Monthly calendar view with event highlights and today indicator.',
      category: 'Productivity',
      previewPath: 'assets/icons/widget_calendar.png',
      size: WidgetSize.large,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher', 'Lawnchair'],
    ),
    WidgetItem(
      id: 'weather_card',
      name: 'Weather Card',
      description:
          'Current weather with temperature, condition icon, and 3-day forecast.',
      category: 'Weather',
      previewPath: 'assets/icons/widget_weather.png',
      size: WidgetSize.extraLarge,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher', 'Lawnchair', 'Niagara'],
    ),
    WidgetItem(
      id: 'system_status',
      name: 'System Status',
      description:
          'Compact status row showing Wi-Fi, Bluetooth, volume, and brightness at a glance.',
      category: 'System',
      previewPath: 'assets/icons/widget_status.png',
      size: WidgetSize.wide,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher', 'Lawnchair'],
    ),
    WidgetItem(
      id: 'quick_notes',
      name: 'Quick Notes',
      description:
          'Sticky note widget with custom background color and reminder support.',
      category: 'Productivity',
      previewPath: 'assets/icons/widget_notes.png',
      size: WidgetSize.large,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher'],
    ),
    WidgetItem(
      id: 'step_counter',
      name: 'Step Counter',
      description:
          'Daily step count ring with goal percentage and calorie estimate.',
      category: 'Health',
      previewPath: 'assets/icons/widget_steps.png',
      size: WidgetSize.medium,
      supportedLaunchers: ['Nova Launcher', 'Smart Launcher', 'Lawnchair'],
    ),
  ];

  // ── Wallpapers ──────────────────────────────────────────────────────────────
  static const List<WallpaperItem> wallpapers = [
    WallpaperItem(
      id: 'aurora_01',
      name: 'Aurora Borealis',
      category: 'Abstract',
      thumbnailPath: 'assets/wallpapers/thumb_aurora_01.jpg',
      fullPath: 'assets/wallpapers/aurora_01.jpg',
      isDark: true,
      dominantColors: [Color(0xFF6366F1), Color(0xFF06B6D4), Color(0xFF0D1117)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'minimal_light_01',
      name: 'Soft Gradient',
      category: 'Minimal',
      thumbnailPath: 'assets/wallpapers/thumb_minimal_light_01.jpg',
      fullPath: 'assets/wallpapers/minimal_light_01.jpg',
      isDark: false,
      dominantColors: [Color(0xFFE0E7FF), Color(0xFFF3E8FF), Color(0xFFFAFAFC)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'neon_city_01',
      name: 'Neon City',
      category: 'Urban',
      thumbnailPath: 'assets/wallpapers/thumb_neon_city_01.jpg',
      fullPath: 'assets/wallpapers/neon_city_01.jpg',
      isDark: true,
      dominantColors: [Color(0xFFF43F5E), Color(0xFF818CF8), Color(0xFF0D1117)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'forest_mist_01',
      name: 'Forest Mist',
      category: 'Nature',
      thumbnailPath: 'assets/wallpapers/thumb_forest_mist_01.jpg',
      fullPath: 'assets/wallpapers/forest_mist_01.jpg',
      isDark: false,
      dominantColors: [Color(0xFF10B981), Color(0xFF6EE7B7), Color(0xFFF0FDF4)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'golden_sunset_01',
      name: 'Golden Sunset',
      category: 'Nature',
      thumbnailPath: 'assets/wallpapers/thumb_golden_sunset_01.jpg',
      fullPath: 'assets/wallpapers/golden_sunset_01.jpg',
      isDark: false,
      dominantColors: [Color(0xFFF59E0B), Color(0xFFEF4444), Color(0xFFFFF7ED)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'deep_space_01',
      name: 'Deep Space',
      category: 'Abstract',
      thumbnailPath: 'assets/wallpapers/thumb_deep_space_01.jpg',
      fullPath: 'assets/wallpapers/deep_space_01.jpg',
      isDark: true,
      dominantColors: [Color(0xFF1E1B4B), Color(0xFF4C1D95), Color(0xFF0D1117)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'rose_petals_01',
      name: 'Rose Petals',
      category: 'Floral',
      thumbnailPath: 'assets/wallpapers/thumb_rose_petals_01.jpg',
      fullPath: 'assets/wallpapers/rose_petals_01.jpg',
      isDark: false,
      dominantColors: [Color(0xFFF43F5E), Color(0xFFFECDD3), Color(0xFFFFF1F2)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'ocean_dark_01',
      name: 'Ocean Depth',
      category: 'Nature',
      thumbnailPath: 'assets/wallpapers/thumb_ocean_dark_01.jpg',
      fullPath: 'assets/wallpapers/ocean_dark_01.jpg',
      isDark: true,
      dominantColors: [Color(0xFF0EA5E9), Color(0xFF0369A1), Color(0xFF0C1445)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'geometric_01',
      name: 'Geometry',
      category: 'Abstract',
      thumbnailPath: 'assets/wallpapers/thumb_geometric_01.jpg',
      fullPath: 'assets/wallpapers/geometric_01.jpg',
      isDark: false,
      dominantColors: [Color(0xFF6366F1), Color(0xFF8B5CF6), Color(0xFFF3F4F8)],
      resolution: '2160×3840',
    ),
    WallpaperItem(
      id: 'midnight_bloom_01',
      name: 'Midnight Bloom',
      category: 'Floral',
      thumbnailPath: 'assets/wallpapers/thumb_midnight_bloom_01.jpg',
      fullPath: 'assets/wallpapers/midnight_bloom_01.jpg',
      isDark: true,
      dominantColors: [Color(0xFFEC4899), Color(0xFF9333EA), Color(0xFF1E1B4B)],
      resolution: '2160×3840',
    ),
  ];

  // ── Installer Steps ─────────────────────────────────────────────────────────
  static const List<InstallerStep> installerSteps = [
    InstallerStep(
      stepNumber: 1,
      title: 'Choose Your Launcher',
      description:
          'Install a compatible launcher from the Play Store. We recommend Nova Launcher or Lawnchair for the best experience.',
      icon: Icons.rocket_launch_rounded,
      actionLabel: 'Open Play Store',
      actionDeeplink: 'https://play.google.com/store/apps/details?id=com.teslacoilsw.launcher',
    ),
    InstallerStep(
      stepNumber: 2,
      title: 'Apply Icon Pack',
      description:
          'Open your launcher settings and navigate to the "Icon Pack" section. Select "Launxher Icons" from the list.',
      icon: Icons.grid_view_rounded,
      actionLabel: 'Open Launcher Settings',
      actionDeeplink: null,
    ),
    InstallerStep(
      stepNumber: 3,
      title: 'Install KWGT Widgets',
      description:
          'Download KWGT from the Play Store. Then long-press your home screen, select "Widgets", and place a KWGT widget.',
      icon: Icons.widgets_rounded,
      actionLabel: 'Get KWGT',
      actionDeeplink: 'https://play.google.com/store/apps/details?id=org.kustom.widget',
    ),
    InstallerStep(
      stepNumber: 4,
      title: 'Set Wallpaper',
      description:
          'Choose a wallpaper from the Wallpaper Gallery and tap "Set Wallpaper". Select home screen, lock screen, or both.',
      icon: Icons.wallpaper_rounded,
    ),
    InstallerStep(
      stepNumber: 5,
      title: 'Configure Grid Layout',
      description:
          'Set your launcher grid to 5×6 for the optimal layout. Adjust icon size to 56dp and enable gesture navigation.',
      icon: Icons.tune_rounded,
    ),
    InstallerStep(
      stepNumber: 6,
      title: 'Enjoy Your Theme',
      description:
          'Your Launxher theme is now active! Explore the app for more customization options and frequent wallpaper updates.',
      icon: Icons.celebration_rounded,
    ),
  ];

  // ── Launcher Configurations ─────────────────────────────────────────────────
  static const List<LauncherConfig> launcherConfigs = [
    LauncherConfig(
      launcherName: 'Nova Launcher',
      packageName: 'com.teslacoilsw.launcher',
      gridColumns: 5,
      gridRows: 6,
      iconSize: 56,
      showLabels: true,
      gestureNavEnabled: true,
      customSettings: {
        'dock_style': 'transparent',
        'scroll_effect': 'card',
        'folder_style': 'card',
        'swipe_up_action': 'app_drawer',
        'double_tap_action': 'sleep_screen',
      },
    ),
    LauncherConfig(
      launcherName: 'Smart Launcher',
      packageName: 'ginlemon.flowerpro',
      gridColumns: 5,
      gridRows: 6,
      iconSize: 52,
      showLabels: true,
      gestureNavEnabled: true,
      customSettings: {
        'adaptive_icons': true,
        'icon_shadows': 'subtle',
        'blur_level': 'light',
      },
    ),
    LauncherConfig(
      launcherName: 'Lawnchair',
      packageName: 'app.lawnchair',
      gridColumns: 5,
      gridRows: 6,
      iconSize: 56,
      showLabels: true,
      gestureNavEnabled: true,
      customSettings: {
        'themed_icons': true,
        'icon_pack_fallback': true,
        'spring_animation': true,
      },
    ),
    LauncherConfig(
      launcherName: 'Niagara Launcher',
      packageName: 'bitpit.launcher',
      gridColumns: 1,
      gridRows: 0,
      iconSize: 52,
      showLabels: true,
      gestureNavEnabled: true,
      customSettings: {
        'app_list_style': 'alphabetical',
        'quick_space': true,
      },
    ),
  ];

  // ── Accent Color Palette ────────────────────────────────────────────────────
  static const List<Map<String, dynamic>> accentColors = [
    {'name': 'Indigo', 'color': Color(0xFF6366F1)},
    {'name': 'Violet', 'color': Color(0xFF8B5CF6)},
    {'name': 'Sky', 'color': Color(0xFF0EA5E9)},
    {'name': 'Rose', 'color': Color(0xFFF43F5E)},
    {'name': 'Amber', 'color': Color(0xFFF59E0B)},
    {'name': 'Emerald', 'color': Color(0xFF10B981)},
    {'name': 'Pink', 'color': Color(0xFFEC4899)},
    {'name': 'Teal', 'color': Color(0xFF14B8A6)},
  ];

  // ── Wallpaper Categories ────────────────────────────────────────────────────
  static const List<String> wallpaperCategories = [
    'All',
    'Abstract',
    'Nature',
    'Minimal',
    'Urban',
    'Floral',
  ];

  // ── Widget Categories ───────────────────────────────────────────────────────
  static const List<String> widgetCategories = [
    'All',
    'Clock',
    'System',
    'Media',
    'Weather',
    'Productivity',
    'Health',
  ];
}
