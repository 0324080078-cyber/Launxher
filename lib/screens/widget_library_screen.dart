import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/theme_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class WidgetLibraryScreen extends StatefulWidget {
  const WidgetLibraryScreen({super.key});

  @override
  State<WidgetLibraryScreen> createState() => _WidgetLibraryScreenState();
}

class _WidgetLibraryScreenState extends State<WidgetLibraryScreen> {
  String _selectedCategory = 'All';

  List<WidgetItem> get _filteredWidgets {
    if (_selectedCategory == 'All') return AppData.widgets;
    return AppData.widgets
        .where((w) => w.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            title: const Text('Widget Library'),
            floating: true,
            snap: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: FilterChipRow(
                  options: AppData.widgetCategories,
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
                _KWGTBanner(),
                const SizedBox(height: 24),
                SectionHeader(
                  title: '${_filteredWidgets.length} Widgets',
                ),
                const SizedBox(height: 16),
                ..._filteredWidgets.map((w) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _WidgetCard(widget: w),
                    )),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── KWGT Banner ───────────────────────────────────────────────────────────────
class _KWGTBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.gradientCard(
        colors: AppTheme.gradientTeal,
        borderRadius: 20,
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.widgets_rounded,
                color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Powered by KWGT',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'All widgets require KWGT Kustom Widget Maker installed on your device.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              'Install',
              style: TextStyle(
                color: Color(0xFF0EA5E9),
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget Card ───────────────────────────────────────────────────────────────
class _WidgetCard extends StatefulWidget {
  final WidgetItem widget;

  const _WidgetCard({required this.widget});

  @override
  State<_WidgetCard> createState() => _WidgetCardState();
}

class _WidgetCardState extends State<_WidgetCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = _colorsForCategory(widget.widget.category);
    final scheme = Theme.of(context).colorScheme;

    return Container(
      decoration: AppDecorations.softCard(
        color: Theme.of(context).cardTheme.color!,
        borderRadius: 20,
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          // Main row
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _WidgetPreview(colors: colors, widget: widget.widget),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.widget.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: colors.first.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                widget.widget.size.label,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: colors.first,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.widget.description,
                          maxLines: _expanded ? 10 : 2,
                          overflow: _expanded
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.color,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: scheme.primary
                                    .withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                widget.widget.category,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: scheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                ],
              ),
            ),
          ),
          // Expanded section
          if (_expanded) ...[
            Divider(
              height: 1,
              color: Theme.of(context).dividerTheme.color,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Compatible Launchers',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color:
                          Theme.of(context).textTheme.bodySmall?.color,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: widget.widget.supportedLaunchers.map((l) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_circle_rounded,
                                size: 12,
                                color: Colors.green.shade600),
                            const SizedBox(width: 4),
                            Text(
                              l,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.green.shade700,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  _InstallInstructions(widgetName: widget.widget.name),
                ],
              ),
            ),
          ],
        ],
      ),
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
}

class _WidgetPreview extends StatelessWidget {
  final List<Color> colors;
  final WidgetItem widget;

  const _WidgetPreview({required this.colors, required this.widget});

  @override
  Widget build(BuildContext context) {
    final icon = switch (widget.category) {
      'Clock' => Icons.access_time_rounded,
      'System' => Icons.settings_rounded,
      'Media' => Icons.music_note_rounded,
      'Weather' => Icons.cloud_rounded,
      'Productivity' => Icons.calendar_month_rounded,
      'Health' => Icons.directions_walk_rounded,
      _ => Icons.widgets_rounded,
    };

    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: colors.first.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 4),
          Text(
            widget.size.label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _InstallInstructions extends StatelessWidget {
  final String widgetName;

  const _InstallInstructions({required this.widgetName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How to add this widget:',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: Theme.of(context).textTheme.bodySmall?.color,
            ),
          ),
          const SizedBox(height: 8),
          ...[
            '1. Long-press your home screen',
            '2. Tap "Widgets"',
            '3. Find "KWGT Kustom Widget"',
            '4. Drag to your home screen',
            '5. Tap the widget → pick "$widgetName"',
          ].map((step) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  step,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).textTheme.bodySmall?.color,
                    height: 1.4,
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
