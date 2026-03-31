import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../app/theme.dart';
import '../../../core/data/mock_fitness_data.dart';
import '../../../core/models/app_models.dart';
import '../../shared/application/gym_app_controller.dart';
import '../../shared/presentation/widgets/animated_bar_chart.dart';
import '../../shared/presentation/widgets/gradient_action_button.dart';
import '../../shared/presentation/widgets/surface_card.dart';

final progressRangeProvider = StateProvider<String>((ref) => 'This Week');

class ProgressPage extends ConsumerWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gymAppControllerProvider);
    final controller = ref.read(gymAppControllerProvider.notifier);
    final theme = Theme.of(context);
    final range = ref.watch(progressRangeProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 140),
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Progress', style: theme.textTheme.displaySmall),
              ),
              PopupMenuButton<String>(
                initialValue: range,
                color: AppColors.surfaceStrong,
                onSelected: (value) =>
                    ref.read(progressRangeProvider.notifier).state = value,
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'This Week', child: Text('This Week')),
                  PopupMenuItem(value: 'This Month', child: Text('This Month')),
                  PopupMenuItem(
                    value: 'This Quarter',
                    child: Text('This Quarter'),
                  ),
                ],
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceStrong,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(range, style: theme.textTheme.bodyLarge),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _ProgressMetricCard(
                label: 'Workouts',
                value: '12',
                delta: '+3',
                icon: Icons.track_changes_rounded,
              ),
              _ProgressMetricCard(
                label: 'Calories',
                value: '4.2K',
                delta: '+15%',
                icon: Icons.local_fire_department_rounded,
              ),
              _ProgressMetricCard(
                label: 'Hours',
                value: '8.5',
                delta: '+2.1',
                icon: Icons.nightlight_round,
              ),
              _ProgressMetricCard(
                label: 'Streak',
                value: '${state.weeklyCheckIns + 3}',
                delta: 'days',
                icon: Icons.show_chart_rounded,
              ),
            ].map((card) => SizedBox(width: 160, child: card)).toList(),
          ),
          const SizedBox(height: 28),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weekly Activity', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 18),
                const AnimatedBarChart(
                  values: weeklyStrengthTrend,
                  labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                  color: AppColors.accent,
                  height: 180,
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('Achievements', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          const _AchievementTile(
            title: 'First Week',
            subtitle: 'Complete 7 days in a row',
            completed: true,
          ),
          const SizedBox(height: 12),
          const _AchievementTile(
            title: 'Early Bird',
            subtitle: '5 morning workouts',
            completed: true,
          ),
          const SizedBox(height: 12),
          const _AchievementTile(
            title: 'Strength Master',
            subtitle: 'Complete 20 strength workouts',
            completed: false,
            progress: 0.72,
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Progress Photos',
                  style: theme.textTheme.headlineMedium,
                ),
              ),
              TextButton(
                onPressed: controller.addProgressPhoto,
                child: const Text('Add new'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 188,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.progressPhotos.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final photo = state.progressPhotos[index];
                return SizedBox(
                  width: 152,
                  child: _ProgressPhotoCard(entry: photo),
                );
              },
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Recovery and Injury Insights',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          ...injuryInsights.map(
            (insight) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SurfaceCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: _riskColor(insight.risk).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.health_and_safety_outlined,
                        color: _riskColor(insight.risk),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(insight.area, style: theme.textTheme.titleLarge),
                          const SizedBox(height: 4),
                          Text(
                            insight.recommendation,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      insight.risk.name,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: _riskColor(insight.risk),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Biometric readiness', style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  '${state.recoveryScore}% recovery score with ${state.connectedBiometrics.length} live biometric sources.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                GradientActionButton(
                  label: 'Sync progress',
                  onPressed: () =>
                      controller.toggleBiometric(biometricSources.first.id),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressMetricCard extends StatelessWidget {
  const _ProgressMetricCard({
    required this.label,
    required this.value,
    required this.delta,
    required this.icon,
  });

  final String label;
  final String value;
  final String delta;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: AppColors.accent),
              const Spacer(),
              Text(
                delta,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(value, style: theme.textTheme.displaySmall),
          const SizedBox(height: 6),
          Text(label, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  const _AchievementTile({
    required this.title,
    required this.subtitle,
    required this.completed,
    this.progress = 0,
  });

  final String title;
  final String subtitle;
  final bool completed;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: completed ? AppColors.accentSoft : AppColors.surfaceStrong,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              completed
                  ? Icons.emoji_events_outlined
                  : Icons.lock_outline_rounded,
              color: completed ? AppColors.accent : AppColors.textMuted,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(subtitle, style: theme.textTheme.bodyMedium),
                if (!completed) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      minHeight: 8,
                      value: progress,
                      backgroundColor: AppColors.surfaceSoft,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressPhotoCard extends StatelessWidget {
  const _ProgressPhotoCard({required this.entry});

  final ProgressPhotoEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(entry.imagePath, fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.1),
                  Colors.black.withValues(alpha: 0.78),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Text(
                  entry.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${entry.dateLabel} • ${entry.note}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.76),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Color _riskColor(RiskLevel level) {
  switch (level) {
    case RiskLevel.low:
      return AppColors.accent;
    case RiskLevel.moderate:
      return AppColors.gold;
    case RiskLevel.high:
      return AppColors.danger;
  }
}
