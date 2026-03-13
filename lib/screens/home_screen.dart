import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/app_data.dart';
import '../models/theme_models.dart';
import '../providers/theme_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _HeroBanner(),
                const SizedBox(height: 28),
                _QuickStats(),
                const SizedBox(height: 28),
                SectionHeader(
                  title: 'Theme Previews',
                  actionLabel: 'See all',
                  onAction: () {},
                ),
                const SizedBox(height: 16),
                _ThemePreviewList(),
                const SizedBox(height: 28),
                SectionHeader(
                  title: 'Quick Actions',
                  actionLabel: null,
                ),
                const SizedBox(height: 16),
                _QuickActions(),
                const SizedBox(height: 28),
                SectionHeader(
                  title: 'Featured Widgets',
                  actionLabel: 'View all',
                  onAction: () => context.go('/widgets'),
                ),
                const SizedBox(height: 16),
                _FeaturedWidgets(),
                const SizedBox(height: 28),
                SectionHeader(
                  title: 'Compatible Launchers',
                  actionLabel: null,
                ),
                const SizedBox(height: 16),
                _LauncherCompatibility(),
                const SizedBox(height: 20),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppTheme.gradientPurple,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.rocket_launch_rounded,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          const Text(
            'Launxher',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5),
          ),
        ],
      ),
      actions: [
        Consumer<ThemeProvider>(
          builder: (context, provider, _) {
            return IconButton(
              icon: Icon(
                provider.isDark
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
              ),
              onPressed: provider.toggleTheme,
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.notifications_none_rounded),
          onPressed: () {},
        ),
      ],
    );
  }
}

// ── Hero Banner ────────────────────────────────────────────────────────────────
class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GradientCard(
      colors: AppTheme.gradientPurple,
      borderRadius: 24,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '✨ v1.0 – Now Available',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Transform Your\nHome Screen',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '200+ icons · 10 wallpapers\n8 KWGT widgets',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryLight,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  child: const Text('Get Started'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          _PhoneMockup(),
        ],
      ),
    );
  }
}

class _PhoneMockup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 160,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(6),
      child: Column(
        children: [
          // Status bar
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(height: 8),
          // Icon grid
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            childAspectRatio: 1,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(
              9,
              (i) => Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const Spacer(),
          // Dock
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              3,
              (i) => Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

// ── Quick Stats ────────────────────────────────────────────────────────────────
class _QuickStats extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCard(
          value: '200+',
          label: 'Icons',
          icon: Icons.grid_view_rounded,
          colors: AppTheme.gradientPurple,
        ),
        const SizedBox(width: 12),
        _StatCard(
          value: '8',
          label: 'Widgets',
          icon: Icons.widgets_rounded,
          colors: AppTheme.gradientTeal,
        ),
        const SizedBox(width: 12),
        _StatCard(
          value: '10',
          label: 'Wallpapers',
          icon: Icons.wallpaper_rounded,
          colors: AppTheme.gradientRose,
        ),
        const SizedBox(width: 12),
        _StatCard(
          value: '4',
          label: 'Launchers',
          icon: Icons.rocket_launch_rounded,
          colors: AppTheme.gradientAmber,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final List<Color> colors;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: AppDecorations.softCard(
          color: Theme.of(context).cardTheme.color!,
          borderRadius: 16,
        ),
        child: Column(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: colors),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white, size: 18),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).textTheme.bodySmall?.color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Theme Preview List ─────────────────────────────────────────────────────────
class _ThemePreviewList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: AppData.themePreviews.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final theme = AppData.themePreviews[index];
          return _ThemePreviewCard(theme: theme);
        },
      ),
    );
  }
}

class _ThemePreviewCard extends StatelessWidget {
  final ThemePreview theme;

