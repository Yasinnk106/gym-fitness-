import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/data/app_assets.dart';
import '../../../core/data/mock_fitness_data.dart';
import '../../../core/models/app_models.dart';
import '../../shared/application/gym_app_controller.dart';
import '../../shared/presentation/widgets/gradient_action_button.dart';
import '../../shared/presentation/widgets/premium_image_banner.dart';
import '../../shared/presentation/widgets/surface_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gymAppControllerProvider);
    final controller = ref.read(gymAppControllerProvider.notifier);
    final theme = Theme.of(context);
    final membership = state.activeMembership ?? membershipPlans.first;
    final nextClass = _firstBookedClass(state.bookedClassIds);
    final nextTrainer = _firstBookedTrainer(state.trainerBookings);
    const dailyGoal = 0.68;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 140),
        children: [
          PremiumImageBanner(
            imagePath: AppAssets.onboardingRunner,
            aspectRatio: 1.2,
            accent: AppColors.gold,
            overlayGradient: AppGradients.warmPhoto,
            borderRadius: BorderRadius.circular(30),
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good morning',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.74),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Welcome back, Ali',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You\'re on a ${state.weeklyCheckIns + 3}-day streak',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.86),
                  ),
                ),
                const Spacer(),
                GradientActionButton(
                  label: 'Start workout',
                  onPressed: () {
                    controller.toggleWorkout(workoutStreams.first.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${workoutStreams.first.title} started.'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  icon: Icons.local_fire_department_rounded,
                  iconColor: AppColors.gold,
                  value: '${state.caloriesBurned ~/ 6}',
                  label: 'Calories',
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: _MetricCard(
                  icon: Icons.directions_walk_rounded,
                  iconColor: AppColors.accent,
                  value: '8,234',
                  label: 'Steps',
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: _MetricCard(
                  icon: Icons.timer_outlined,
                  iconColor: AppColors.emerald,
                  value: '45m',
                  label: 'Active',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SurfaceCard(
            child: Row(
              children: [
                _GoalRing(progress: dailyGoal),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Daily Goal', style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 4),
                      Text(
                        '3 of 4 activities completed',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppColors.textMuted,
                  size: 18,
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          _SectionHeader(
            title: 'Today\'s Workouts',
            actionLabel: 'See all',
            onTap: () => context.go('/workouts'),
          ),
          const SizedBox(height: 14),
          _WorkoutCard(
            imagePath: AppAssets.workoutFeature,
            title: 'HIIT Cardio',
            meta: 'Intermediate  •  25 min',
            onTap: () {
              controller.toggleWorkout(workoutStreams.first.id);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('HIIT Cardio started.')),
              );
            },
          ),
          const SizedBox(height: 14),
          _WorkoutCard(
            imagePath: AppAssets.homeHero,
            title: 'Strength Training',
            meta: 'Advanced  •  40 min',
            onTap: () => context.go('/workouts'),
          ),
          const SizedBox(height: 28),
          Text('Quick Start', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _QuickStartCard(
                  icon: Icons.flash_on_rounded,
                  iconColor: AppColors.accent,
                  title: 'Quick Workout',
                  subtitle: '15 min session',
                  onTap: () {
                    controller.toggleWorkout(workoutStreams[1].id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${workoutStreams[1].title} added to your plan.',
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickStartCard(
                  icon: Icons.show_chart_rounded,
                  iconColor: AppColors.emerald,
                  title: 'Track Activity',
                  subtitle: 'Log your workout',
                  onTap: () => context.go('/progress'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text('Performance Desk', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 14),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _TagChip(
                      label: membership.gymName,
                      color: AppColors.accentSoft,
                      foreground: AppColors.accent,
                    ),
                    _TagChip(
                      label: '${state.recoveryScore}% readiness',
                      color: AppColors.surfaceMuted,
                    ),
                    _TagChip(
                      label: state.workoutGoal,
                      color: AppColors.surfaceMuted,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'AI recommends a ${state.workoutGoal.toLowerCase()} block before ${nextClass?.title ?? 'your next class'}.',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 14),
                _InfoRow(
                  label: 'Next class',
                  value: nextClass == null
                      ? 'Book a class'
                      : '${nextClass.title} • ${nextClass.timeLabel}',
                ),
                const SizedBox(height: 10),
                _InfoRow(
                  label: 'Trainer',
                  value: nextTrainer?.name ?? 'Mira Khanna • 12:30 PM',
                ),
                const SizedBox(height: 10),
                _InfoRow(
                  label: 'Membership',
                  value: '${membership.name} • ${membership.priceLabel}',
                ),
                const SizedBox(height: 18),
                GradientActionButton(
                  label: 'Manage bookings',
                  onPressed: () => context.go('/workouts'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

ClassSession? _firstBookedClass(Set<String> bookedIds) {
  for (final session in classSessions) {
    if (bookedIds.contains(session.id)) {
      return session;
    }
  }
  return null;
}

TrainerProfile? _firstBookedTrainer(Map<String, String> bookings) {
  for (final trainer in trainerProfiles) {
    if (bookings.containsKey(trainer.id)) {
      return trainer;
    }
  }
  return null;
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(height: 18),
          Text(value, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(label, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _GoalRing extends StatelessWidget {
  const _GoalRing({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 64,
      height: 64,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 6,
            backgroundColor: AppColors.surfaceSoft,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
          ),
          Center(
            child: Text(
              '${(progress * 100).round()}%',
              style: theme.textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkoutCard extends StatelessWidget {
  const _WorkoutCard({
    required this.imagePath,
    required this.title,
    required this.meta,
    required this.onTap,
  });

  final String imagePath;
  final String title;
  final String meta;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PremiumImageBanner(
      imagePath: imagePath,
      aspectRatio: 1.95,
      accent: AppColors.accent,
      borderRadius: BorderRadius.circular(28),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meta,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: const BoxDecoration(
                    gradient: AppGradients.neon,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: AppColors.background,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickStartCard extends StatelessWidget {
  const _QuickStartCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(26),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: iconColor),
                ),
                const SizedBox(height: 22),
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onTap,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(child: Text(title, style: theme.textTheme.headlineMedium)),
        TextButton(onPressed: onTap, child: Text(actionLabel)),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    required this.color,
    this.foreground = AppColors.text,
  });

  final String label;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 92,
          child: Text(label, style: theme.textTheme.bodyMedium),
        ),
        Expanded(child: Text(value, style: theme.textTheme.bodyLarge)),
      ],
    );
  }
}
