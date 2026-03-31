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

final habitsCheckedProvider = StateProvider<Set<String>>(
  (ref) => {'sleep-hours'},
);
final customHabitsProvider = StateProvider<List<String>>((ref) => []);

String _dietChoiceImageForPlan(DietPlan plan) {
  switch (plan.id) {
    case 'diet-cut':
      return AppAssets.cleanDietSalad;
    case 'diet-performance':
      return AppAssets.cleanDietBowl;
    default:
      return AppAssets.cleanDietBreakfast;
  }
}

String _dietHeroImageForPlan(DietPlan plan) {
  switch (plan.id) {
    case 'diet-cut':
      return AppAssets.dietAvocadoToast;
    case 'diet-performance':
      return AppAssets.dietSalmonPlate;
    default:
      return AppAssets.cleanDietBreakfast;
  }
}

String _nutritionBannerImageForPlan(DietPlan plan) {
  switch (plan.id) {
    case 'diet-cut':
      return AppAssets.dietProteinBreakfast;
    case 'diet-performance':
      return AppAssets.dietGrainBowl;
    default:
      return AppAssets.cleanDietBreakfast;
  }
}

String _dietMealImageForPlan(DietPlan plan, int index) {
  final images = switch (plan.id) {
    'diet-cut' => const [
      AppAssets.dietProteinBreakfast,
      AppAssets.cleanDietSalad,
      AppAssets.dietAvocadoToast,
    ],
    'diet-performance' => const [
      AppAssets.dietGrainBowl,
      AppAssets.dietSalmonPlate,
      AppAssets.cleanDietBowl,
    ],
    _ => const [
      AppAssets.cleanDietBreakfast,
      AppAssets.cleanDietSalad,
      AppAssets.cleanDietBowl,
    ],
  };
  return images[index % images.length];
}

class BookingsPage extends ConsumerWidget {
  const BookingsPage({super.key});

