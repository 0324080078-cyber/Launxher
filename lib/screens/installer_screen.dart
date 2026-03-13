import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/app_data.dart';
import '../models/theme_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class InstallerScreen extends StatefulWidget {
  const InstallerScreen({super.key});

  @override
  State<InstallerScreen> createState() => _InstallerScreenState();
}

class _InstallerScreenState extends State<InstallerScreen> {
  int _completedSteps = 0;
  String _selectedLauncher = 'Nova Launcher';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            title: const Text('Theme Installer'),
            floating: true,
            snap: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            actions: [
              TextButton.icon(
                onPressed: _completedSteps > 0
                    ? () => setState(() => _completedSteps = 0)
                    : null,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Reset'),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _ProgressHeader(
                  completedSteps: _completedSteps,
                  totalSteps: AppData.installerSteps.length,
                ),
                const SizedBox(height: 24),
                _LauncherSelector(
                  selected: _selectedLauncher,
                  onChanged: (v) => setState(() => _selectedLauncher = v),
                ),
                const SizedBox(height: 24),
                const SectionHeader(title: 'Installation Steps'),
                const SizedBox(height: 16),
                ...AppData.installerSteps.asMap().entries.map(
                  (entry) => _StepCard(
                    step: entry.value,
                    isCompleted: _completedSteps > entry.key,
                    isActive: _completedSteps == entry.key,
                    onComplete: () {
                      if (_completedSteps == entry.key) {
                        setState(() => _completedSteps++);
                      }
                    },
                  ),
                ),
                const SizedBox(height: 24),
                if (_completedSteps >= AppData.installerSteps.length)
                  _CompletionCard(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Progress Header ────────────────────────────────────────────────────────────
class _ProgressHeader extends StatelessWidget {
  final int completedSteps;
  final int totalSteps;

  const _ProgressHeader({
    required this.completedSteps,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    final progress = completedSteps / totalSteps;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppDecorations.gradientCard(
        colors: AppTheme.gradientPurple,
        borderRadius: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Installation Progress',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$completedSteps of $totalSteps steps completed',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${(progress * 100).toInt()}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Launcher Selector ─────────────────────────────────────────────────────────
class _LauncherSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const _LauncherSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final launchers =
        AppData.launcherConfigs.map((c) => c.launcherName).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Select Launcher'),
        const SizedBox(height: 12),
        FilterChipRow(
          options: launchers,
          selected: selected,
          onSelected: onChanged,
        ),
        const SizedBox(height: 12),
        _SelectedLauncherConfig(launcherName: selected),
      ],
    );
  }
}

class _SelectedLauncherConfig extends StatelessWidget {
  final String launcherName;

  const _SelectedLauncherConfig({required this.launcherName});

  @override
  Widget build(BuildContext context) {
    final config = AppData.launcherConfigs.firstWhere(
      (c) => c.launcherName == launcherName,
      orElse: () => AppData.launcherConfigs.first,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.softCard(
        color: Theme.of(context).cardTheme.color!,
        borderRadius: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.settings_suggest_rounded,
                color: Theme.of(context).colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Recommended Settings for $launcherName',
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ConfigBadge(
                  label: '${config.gridColumns}×${config.gridRows} Grid'),
              _ConfigBadge(label: '${config.iconSize.toInt()}dp Icons'),
              _ConfigBadge(
                  label:
                      config.showLabels ? 'Labels On' : 'Labels Off'),
              _ConfigBadge(
                  label: config.gestureNavEnabled
                      ? 'Gesture Nav'
                      : 'Button Nav'),
              ...config.customSettings.entries
                  .take(3)
                  .map((e) => _ConfigBadge(label: _formatSetting(e))),
            ],
          ),
        ],
      ),
    );
  }

  String _formatSetting(MapEntry<String, dynamic> entry) {
    final key = entry.key.replaceAll('_', ' ').split(' ').map((w) {
      if (w.isEmpty) return w;
      return w[0].toUpperCase() + w.substring(1);
    }).join(' ');
    final value = entry.value is bool
        ? (entry.value as bool ? 'On' : 'Off')
        : entry.value.toString();
    return '$key: $value';
  }
}

class _ConfigBadge extends StatelessWidget {
  final String label;

  const _ConfigBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .primary
            .withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

// ── Step Card ─────────────────────────────────────────────────────────────────
class _StepCard extends StatelessWidget {
  final InstallerStep step;
  final bool isCompleted;
  final bool isActive;
  final VoidCallback onComplete;

  const _StepCard({
    required this.step,
    required this.isCompleted,
    required this.isActive,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cardColor = Theme.of(context).cardTheme.color!;

    Color borderColor;
    Color stepNumberBg;
    if (isCompleted) {
      borderColor = Colors.green;
      stepNumberBg = Colors.green;
    } else if (isActive) {
      borderColor = scheme.primary;
      stepNumberBg = scheme.primary;
    } else {
      borderColor = Colors.transparent;
      stepNumberBg = cardColor;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: borderColor.withValues(alpha: 0.4),
            width: isActive || isCompleted ? 1.5 : 0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Step indicator
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCompleted || isActive
                      ? stepNumberBg
                      : Theme.of(context)
                          .scaffoldBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(Icons.check_rounded,
                          color: Colors.white, size: 20)
                      : Icon(
                          step.icon,
                          color: isActive
                              ? Colors.white
                              : Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.color,
                          size: 20,
                        ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: scheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Step ${step.stepNumber}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: scheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            step.title,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: isCompleted
                                  ? Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.color
                                  : null,
                              decoration: isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      step.description,
                      style: TextStyle(
                        fontSize: 13,
                        color:
                            Theme.of(context).textTheme.bodySmall?.color,
                        height: 1.5,
                      ),
                    ),
                    if (step.actionLabel != null && isActive) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          if (step.actionDeeplink != null)
                            OutlinedButton.icon(
                              onPressed: () =>
                                  _launchUrl(step.actionDeeplink!),
                              icon: const Icon(
                                  Icons.open_in_new_rounded,
                                  size: 16),
                              label: Text(step.actionLabel!),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                textStyle: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          const Spacer(),
                          ElevatedButton(
                            onPressed: onComplete,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              textStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700),
                            ),
                            child: const Text('Mark Done'),
                          ),
                        ],
                      ),
                    ] else if (isActive) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: onComplete,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10),
                            textStyle: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700),
                          ),
                          child: const Text('Mark as Done'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

// ── Completion Card ───────────────────────────────────────────────────────────
class _CompletionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: AppDecorations.gradientCard(
        colors: AppTheme.gradientGreen,
        borderRadius: 20,
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.celebration_rounded,
                color: Colors.white, size: 36),
          ),
          const SizedBox(height: 16),
          const Text(
            'Theme Installed! 🎉',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your Launxher theme is fully set up.\nEnjoy your beautiful new home screen!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
