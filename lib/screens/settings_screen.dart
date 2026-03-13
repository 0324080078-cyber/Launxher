import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/app_data.dart';
import '../providers/settings_provider.dart';
import '../providers/theme_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            title: const Text('Settings'),
            floating: true,
            snap: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _AppearanceSection(),
                const SizedBox(height: 24),
                _IconSection(),
                const SizedBox(height: 24),
                _LayoutSection(),
                const SizedBox(height: 24),
                _AccentColorSection(),
                const SizedBox(height: 24),
                _NavigationSection(),
                const SizedBox(height: 24),
                _AboutSection(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section Wrapper ────────────────────────────────────────────────────────────
class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          decoration: AppDecorations.softCard(
            color: Theme.of(context).cardTheme.color!,
            borderRadius: 20,
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: children
                .expand((child) => [
                      child,
                      if (child != children.last)
                        Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Theme.of(context).dividerTheme.color,
                        ),
                    ])
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? Theme.of(context).colorScheme.primary;
    return ListTile(
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      subtitle: subtitle != null
          ? Text(subtitle!,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).textTheme.bodySmall?.color,
              ))
          : null,
      trailing: trailing ??
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: Theme.of(context).textTheme.bodySmall?.color,
          ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}

// ── Appearance Section ────────────────────────────────────────────────────────
class _AppearanceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return _SettingsSection(
          title: 'Appearance',
          children: [
            _SettingsTile(
              icon: Icons.dark_mode_rounded,
              title: 'Theme Mode',
              subtitle: _themeModeLabel(themeProvider.themeMode),
              onTap: () => _showThemePicker(context, themeProvider),
            ),
          ],
        );
      },
    );
  }

  String _themeModeLabel(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => 'Follow system',
      ThemeMode.light => 'Light mode',
      ThemeMode.dark => 'Dark mode',
    };
  }

  void _showThemePicker(BuildContext context, ThemeProvider provider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Theme Mode',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 16),
            ...ThemeMode.values.map(
              (mode) => ListTile(
                title: Text(_themeModeLabel(mode),
                    style:
                        const TextStyle(fontWeight: FontWeight.w500)),
                trailing: provider.themeMode == mode
                    ? Icon(Icons.check_rounded,
                        color: Theme.of(ctx).colorScheme.primary)
                    : null,
                onTap: () {
                  provider.setThemeMode(mode);
                  Navigator.pop(ctx);
                },
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ── Icon Section ──────────────────────────────────────────────────────────────
class _IconSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return _SettingsSection(
          title: 'Icons',
          children: [
            _SettingsTile(
              icon: Icons.grid_view_rounded,
              title: 'Icon Style',
              subtitle: _capitalizeFirst(settings.iconStyle),
              onTap: () => _showIconStylePicker(context, settings),
            ),
            _SettingsTile(
              icon: Icons.straighten_rounded,
              title: 'Icon Size',
              subtitle: '${settings.iconSize.toInt()}dp',
              trailing: SizedBox(
                width: 130,
                child: Slider(
                  value: settings.iconSize,
                  min: 40,
                  max: 72,
                  divisions: 8,
                  onChanged: settings.setIconSize,
                ),
              ),
            ),
            _SettingsTile(
              icon: Icons.label_rounded,
              title: 'Show App Labels',
              trailing: Switch(
                value: settings.showLabels,
                onChanged: settings.setShowLabels,
              ),
            ),
          ],
        );
      },
    );
  }

  String _capitalizeFirst(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }

  void _showIconStylePicker(BuildContext context, SettingsProvider settings) {
    const styles = ['rounded', 'square', 'circle', 'squircle'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Icon Style',
                style:
                    TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
            const SizedBox(height: 16),
            ...styles.map(
              (style) => ListTile(
                title: Text(_capitalizeFirst(style),
                    style:
                        const TextStyle(fontWeight: FontWeight.w500)),
                trailing: settings.iconStyle == style
                    ? Icon(Icons.check_rounded,
                        color: Theme.of(ctx).colorScheme.primary)
                    : null,
                onTap: () {
                  settings.setIconStyle(style);
                  Navigator.pop(ctx);
                },
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ── Layout Section ────────────────────────────────────────────────────────────
class _LayoutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return _SettingsSection(
          title: 'Layout',
          children: [
            _SettingsTile(
              icon: Icons.grid_4x4_rounded,
              title: 'Grid Columns',
              subtitle: '${settings.gridColumns} columns',
              trailing: SizedBox(
                width: 130,
                child: Slider(
                  value: settings.gridColumns.toDouble(),
                  min: 3,
                  max: 6,
                  divisions: 3,
                  label: '${settings.gridColumns}',
                  onChanged: (v) => settings.setGridColumns(v.toInt()),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ── Accent Color Section ──────────────────────────────────────────────────────
class _AccentColorSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return _SettingsSection(
          title: 'Accent Color',
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppData.accentColors[settings.accentColorIndex]['name']
                        as String,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: AppData.accentColors.asMap().entries.map(
                      (entry) {
                        return GestureDetector(
                          onTap: () => settings.setAccentColor(entry.key),
                          child: ColorSwatch(
                            color: entry.value['color'] as Color,
                            size: 32,
                            selected:
                                settings.accentColorIndex == entry.key,
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// ── Navigation Section ────────────────────────────────────────────────────────
class _NavigationSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) {
        return _SettingsSection(
          title: 'Navigation',
          children: [
            _SettingsTile(
              icon: Icons.swipe_rounded,
              title: 'Gesture Navigation',
              subtitle: 'Swipe gestures for navigation',
              trailing: Switch(
                value: settings.gestureNavEnabled,
                onChanged: settings.setGestureNav,
              ),
            ),
          ],
        );
      },
    );
  }
}

// ── About Section ─────────────────────────────────────────────────────────────
class _AboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SettingsSection(
      title: 'About',
      children: [
        _SettingsTile(
          icon: Icons.info_outline_rounded,
          title: 'Version',
          subtitle: '1.0.0 (build 1)',
          trailing: const SizedBox.shrink(),
          iconColor: const Color(0xFF6366F1),
        ),
        _SettingsTile(
          icon: Icons.star_rounded,
          title: 'Rate App',
          subtitle: 'Leave a review on the Play Store',
          iconColor: const Color(0xFFF59E0B),
          onTap: () {},
        ),
        _SettingsTile(
          icon: Icons.feedback_rounded,
          title: 'Send Feedback',
          subtitle: 'Help us improve Launxher',
          iconColor: const Color(0xFF10B981),
          onTap: () {},
        ),
        _SettingsTile(
          icon: Icons.privacy_tip_rounded,
          title: 'Privacy Policy',
          iconColor: const Color(0xFF0EA5E9),
          onTap: () {},
        ),
        _SettingsTile(
          icon: Icons.description_rounded,
          title: 'Terms of Service',
          iconColor: const Color(0xFF8B5CF6),
          onTap: () {},
        ),
      ],
    );
  }
}
