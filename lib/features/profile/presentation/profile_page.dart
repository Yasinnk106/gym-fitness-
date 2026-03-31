import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/data/app_assets.dart';
import '../../../core/data/mock_fitness_data.dart';
import '../../shared/application/gym_app_controller.dart';
import '../../shared/presentation/widgets/gradient_action_button.dart';
import '../../shared/presentation/widgets/premium_image_banner.dart';
import '../../shared/presentation/widgets/surface_card.dart';

final notificationsEnabledProvider = StateProvider<bool>((ref) => true);
final profileDarkModeProvider = StateProvider<bool>((ref) => true);

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  Future<void> _showQuickSettingsSheet(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final notificationsEnabled = ref.read(notificationsEnabledProvider);
    final darkModeEnabled = ref.read(profileDarkModeProvider);

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: SurfaceCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quick settings', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 16),
                _SettingsSheetSwitchRow(
                  title: 'Notifications',
                  subtitle: 'Trainer reminders and booking confirmations',
                  value: notificationsEnabled,
                  onChanged: (value) =>
                      ref.read(notificationsEnabledProvider.notifier).state =
                          value,
                ),
                const SizedBox(height: 12),
                _SettingsSheetSwitchRow(
                  title: 'Dark mode',
                  subtitle: 'Reference performance theme',
                  value: darkModeEnabled,
                  onChanged: (value) =>
                      ref.read(profileDarkModeProvider.notifier).state = value,
                ),
                const SizedBox(height: 18),
                GradientActionButton(
                  label: 'Close settings',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showEditProfileSheet(
    BuildContext context,
    WidgetRef ref,
    String name,
    String handle,
  ) async {
    final nameController = TextEditingController(text: name);
    final handleController = TextEditingController(text: handle);

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        final theme = Theme.of(context);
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
                Text('Edit profile', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 16),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    hintText: 'Full name',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: handleController,
                  decoration: const InputDecoration(
                    hintText: '@handle',
                    prefixIcon: Icon(Icons.alternate_email_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                GradientActionButton(
                  label: 'Save profile',
                  onPressed: () {
                    final nextName = nameController.text.trim();
                    final nextHandle = handleController.text.trim();
                    if (nextName.isEmpty || nextHandle.isEmpty) {
                      return;
                    }
                    ref
                        .read(gymAppControllerProvider.notifier)
                        .updateProfile(name: nextName, handle: nextHandle);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );

    nameController.dispose();
    handleController.dispose();
  }

  Future<void> _showAchievementsSheet(BuildContext context) async {
    final theme = Theme.of(context);
    const achievements = [
      ('First Week', 'Completed 7 check-ins in a row'),
      ('Early Bird', 'Finished 5 sunrise workouts'),
      ('Class Captain', 'Booked 10 studio sessions'),
      ('Recovery Pro', 'Logged hydration goals for 14 days'),
    ];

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
                Text('Achievements', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 16),
                ...achievements.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.accentSoft,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.workspace_premium_outlined,
                            color: AppColors.accent,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.$1, style: theme.textTheme.bodyLarge),
                              const SizedBox(height: 4),
                              Text(item.$2, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showPrivacySheet(BuildContext context) async {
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
                Text('Privacy controls', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 12),
                Text(
                  'Progress photos stay local to your member profile, challenge visibility is limited to your circle, and biometric sync can be disabled anytime.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 18),
                GradientActionButton(
                  label: 'Review permissions',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showSupportSheet(BuildContext context) async {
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
                Text('Help & support', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 12),
                Text(
                  'Chat with a coach, review booking policies, or email support@pulsefit.app. Average response time is under 10 minutes in this mock build.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 18),
                GradientActionButton(
                  label: 'Open support chat',
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Support chat opened for your account.'),
                      ),
                    );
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
    final notificationsEnabled = ref.watch(notificationsEnabledProvider);
    final darkModeEnabled = ref.watch(profileDarkModeProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 140),
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              PremiumImageBanner(
                imagePath: AppAssets.profileCover,
                aspectRatio: 1.5,
                accent: AppColors.emerald,
                overlayGradient: AppGradients.coolPhoto,
                borderRadius: BorderRadius.circular(30),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceStrong.withValues(alpha: 0.92),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () => _showQuickSettingsSheet(context, ref),
                    icon: const Icon(
                      Icons.settings_outlined,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: -46,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          AppAssets.onboardingStrength,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.profileName,
                              style: theme.textTheme.displaySmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${state.profileHandle}  •  Member since Jan 2025',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => _showEditProfileSheet(
                        context,
                        ref,
                        state.profileName,
                        state.profileHandle,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.surfaceStrong,
                      ),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 64),
          SurfaceCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _ProfileStat(value: '48', label: 'Workouts'),
                _ProfileStat(value: '32', label: 'Hours'),
                _ProfileStat(value: '7', label: 'Streak'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _showAchievementsSheet(context),
                borderRadius: BorderRadius.circular(26),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: AppColors.accentSoft,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          Icons.workspace_premium_outlined,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${state.joinedChallengeIds.length + 11} Achievements',
                              style: theme.textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '3 more to unlock',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 18,
                        color: AppColors.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _SettingTile(
            icon: Icons.notifications_none_rounded,
            title: 'Notifications',
            trailing: Switch(
              value: notificationsEnabled,
              onChanged: (value) =>
                  ref.read(notificationsEnabledProvider.notifier).state = value,
            ),
          ),
          const SizedBox(height: 12),
          _SettingTile(
            icon: Icons.dark_mode_outlined,
            title: 'Dark Mode',
            trailing: Switch(
              value: darkModeEnabled,
              onChanged: (value) =>
                  ref.read(profileDarkModeProvider.notifier).state = value,
            ),
          ),
          const SizedBox(height: 12),
          _SettingTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy',
            onTap: () => _showPrivacySheet(context),
          ),
          const SizedBox(height: 12),
          _SettingTile(
            icon: Icons.help_outline_rounded,
            title: 'Help & Support',
            onTap: () => _showSupportSheet(context),
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Community Pulse', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                Text(
                  '${state.socialHighFives} high-fives sent • #${leaderboard[1].rank} on leaderboard',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                GradientActionButton(
                  label: 'Send a high-five',
                  onPressed: controller.sendHighFive,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Corporate wellness dashboard',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  '${corporateProgram.company} • ${corporateProgram.completionLabel}',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                GradientActionButton(
                  label: state.corporateWellnessActive
                      ? 'Dashboard live'
                      : 'Enable dashboard',
                  onPressed: controller.toggleCorporateWellness,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  controller.signOut();
                  context.go('/sign-in');
                },
                borderRadius: BorderRadius.circular(26),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      const Icon(Icons.logout_rounded, color: AppColors.danger),
                      const SizedBox(width: 12),
                      Text(
                        'Log Out',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: AppColors.danger,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: Text('PulseFit v1.0.0', style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(value, style: theme.textTheme.displaySmall),
        const SizedBox(height: 6),
        Text(label, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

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
                Icon(icon, color: AppColors.textMuted),
                const SizedBox(width: 14),
                Expanded(child: Text(title, style: theme.textTheme.bodyLarge)),
                trailing ??
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: AppColors.textMuted,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsSheetSwitchRow extends StatelessWidget {
  const _SettingsSheetSwitchRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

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
              Text(subtitle, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }
}