  const _ThemePreviewCard({required this.theme});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Palette preview
            Container(
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: theme.palette,
                ),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Center(
                child: _MiniPhoneMockup(colors: theme.palette),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          theme.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: theme.isDark
                              ? const Color(0xFF1F2937)
                              : const Color(0xFFF3F4F8),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          theme.isDark ? '🌙' : '☀️',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      StatChip(
                        icon: Icons.star_rounded,
                        label: theme.rating.toString(),
                        color: const Color(0xFFF59E0B),
                      ),
                      const SizedBox(width: 6),
                      StatChip(
                        icon: Icons.download_rounded,
                        label: '${(theme.downloadCount / 1000).toStringAsFixed(1)}k',
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniPhoneMockup extends StatelessWidget {
  final List<Color> colors;

  const _MiniPhoneMockup({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 65,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(5),
      child: Column(
        children: [
          Container(
            height: 5,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 6),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            mainAxisSpacing: 3,
            crossAxisSpacing: 3,
            childAspectRatio: 1,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(
              9,
              (i) => Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Quick Actions ──────────────────────────────────────────────────────────────
class _QuickActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      (
        icon: Icons.download_rounded,
        label: 'Install\nTheme',
        colors: AppTheme.gradientPurple,
        route: '/installer',
      ),
      (
        icon: Icons.wallpaper_rounded,
        label: 'Browse\nWallpapers',
        colors: AppTheme.gradientTeal,
        route: '/wallpapers',
      ),
      (
        icon: Icons.widgets_rounded,
        label: 'Widget\nLibrary',
        colors: AppTheme.gradientRose,
        route: '/widgets',
      ),
      (
        icon: Icons.tune_rounded,
        label: 'Customize\nSettings',
        colors: AppTheme.gradientAmber,
        route: '/settings',
      ),
    ];

    return Row(
      children: actions.map((action) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () => context.go(action.route),
              child: Container(
                height: 100,
                decoration: AppDecorations.softCard(
                  color: Theme.of(context).cardTheme.color!,
                  borderRadius: 16,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: action.colors),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(action.icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      action.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── Featured Widgets ──────────────────────────────────────────────────────────
class _FeaturedWidgets extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final featured = AppData.widgets.take(3).toList();
    return Column(
      children: featured.map((widget) {
        final widgetColors = _colorsForCategory(widget.category);
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            decoration: AppDecorations.softCard(
              color: Theme.of(context).cardTheme.color!,
              borderRadius: 16,
            ),
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                IconPlaceholder(
                  colors: widgetColors,
                  icon: _iconForCategory(widget.category),
                  size: 52,
                  iconSize: 26,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        widget.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).textTheme.bodySmall?.color,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: widgetColors.first.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        widget.size.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: widgetColors.first,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  List<Color> _colorsForCategory(String category) {
    return switch (category) {
      'Clock' => AppTheme.gradientPurple,
      'System' => AppTheme.gradientTeal,
      'Media' => AppTheme.gradientRose,
      'Weather' => AppTheme.gradientAmber,
      'Productivity' => AppTheme.gradientGreen,
      'Health' => [const Color(0xFFF43F5E), const Color(0xFFFB7185)],
      _ => AppTheme.gradientPurple,
    };
  }

  IconData _iconForCategory(String category) {
    return switch (category) {
      'Clock' => Icons.access_time_rounded,
      'System' => Icons.settings_rounded,
      'Media' => Icons.music_note_rounded,
      'Weather' => Icons.cloud_rounded,
      'Productivity' => Icons.calendar_month_rounded,
      'Health' => Icons.directions_walk_rounded,
      _ => Icons.widgets_rounded,
    };
  }
}

// ── Launcher Compatibility ────────────────────────────────────────────────────
class _LauncherCompatibility extends StatelessWidget {
  static const _launchers = [
    (name: 'Nova Launcher', icon: Icons.star_rounded, color: Color(0xFF6366F1)),
    (name: 'Smart Launcher', icon: Icons.auto_awesome_rounded, color: Color(0xFF0EA5E9)),
    (name: 'Lawnchair', icon: Icons.grass_rounded, color: Color(0xFF10B981)),
    (name: 'Niagara', icon: Icons.water_drop_rounded, color: Color(0xFF8B5CF6)),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _launchers.map((launcher) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: AppDecorations.softCard(
                color: Theme.of(context).cardTheme.color!,
                borderRadius: 14,
              ),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: launcher.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(launcher.icon,
                        color: launcher.color, size: 22),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    launcher.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
