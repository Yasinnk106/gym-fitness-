import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../app/theme.dart';
import '../../../core/data/app_assets.dart';
import '../../../core/data/mock_fitness_data.dart';
import '../../../core/models/app_models.dart';
import '../../shared/application/gym_app_controller.dart';
import '../../shared/presentation/widgets/gradient_action_button.dart';
import '../../shared/presentation/widgets/premium_image_banner.dart';
import '../../shared/presentation/widgets/surface_card.dart';

final workoutCategoryProvider = StateProvider<String>((ref) => 'All');

class ExplorePage extends ConsumerWidget {
  const ExplorePage({super.key});

  Future<void> _showFilterSheet(BuildContext context, WidgetRef ref) async {
    var selectedCategory = ref.read(workoutCategoryProvider);
    var selectedGoal = ref.read(gymAppControllerProvider).workoutGoal;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SurfaceCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Workout filters',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 16),
                    Text('Category', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: ['All', 'Strength', 'Cardio', 'Yoga']
                          .map(
                            (category) => ChoiceChip(
                              label: Text(category),
                              selected: selectedCategory == category,
                              onSelected: (_) {
                                setModalState(() {
                                  selectedCategory = category;
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),
                    Text('Goal focus', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: workoutPlans.keys
                          .map(
                            (goal) => ChoiceChip(
                              label: Text(goal),
                              selected: selectedGoal == goal,
                              onSelected: (_) {
                                setModalState(() {
                                  selectedGoal = goal;
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),
                    GradientActionButton(
                      label: 'Apply filters',
                      onPressed: () {
                        ref.read(workoutCategoryProvider.notifier).state =
                            selectedCategory;
                        ref
                            .read(gymAppControllerProvider.notifier)
                            .updateWorkoutGoal(selectedGoal);
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showVrPreviewSheet(
    BuildContext context,
    GymAppController controller,
  ) async {
    final theme = Theme.of(context);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: SurfaceCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Arena VR Combat', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(
                  'Immersive concept session with movement cues, biometric checkpoints, and leaderboard sync.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                GradientActionButton(
                  label: 'Start immersive session',
                  onPressed: () {
                    controller.toggleWorkout('stream-3');
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showWorkoutSplitSheet(
    BuildContext context,
    WorkoutSplitDay split,
    GymAppController controller,
  ) async {
    final theme = Theme.of(context);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: SurfaceCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _InfoPill(
                      label: split.dayLabel,
                      foreground: split.accentColor,
                    ),
                    const SizedBox(width: 8),
                    _InfoPill(label: split.intensityLabel),
                  ],
                ),
                const SizedBox(height: 16),
                Text(split.title, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 6),
                Text(split.focus, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                ...split.blocks.map(
                  (block) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _PlanRow(
                      title: block.title,
                      detail: '${block.focus} • ${block.reps}',
                      chip: block.equipment,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                GradientActionButton(
                  label: split.isRecovery
                      ? 'Start recovery block'
                      : 'Start split',
                  onPressed: () {
                    controller.selectWorkoutSplit(split.id);
                    controller.toggleWorkout(
                      split.isRecovery
                          ? workoutStreams[1].id
                          : workoutStreams.first.id,
                    );
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gymAppControllerProvider);
    final controller = ref.read(gymAppControllerProvider.notifier);
    final theme = Theme.of(context);
    final selectedCategory = ref.watch(workoutCategoryProvider);
    final featuredGym = nearbyGyms.first;
    final gymSlot = state.bookedGymSessions[featuredGym.id];
    final filteredClips = _filteredClips(selectedCategory);
    final selectedPlan =
        workoutPlans[state.workoutGoal] ?? workoutPlans.values.first;
    final selectedSplit = workoutSplitDays.firstWhere(
      (split) => split.id == state.selectedWorkoutSplitId,
      orElse: () => workoutSplitDays.first,
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 140),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Workouts', style: theme.textTheme.displaySmall),
                    const SizedBox(height: 6),
                    Text(
                      'Find your perfect workout',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                onPressed: () => _showFilterSheet(context, ref),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.surfaceStrong,
                  foregroundColor: AppColors.text,
                ),
                icon: const Icon(Icons.tune_rounded),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Strength', 'Cardio', 'Yoga']
                  .map(
                    (category) => Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: selectedCategory == category,
                        onSelected: (_) {
                          ref.read(workoutCategoryProvider.notifier).state =
                              category;
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 20),
          PremiumImageBanner(
            imagePath: AppAssets.workoutFeature,
            aspectRatio: 1.2,
            accent: AppColors.accent,
            borderRadius: BorderRadius.circular(30),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accentSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Featured',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.accent,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Full Body HIIT',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '25 min  •  320 cal',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: 18),
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      controller.toggleWorkout(workoutStreams.first.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Full Body HIIT started.'),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      width: 60,
                      height: 60,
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
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('AI Workout Plan', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _InfoPill(
                      label: state.workoutGoal,
                      foreground: AppColors.accent,
                    ),
                    _InfoPill(
                      label: selectedSplit.title,
                      foreground: selectedSplit.accentColor,
                    ),
                    _InfoPill(label: selectedSplit.durationLabel),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: workoutPlans.keys
                      .map(
                        (goal) => ChoiceChip(
                          label: Text(goal),
                          selected: state.workoutGoal == goal,
                          onSelected: (_) => controller.updateWorkoutGoal(goal),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 16),
                Text(
                  'Coach AI built today\'s ${state.workoutGoal.toLowerCase()} stack.',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'The program is currently anchored to your ${selectedSplit.title.toLowerCase()} split day, so sets and equipment stay aligned with the weekly schedule.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                ...selectedPlan
                    .take(3)
                    .map(
                      (block) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _PlanRow(
                          title: block.title,
                          detail: '${block.focus} • ${block.reps}',
                          chip: block.equipment,
                        ),
                      ),
                    ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('Workout Split', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          SizedBox(
            height: 94,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: workoutSplitDays.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final split = workoutSplitDays[index];
                final selected = split.id == state.selectedWorkoutSplitId;
                return InkWell(
                  onTap: () => controller.selectWorkoutSplit(split.id),
                  borderRadius: BorderRadius.circular(24),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 132,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.surfaceStrong
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: selected
                            ? split.accentColor.withValues(alpha: 0.42)
                            : AppColors.border,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          split.dayLabel,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: split.accentColor,
                          ),
                        ),
                        const Spacer(),
                        Text(split.title, style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          split.isRecovery ? 'Recovery' : split.durationLabel,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _InfoPill(
                      label: selectedSplit.dayLabel,
                      foreground: selectedSplit.accentColor,
                    ),
                    const SizedBox(width: 8),
                    _InfoPill(label: selectedSplit.intensityLabel),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  selectedSplit.title,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 6),
                Text(selectedSplit.focus, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                ...selectedSplit.blocks.map(
                  (block) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _PlanRow(
                      title: block.title,
                      detail: '${block.focus} • ${block.reps}',
                      chip: block.equipment,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: GradientActionButton(
                        label: selectedSplit.isRecovery
                            ? 'Run recovery day'
                            : 'Start split',
                        onPressed: () {
                          controller.selectWorkoutSplit(selectedSplit.id);
                          controller.toggleWorkout(
                            selectedSplit.isRecovery
                                ? workoutStreams[1].id
                                : workoutStreams.first.id,
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton(
                      onPressed: () => _showWorkoutSplitSheet(
                        context,
                        selectedSplit,
                        controller,
                      ),
                      child: const Text('Details'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('All Workouts', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          ...filteredClips.map(
            (clip) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SurfaceCard(
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        clip.focus == 'Mobility'
                            ? AppAssets.habitYoga
                            : AppAssets.homeHero,
                        width: 96,
                        height: 96,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            clip.level,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: clip.accentColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(clip.title, style: theme.textTheme.titleLarge),
                          const SizedBox(height: 8),
                          Text(
                            '${clip.durationLabel} • ${clip.focus}',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: () {
                        controller.toggleWorkout(clip.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${clip.title} queued.')),
                        );
                      },
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: clip.accentColor.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: clip.accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),
          Text('Gym Access', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PremiumImageBanner(
                  imagePath: AppAssets.gymClub,
                  aspectRatio: 1.8,
                  accent: featuredGym.accentColor,
                  borderRadius: BorderRadius.circular(22),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Spacer(),
                      Text(
                        featuredGym.name,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${featuredGym.location} • ${featuredGym.capacityPercent}% live',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.76),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: featuredGym.availabilitySlots
                      .map(
                        (slot) => ChoiceChip(
                          label: Text(slot),
                          selected: gymSlot == slot,
                          onSelected: (_) {
                            controller.bookGymSession(featuredGym.id, slot);
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
                Text(
                  gymSlot == null
                      ? 'Choose a slot to reserve a visit or membership session.'
                      : 'Reserved for $gymSlot. Real-time capacity stays synced.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                GradientActionButton(
                  label: state.activeMembership?.gymName == featuredGym.name
                      ? 'Membership active'
                      : 'Book membership',
                  onPressed: () =>
                      controller.purchaseMembership(membershipPlans.first.id),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('Classes and Trainers', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          ...classSessions.map(
            (session) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                session.title,
                                style: theme.textTheme.titleLarge,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${session.timeLabel} • ${session.coach} • ${session.intensity}',
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        _InfoPill(
                          label: '${session.spotsLeft} slots',
                          foreground: AppColors.accent,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                controller.toggleWaitlist(session.id),
                            child: Text(
                              state.waitlistedClassIds.contains(session.id)
                                  ? 'Waitlisted'
                                  : 'Waitlist',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: GradientActionButton(
                            label: state.bookedClassIds.contains(session.id)
                                ? 'Booked'
                                : 'Book class',
                            onPressed: () =>
                                controller.toggleClassBooking(session.id),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 232,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: trainerProfiles.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final trainer = trainerProfiles[index];
                final selectedSlot = state.trainerBookings[trainer.id];
                final image = index.isEven
                    ? AppAssets.trainerSession
                    : AppAssets.authHero;

                return SizedBox(
                  width: 280,
                  child: SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset(
                                image,
                                width: 76,
                                height: 76,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    trainer.name,
                                    style: theme.textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    trainer.specialty,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    trainer.priceLabel,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      color: AppColors.accent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: trainer.slots
                              .map(
                                (slot) => ChoiceChip(
                                  label: Text(slot),
                                  selected: selectedSlot == slot,
                                  onSelected: (_) =>
                                      controller.bookTrainer(trainer.id, slot),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Virtual and Smart Training',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('VR Preview', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                        'Arena VR Combat',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Immersive concept workout with guided form cues.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      GradientActionButton(
                        label: 'Preview',
                        onPressed: () =>
                            _showVrPreviewSheet(context, controller),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Smart equipment',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        equipmentInventory.last.name,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        equipmentInventory.last.pickupWindow,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      GradientActionButton(
                        label:
                            state.bookedSmartEquipmentIds.contains(
                              equipmentInventory.last.id,
                            )
                            ? 'Reserved'
                            : 'Reserve',
                        onPressed: () => controller.toggleSmartEquipment(
                          equipmentInventory.last.id,
                        ),
                      ),
                    ],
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

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.label, this.foreground = AppColors.textMuted});

  final String label;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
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

List<ExerciseClip> _filteredClips(String category) {
  if (category == 'All') {
    return exerciseClips;
  }
  if (category == 'Strength') {
    return exerciseClips
        .where((clip) => clip.focus.contains('Strength'))
        .toList();
  }
  if (category == 'Cardio') {
    return [
      exerciseClips.last,
      ExerciseClip(
        id: 'cardio-feature',
        title: 'Metabolic treadmill run',
        durationLabel: '20 min',
        focus: 'Cardio',
        coach: 'Coach Nia',
        level: 'Intermediate',
        accentColor: AppColors.emerald,
      ),
    ];
  }
  return [
    const ExerciseClip(
      id: 'yoga-flow',
      title: 'Morning yoga flow',
      durationLabel: '20 min',
      focus: 'Yoga',
      coach: 'Coach Mira',
      level: 'Beginner',
      accentColor: AppColors.gold,
    ),
    exerciseClips[1],
  ];
}

class _PlanRow extends StatelessWidget {
  const _PlanRow({
    required this.title,
    required this.detail,
    required this.chip,
  });

  final String title;
  final String detail;
  final String chip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 4),
              Text(detail, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surfaceMuted,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(chip, style: theme.textTheme.bodyMedium),
        ),
      ],
    );
  }
}
