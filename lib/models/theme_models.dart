import 'package:flutter/material.dart';

class ThemePreview {
  final String id;
  final String name;
  final String description;
  final List<Color> palette;
  final String previewImagePath;
  final bool isDark;
  final int downloadCount;
  final double rating;
  final List<String> tags;

  const ThemePreview({
    required this.id,
    required this.name,
    required this.description,
    required this.palette,
    required this.previewImagePath,
    required this.isDark,
    required this.downloadCount,
    required this.rating,
    required this.tags,
  });
}

class IconPack {
  final String id;
  final String name;
  final String description;
  final int iconCount;
  final String previewPath;
  final String style;
  final bool isAdaptive;

  const IconPack({
    required this.id,
    required this.name,
    required this.description,
    required this.iconCount,
    required this.previewPath,
    required this.style,
    required this.isAdaptive,
  });
}

class WidgetItem {
  final String id;
  final String name;
  final String description;
  final String category;
  final String previewPath;
  final WidgetSize size;
  final List<String> supportedLaunchers;

  const WidgetItem({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.previewPath,
    required this.size,
    required this.supportedLaunchers,
  });
}

enum WidgetSize {
  small('1×1'),
  medium('2×1'),
  wide('4×1'),
  large('2×2'),
  extraLarge('4×2');

  final String label;
  const WidgetSize(this.label);
}

class WallpaperItem {
  final String id;
  final String name;
  final String category;
  final String thumbnailPath;
  final String fullPath;
  final bool isDark;
  final List<Color> dominantColors;
  final String resolution;

  const WallpaperItem({
    required this.id,
    required this.name,
    required this.category,
    required this.thumbnailPath,
    required this.fullPath,
    required this.isDark,
    required this.dominantColors,
    required this.resolution,
  });
}

class LauncherConfig {
  final String launcherName;
  final String packageName;
  final int gridColumns;
  final int gridRows;
  final double iconSize;
  final bool showLabels;
  final bool gestureNavEnabled;
  final Map<String, dynamic> customSettings;

  const LauncherConfig({
    required this.launcherName,
    required this.packageName,
    required this.gridColumns,
    required this.gridRows,
    required this.iconSize,
    required this.showLabels,
    required this.gestureNavEnabled,
    required this.customSettings,
  });
}

class InstallerStep {
  final int stepNumber;
  final String title;
  final String description;
  final IconData icon;
  final String? actionLabel;
  final String? actionDeeplink;

  const InstallerStep({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.icon,
    this.actionLabel,
    this.actionDeeplink,
  });
}
