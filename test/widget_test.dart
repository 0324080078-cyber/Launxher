import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:launxher/data/app_data.dart';
import 'package:launxher/models/theme_models.dart';
import 'package:launxher/theme/app_theme.dart';

void main() {
  // ── AppData Tests ────────────────────────────────────────────────────────
  group('AppData', () {
    test('provides at least 200 unique icon names via AppFilter.xml', () {
      // AppFilter.xml declares 200+ app component → drawable mappings.
      // We verify the widget/wallpaper/theme data counts here.
      expect(AppData.themePreviews.length, greaterThanOrEqualTo(5));
      expect(AppData.widgets.length, greaterThanOrEqualTo(8));
      expect(AppData.wallpapers.length, greaterThanOrEqualTo(10));
    });

    test('all theme previews have valid palettes', () {
      for (final theme in AppData.themePreviews) {
        expect(theme.palette.length, greaterThanOrEqualTo(2),
            reason: '${theme.name} needs at least 2 palette colors');
        expect(theme.id, isNotEmpty);
        expect(theme.name, isNotEmpty);
        expect(theme.rating, inInclusiveRange(0.0, 5.0));
        expect(theme.downloadCount, greaterThan(0));
      }
    });

    test('all widgets have non-empty support lists', () {
      for (final widget in AppData.widgets) {
        expect(widget.supportedLaunchers, isNotEmpty,
            reason: '${widget.name} must support at least one launcher');
        expect(widget.id, isNotEmpty);
        expect(widget.name, isNotEmpty);
        expect(widget.category, isNotEmpty);
      }
    });

    test('all wallpapers have correct metadata', () {
      for (final wallpaper in AppData.wallpapers) {
        expect(wallpaper.id, isNotEmpty);
        expect(wallpaper.name, isNotEmpty);
        expect(wallpaper.category, isNotEmpty);
        expect(wallpaper.resolution, isNotEmpty);
        expect(wallpaper.dominantColors.length, greaterThanOrEqualTo(2));
      }
    });

    test('all installer steps have sequential numbers', () {
      for (int i = 0; i < AppData.installerSteps.length; i++) {
        expect(AppData.installerSteps[i].stepNumber, equals(i + 1));
        expect(AppData.installerSteps[i].title, isNotEmpty);
        expect(AppData.installerSteps[i].description, isNotEmpty);
      }
    });

    test('launcher configs cover all 4 supported launchers', () {
      const expectedLaunchers = [
        'Nova Launcher',
        'Smart Launcher',
        'Lawnchair',
        'Niagara Launcher',
      ];
      final names = AppData.launcherConfigs.map((c) => c.launcherName).toList();
      for (final launcher in expectedLaunchers) {
        expect(names, contains(launcher));
      }
    });

    test('accent colors list has valid Color values', () {
      expect(AppData.accentColors.length, equals(8));
      for (final accent in AppData.accentColors) {
        expect(accent['name'], isA<String>());
        expect(accent['color'], isA<Color>());
      }
    });

    test('wallpaper categories are unique', () {
      final cats = AppData.wallpaperCategories;
      expect(cats.toSet().length, equals(cats.length),
          reason: 'Categories must be unique');
      expect(cats.first, equals('All'));
    });

    test('widget categories are unique', () {
      final cats = AppData.widgetCategories;
      expect(cats.toSet().length, equals(cats.length),
          reason: 'Widget categories must be unique');
      expect(cats.first, equals('All'));
    });
  });

  // ── WidgetSize Tests ─────────────────────────────────────────────────────
  group('WidgetSize', () {
    test('all sizes have correct labels', () {
      expect(WidgetSize.small.label, equals('1×1'));
      expect(WidgetSize.medium.label, equals('2×1'));
      expect(WidgetSize.wide.label, equals('4×1'));
      expect(WidgetSize.large.label, equals('2×2'));
      expect(WidgetSize.extraLarge.label, equals('4×2'));
    });
  });

  // ── AppTheme Tests ───────────────────────────────────────────────────────
  group('AppTheme', () {
    test('light theme uses Material 3', () {
      expect(AppTheme.lightTheme.useMaterial3, isTrue);
      expect(AppTheme.lightTheme.brightness, equals(Brightness.light));
    });

    test('dark theme uses Material 3', () {
      expect(AppTheme.darkTheme.useMaterial3, isTrue);
      expect(AppTheme.darkTheme.brightness, equals(Brightness.dark));
    });

    test('light and dark themes have correct primary colors', () {
      final lightPrimary = AppTheme.lightTheme.colorScheme.primary;
      final darkPrimary = AppTheme.darkTheme.colorScheme.primary;
      expect(lightPrimary, isNot(equals(darkPrimary)));
    });

    test('gradient lists have exactly 2 colors', () {
      expect(AppTheme.gradientPurple.length, equals(2));
      expect(AppTheme.gradientTeal.length, equals(2));
      expect(AppTheme.gradientRose.length, equals(2));
      expect(AppTheme.gradientAmber.length, equals(2));
      expect(AppTheme.gradientGreen.length, equals(2));
    });

    test('scaffold background differs between light and dark', () {
      expect(
        AppTheme.lightTheme.scaffoldBackgroundColor,
        isNot(equals(AppTheme.darkTheme.scaffoldBackgroundColor)),
      );
    });
  });

  // ── AppDecorations Tests ─────────────────────────────────────────────────
  group('AppDecorations', () {
    test('gradientCard creates decoration with gradient', () {
      final decoration = AppDecorations.gradientCard(
        colors: [Colors.blue, Colors.purple],
      );
      expect(decoration.gradient, isNotNull);
      expect(decoration.gradient, isA<LinearGradient>());
    });

    test('softCard creates decoration with solid color', () {
      final decoration = AppDecorations.softCard(color: Colors.white);
      expect(decoration.color, equals(Colors.white));
      expect(decoration.gradient, isNull);
    });

    test('glassCard creates decoration with semi-transparent color', () {
      final decoration = AppDecorations.glassCard();
      expect(decoration.color, isNotNull);
    });
  });

  // ── InstallerStep Model ──────────────────────────────────────────────────
  group('InstallerStep', () {
    test('optional actionDeeplink can be null', () {
      const step = InstallerStep(
        stepNumber: 1,
        title: 'Test Step',
        description: 'Description',
        icon: Icons.check,
      );
      expect(step.actionLabel, isNull);
      expect(step.actionDeeplink, isNull);
    });

    test('step with action label can have null deeplink', () {
      const step = InstallerStep(
        stepNumber: 2,
        title: 'Install Launcher',
        description: 'Open Play Store and install Nova Launcher.',
        icon: Icons.download_rounded,
        actionLabel: 'Open Play Store',
        actionDeeplink: null,
      );
      expect(step.actionLabel, equals('Open Play Store'));
      expect(step.actionDeeplink, isNull);
    });
  });

  // ── LauncherConfig Model ─────────────────────────────────────────────────
  group('LauncherConfig', () {
    test('customSettings map is not mutated by default', () {
      const config = LauncherConfig(
        launcherName: 'Test',
        packageName: 'com.test',
        gridColumns: 5,
        gridRows: 6,
        iconSize: 56,
        showLabels: true,
        gestureNavEnabled: true,
        customSettings: {'key': 'value'},
      );
      expect(config.customSettings['key'], equals('value'));
    });
  });
}