  Future<void> _showDietPlanSheet(
    BuildContext context,
    DietPlan plan,
    GymAppController controller,
  ) async {
    final theme = Theme.of(context);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: SurfaceCard(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PremiumImageBanner(
                    imagePath: _dietHeroImageForPlan(plan),
                    aspectRatio: 1.4,
                    accent: plan.accentColor,
                    borderRadius: BorderRadius.circular(24),
                    overlayGradient: AppGradients.coolPhoto,
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _MiniPill(
                          label: 'Nutrition focus',
                          color: plan.accentColor,
                        ),
                        const Spacer(),
                        Text(
                          plan.title,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          plan.goalLabel,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.78),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(plan.title, style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 6),
                  Text(plan.goalLabel, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _MiniPill(
                        label: plan.caloriesLabel,
                        color: plan.accentColor,
                      ),
                      _MiniPill(label: plan.macroLabel),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...plan.meals.map(
                    (meal) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  meal.title,
                                  style: theme.textTheme.bodyLarge,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${meal.timeLabel} • ${meal.calories} kcal',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '${meal.protein}P/${meal.carbs}C/${meal.fat}F',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: plan.accentColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GradientActionButton(
                    label: 'Use this diet plan',
                    onPressed: () {
                      controller.selectDietPlan(plan.id);
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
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
    final checked = ref.watch(habitsCheckedProvider);
    final customHabits = ref.watch(customHabitsProvider);
    final theme = Theme.of(context);
    final completedDays = (state.weeklyCheckIns + 1).clamp(0, 7);
    final featuredChallenge = challengeBoard.first;
    final joinedChallenge = state.joinedChallengeIds.contains(
      featuredChallenge.id,
    );
    final selectedDietPlan = dietPlans.firstWhere(
      (plan) => plan.id == state.selectedDietPlanId,
      orElse: () => dietPlans.first,
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 140),
        children: [
          Text('Habits', style: theme.textTheme.displaySmall),
          const SizedBox(height: 6),
          Text(
            'Build consistency, one day at a time',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 20),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'This Week',
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    Text(
                      '$completedDays day streak',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.accent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (index) {
                    final selected = index < completedDays;
                    const labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                    return Column(
                      children: [
                        Text(labels[index], style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 10),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.accent
                                : AppColors.surfaceStrong,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selected
                                  ? AppColors.accent
                                  : AppColors.border,
                              style: index == 5
                                  ? BorderStyle.solid
                                  : BorderStyle.solid,
                            ),
                          ),
                          child: selected
                              ? const Icon(
                                  Icons.check_rounded,
                                  size: 18,
                                  color: AppColors.background,
                                )
                              : null,
                        ),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Today\'s Habits',
                  style: theme.textTheme.headlineMedium,
                ),
              ),
              Text(
                '${_completedHabitCount(state, checked, customHabits)}/${5 + customHabits.length} complete',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 14),
          _HabitTile(
            icon: Icons.water_drop_rounded,
            iconColor: AppColors.accent,
            title: 'Drink 8 glasses of water',
            subtitle: '${state.hydrationGlasses}/8 target',
            completed: state.hydrationGlasses >= 8,
            onTap: controller.logHydration,
          ),
          const SizedBox(height: 12),
          _HabitTile(
            icon: Icons.flash_on_rounded,
            iconColor: AppColors.accent,
            title: 'Morning workout',
            subtitle: '${state.weeklyCheckIns + 3} day streak',
            completed: state.joinedWorkoutIds.contains(workoutStreams.first.id),
            onTap: () => controller.toggleWorkout(workoutStreams.first.id),
          ),
          const SizedBox(height: 12),
          _HabitTile(
            icon: Icons.nightlight_round,
            iconColor: Colors.deepPurpleAccent.shade100,
            title: '8 hours of sleep',
            subtitle: '5 day streak',
            completed: checked.contains('sleep-hours'),
            onTap: () => _toggleHabit(ref, 'sleep-hours'),
          ),
          const SizedBox(height: 12),
          _HabitTile(
            icon: Icons.apple_rounded,
            iconColor: AppColors.accent,
            title: 'Eat healthy meals',
            subtitle: 'Nutrition plan active',
            completed: state.personalizedNutritionEnabled,
            onTap: controller.togglePersonalizedNutrition,
          ),
          const SizedBox(height: 12),
          _HabitTile(
            icon: Icons.menu_book_rounded,
            iconColor: AppColors.gold,
            title: 'Read for 20 minutes',
            subtitle: '9 day streak',
            completed: checked.contains('read-20'),
            onTap: () => _toggleHabit(ref, 'read-20'),
          ),
          ...customHabits.map(
            (habit) => Padding(
              padding: const EdgeInsets.only(top: 12),
              child: _HabitTile(
                icon: Icons.add_task_rounded,
                iconColor: AppColors.emerald,
                title: habit,
                subtitle: 'Custom habit',
                completed: checked.contains(habit),
                onTap: () => _toggleHabit(ref, habit),
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _showAddHabitSheet(context, ref),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add new habit'),
          ),
          const SizedBox(height: 28),
          Text('Diet Plan', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: dietPlans
                  .map(
                    (plan) => Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _DietPlanChoiceCard(
                        plan: plan,
                        imagePath: _dietChoiceImageForPlan(plan),
                        selected: selectedDietPlan.id == plan.id,
                        onTap: () => controller.selectDietPlan(plan.id),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PremiumImageBanner(
                  imagePath: _dietHeroImageForPlan(selectedDietPlan),
                  aspectRatio: 1.2,
                  accent: selectedDietPlan.accentColor,
                  borderRadius: BorderRadius.circular(26),
                  overlayGradient: AppGradients.coolPhoto,
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _MiniPill(
                            label: 'Active diet plan',
                            color: selectedDietPlan.accentColor,
                          ),
                          _MiniPill(
                            label: '${selectedDietPlan.meals.length} meals',
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        selectedDietPlan.title,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        selectedDietPlan.goalLabel,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedDietPlan.title,
                            style: theme.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            selectedDietPlan.goalLabel,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    _MiniPill(
                      label: selectedDietPlan.caloriesLabel,
                      color: selectedDietPlan.accentColor,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _MiniPill(label: selectedDietPlan.macroLabel),
                    ...selectedDietPlan.highlights.map(
                      (highlight) => _MiniPill(label: highlight),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ...selectedDietPlan.meals.asMap().entries.map((entry) {
                  final meal = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _DietMealCard(
                      meal: meal,
                      imagePath: _dietMealImageForPlan(
                        selectedDietPlan,
                        entry.key,
                      ),
                      accent: selectedDietPlan.accentColor,
                    ),
                  );
                }),
                const SizedBox(height: 8),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final shouldStack = constraints.maxWidth < 340;
                    if (shouldStack) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          GradientActionButton(
                            label: 'Activate plan',
                            onPressed: () =>
                                controller.selectDietPlan(selectedDietPlan.id),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton(
                            onPressed: () => _showDietPlanSheet(
                              context,
                              selectedDietPlan,
                              controller,
                            ),
                            child: const Text('Details'),
                          ),
                        ],
                      );
                    }

                    return Row(
                      children: [
                        Expanded(
                          child: GradientActionButton(
                            label: 'Activate plan',
                            onPressed: () =>
                                controller.selectDietPlan(selectedDietPlan.id),
                          ),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () => _showDietPlanSheet(
                            context,
                            selectedDietPlan,
                            controller,
                          ),
                          child: const Text('Details'),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('Nutrition Planning', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          PremiumImageBanner(
            imagePath: _nutritionBannerImageForPlan(selectedDietPlan),
            aspectRatio: 1.5,
            accent: selectedDietPlan.accentColor,
            overlayGradient: AppGradients.coolPhoto,
            borderRadius: BorderRadius.circular(28),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Text(
                  '${selectedDietPlan.caloriesLabel} target',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  selectedDietPlan.macroLabel,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.78),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 232,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: selectedDietPlan.meals.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final meal = selectedDietPlan.meals[index];
                return SizedBox(
                  width: 176,
                  child: _NutritionVisualCard(
                    meal: meal,
                    imagePath: _dietMealImageForPlan(selectedDietPlan, index),
                    accent: selectedDietPlan.accentColor,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 28),
          Text('Biometric Tracking', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              children: [
                ...trackerSources
                    .take(2)
                    .map(
                      (source) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _ToggleRow(
                          title: source.title,
                          subtitle: source.subtitle,
                          icon: source.icon,
                          accent: source.accentColor,
                          value: state.connectedTrackers.contains(source.id),
                          onChanged: (_) => controller.toggleTracker(source.id),
                        ),
                      ),
                    ),
                const Divider(height: 24),
                ...biometricSources
                    .take(2)
                    .map(
                      (source) => Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: _ToggleRow(
                          title: source.title,
                          subtitle: source.subtitle,
                          icon: source.icon,
                          accent: source.accentColor,
                          value: state.connectedBiometrics.contains(source.id),
                          onChanged: (_) =>
                              controller.toggleBiometric(source.id),
                        ),
                      ),
                    ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('Challenge Momentum', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(featuredChallenge.name, style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  '${featuredChallenge.durationLabel} • ${featuredChallenge.participants} athletes joined',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    minHeight: 10,
                    value: featuredChallenge.progress,
                    backgroundColor: AppColors.surfaceSoft,
                  ),
                ),
                const SizedBox(height: 16),
                GradientActionButton(
                  label: joinedChallenge
                      ? 'Joined challenge'
                      : 'Join challenge',
                  onPressed: () =>
                      controller.toggleChallenge(featuredChallenge.id),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _toggleHabit(WidgetRef ref, String id) {
    final current = {...ref.read(habitsCheckedProvider)};
    if (current.contains(id)) {
      current.remove(id);
    } else {
      current.add(id);
    }
    ref.read(habitsCheckedProvider.notifier).state = current;
  }

  Future<void> _showAddHabitSheet(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: SurfaceCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add a custom habit',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Meditate for 10 minutes',
                    prefixIcon: Icon(Icons.edit_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                GradientActionButton(
                  label: 'Save habit',
                  onPressed: () {
                    final value = controller.text.trim();
                    if (value.isEmpty) {
                      return;
                    }
                    ref.read(customHabitsProvider.notifier).state = [
                      ...ref.read(customHabitsProvider),
                      value,
                    ];
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );

    controller.dispose();
  }
}

int _completedHabitCount(
  dynamic state,
  Set<String> checked,
  List<String> customHabits,
) {
  var count = 0;
  if (state.hydrationGlasses >= 8) count++;
  if (state.joinedWorkoutIds.contains(workoutStreams.first.id)) count++;
  if (checked.contains('sleep-hours')) count++;
  if (state.personalizedNutritionEnabled) count++;
  if (checked.contains('read-20')) count++;
  for (final habit in customHabits) {
    if (checked.contains(habit)) {
      count++;
    }
  }
  return count;
}

class _DietPlanChoiceCard extends StatelessWidget {
  const _DietPlanChoiceCard({
    required this.plan,
    required this.imagePath,
    required this.selected,
    required this.onTap,
  });

  final DietPlan plan;
  final String imagePath;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 214,
      child: SurfaceCard(
        padding: EdgeInsets.zero,
        color: selected ? AppColors.surfaceStrong : AppColors.surface,
        borderColor: selected
            ? plan.accentColor.withValues(alpha: 0.4)
            : AppColors.border,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  child: PremiumImageBanner(
                    imagePath: imagePath,
                    aspectRatio: 1.18,
                    accent: plan.accentColor,
                    borderRadius: BorderRadius.circular(20),
                    overlayGradient: AppGradients.coolPhoto,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: selected
                                  ? plan.accentColor
                                  : Colors.black.withValues(alpha: 0.34),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected
                                    ? plan.accentColor
                                    : Colors.white.withValues(alpha: 0.14),
                              ),
                            ),
                            child: Icon(
                              selected
                                  ? Icons.check_rounded
                                  : Icons.restaurant_menu_rounded,
                              size: 18,
                              color: selected
                                  ? AppColors.background
                                  : Colors.white,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          plan.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.goalLabel,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              plan.caloriesLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: plan.accentColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            selected ? 'Selected' : 'Switch',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: selected
                                  ? plan.accentColor
                                  : AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DietMealCard extends StatelessWidget {
  const _DietMealCard({
    required this.meal,
    required this.imagePath,
    required this.accent,
  });

  final NutritionMeal meal;
  final String imagePath;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SurfaceCard(
      padding: const EdgeInsets.all(12),
      radius: 22,
      color: AppColors.surfaceStrong,
      child: Row(
        children: [
          SizedBox(
            width: 84,
            child: PremiumImageBanner(
              imagePath: imagePath,
              aspectRatio: 1,
              accent: accent,
              borderRadius: BorderRadius.circular(16),
              overlayGradient: AppGradients.coolPhoto,
              padding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.title, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 4),
                Text(
                  '${meal.timeLabel} meal window',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _MiniPill(label: '${meal.calories} kcal', color: accent),
                    _MiniPill(
                      label: '${meal.protein}P/${meal.carbs}C/${meal.fat}F',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NutritionVisualCard extends StatelessWidget {
  const _NutritionVisualCard({
    required this.meal,
    required this.imagePath,
    required this.accent,
  });

  final NutritionMeal meal;
  final String imagePath;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SurfaceCard(
      padding: const EdgeInsets.all(12),
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PremiumImageBanner(
            imagePath: imagePath,
            aspectRatio: 1.4,
            accent: accent,
            borderRadius: BorderRadius.circular(18),
            overlayGradient: AppGradients.coolPhoto,
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _MiniPill(label: meal.timeLabel, color: accent),
                const Spacer(),
                Text(
                  '${meal.calories} kcal',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            meal.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 6),
          Text(
            '${meal.protein}P/${meal.carbs}C/${meal.fat}F',
            style: theme.textTheme.bodyMedium?.copyWith(color: accent),
          ),
        ],
      ),
    );
  }
}

class _HabitTile extends StatelessWidget {
  const _HabitTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.completed,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool completed;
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
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: iconColor),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.bodyLarge),
                      const SizedBox(height: 4),
                      Text(subtitle, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: completed ? AppColors.accent : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: completed ? AppColors.accent : AppColors.border,
                    ),
                  ),
                  child: completed
                      ? const Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: AppColors.background,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: accent),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 4),
              Text(subtitle, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }
}

class _MiniPill extends StatelessWidget {
  const _MiniPill({required this.label, this.color = AppColors.surfaceMuted});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(
          alpha: color == AppColors.surfaceMuted ? 1 : 0.14,
        ),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: color == AppColors.surfaceMuted ? AppColors.text : color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
