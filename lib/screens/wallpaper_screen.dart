import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/theme_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class WallpaperScreen extends StatefulWidget {
  const WallpaperScreen({super.key});

  @override
  State<WallpaperScreen> createState() => _WallpaperScreenState();
}

class _WallpaperScreenState extends State<WallpaperScreen> {
  String _selectedCategory = 'All';
  bool _darkOnly = false;
  WallpaperItem? _previewWallpaper;

  List<WallpaperItem> get _filteredWallpapers {
    var list = AppData.wallpapers;
    if (_selectedCategory != 'All') {
      list = list.where((w) => w.category == _selectedCategory).toList();
    }
    if (_darkOnly) {
      list = list.where((w) => w.isDark).toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                title: const Text('Wallpapers'),
                floating: true,
                snap: true,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: const Text('Dark only'),
                      selected: _darkOnly,
                      onSelected: (v) => setState(() => _darkOnly = v),
                    ),
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(60),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: FilterChipRow(
                      options: AppData.wallpaperCategories,
                      selected: _selectedCategory,
                      onSelected: (v) =>
                          setState(() => _selectedCategory = v),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Text(
                      '${_filteredWallpapers.length} wallpapers',
                      style: TextStyle(
                        fontSize: 13,
                        color:
                            Theme.of(context).textTheme.bodySmall?.color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _WallpaperGrid(
                      wallpapers: _filteredWallpapers,
                      onTap: (w) =>
                          setState(() => _previewWallpaper = w),
                    ),
                  ]),
                ),
              ),
            ],
          ),
          // Preview overlay
          if (_previewWallpaper != null)
            _WallpaperPreviewOverlay(
              wallpaper: _previewWallpaper!,
              onClose: () => setState(() => _previewWallpaper = null),
            ),
        ],
      ),
    );
  }
}

// ── Wallpaper Grid ─────────────────────────────────────────────────────────────
class _WallpaperGrid extends StatelessWidget {
  final List<WallpaperItem> wallpapers;
  final ValueChanged<WallpaperItem> onTap;

  const _WallpaperGrid({required this.wallpapers, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.6,
      ),
      itemCount: wallpapers.length,
      itemBuilder: (context, index) {
        final wallpaper = wallpapers[index];
        return _WallpaperCard(wallpaper: wallpaper, onTap: () => onTap(wallpaper));
      },
    );
  }
}

class _WallpaperCard extends StatelessWidget {
  final WallpaperItem wallpaper;
  final VoidCallback onTap;

  const _WallpaperCard({required this.wallpaper, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Gradient placeholder (replaces actual wallpaper image)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: wallpaper.dominantColors.length >= 2
                      ? [
                          wallpaper.dominantColors[0],
                          wallpaper.dominantColors[1],
                        ]
                      : [Colors.grey.shade400, Colors.grey.shade700],
                ),
              ),
            ),
            // Decorative elements to simulate wallpaper
            Positioned(
              top: -20,
              right: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
              ),
            ),
            Positioned(
              bottom: 40,
              left: -30,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.06),
                ),
              ),
            ),
            // Info overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      wallpaper.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            wallpaper.category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            wallpaper.isDark ? '🌙' : '☀️',
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    PaletteStrip(
                      colors: wallpaper.dominantColors,
                      height: 4,
                    ),
                  ],
                ),
              ),
            ),
            // Dark mode badge
            if (wallpaper.isDark)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.dark_mode_rounded,
                      color: Colors.white, size: 14),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Wallpaper Preview Overlay ─────────────────────────────────────────────────
class _WallpaperPreviewOverlay extends StatelessWidget {
  final WallpaperItem wallpaper;
  final VoidCallback onClose;

  const _WallpaperPreviewOverlay({
    required this.wallpaper,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClose,
      child: Container(
        color: Colors.black.withValues(alpha: 0.85),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: onClose,
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        wallpaper.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Preview
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: wallpaper.dominantColors.length >= 2
                              ? [
                                  wallpaper.dominantColors[0],
                                  wallpaper.dominantColors[1],
                                ]
                              : [Colors.grey.shade400, Colors.grey.shade700],
                        ),
                      ),
                      child: _HomeScreenMockup(),
                    ),
                  ),
                ),
              ),
              // Info & Actions
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StatChip(
                          icon: Icons.photo_size_select_large_rounded,
                          label: wallpaper.resolution,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        StatChip(
                          icon: wallpaper.isDark
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          label: wallpaper.isDark ? 'Dark' : 'Light',
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        StatChip(
                          icon: Icons.category_rounded,
                          label: wallpaper.category,
                          color: Colors.white,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.download_rounded,
                                size: 18),
                            label: const Text('Download'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(
                                  color: Colors.white38, width: 1),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _showSetWallpaperDialog(context),
                            icon: const Icon(Icons.wallpaper_rounded, size: 18),
                            label: const Text('Set Wallpaper'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: wallpaper.dominantColors.first,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Color palette
                    PaletteStrip(
                      colors: wallpaper.dominantColors,
                      height: 6,
                      borderRadius: 6,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSetWallpaperDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Set as Wallpaper',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 20),
            _WallpaperOptionTile(
              icon: Icons.home_rounded,
              label: 'Home Screen',
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 8),
            _WallpaperOptionTile(
              icon: Icons.lock_rounded,
              label: 'Lock Screen',
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 8),
            _WallpaperOptionTile(
              icon: Icons.phone_android_rounded,
              label: 'Both Screens',
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _WallpaperOptionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _WallpaperOptionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon,
            color: Theme.of(context).colorScheme.primary, size: 22),
      ),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: Theme.of(context).cardTheme.color,
    );
  }
}

class _HomeScreenMockup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Status bar area
        Positioned(
          top: 16,
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '9:41',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              Row(
                children: [
                  Icon(Icons.signal_cellular_alt_rounded,
                      color: Colors.white.withValues(alpha: 0.9), size: 14),
                  const SizedBox(width: 4),
                  Icon(Icons.wifi_rounded,
                      color: Colors.white.withValues(alpha: 0.9), size: 14),
                  const SizedBox(width: 4),
                  Icon(Icons.battery_full_rounded,
                      color: Colors.white.withValues(alpha: 0.9), size: 14),
                ],
              ),
            ],
          ),
        ),
        // Icon grid area
        Positioned(
          top: 60,
          left: 20,
          right: 20,
          child: GridView.count(
            crossAxisCount: 4,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(
              12,
              (i) => Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ),
        // Dock
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                4,
                (i) => Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
