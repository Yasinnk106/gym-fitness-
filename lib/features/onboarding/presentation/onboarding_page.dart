import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/data/app_assets.dart';
import '../../shared/application/gym_app_controller.dart';
import '../../shared/presentation/widgets/gradient_action_button.dart';
import '../../shared/presentation/widgets/premium_image_banner.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;
  int _pageIndex = 0;

  final _slides = const [
    _OnboardingSlide(
      imagePath: AppAssets.onboardingRunner,
      title: 'Train with\npurpose',
      subtitle:
          'Personalized workouts designed around your goals, gym access, and real-life schedule.',
      buttonLabel: 'Continue',
      accent: AppColors.gold,
      overlayGradient: AppGradients.warmPhoto,
    ),
    _OnboardingSlide(
      imagePath: AppAssets.authHero,
      title: 'Book elite\naccess',
      subtitle:
          'Reserve premium gyms, live classes, personal trainers, and smart equipment in one flow.',
      buttonLabel: 'Continue',
      accent: AppColors.emerald,
      overlayGradient: AppGradients.coolPhoto,
    ),
    _OnboardingSlide(
      imagePath: AppAssets.onboardingStrength,
      title: 'Track real\nprogress',
      subtitle:
          'See your journey unfold with analytics, biometrics, nutrition planning, and progress photos.',
      buttonLabel: 'Get Started',
      accent: AppColors.accent,
      overlayGradient: AppGradients.coolPhoto,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finishOnboarding() {
    ref.read(gymAppControllerProvider.notifier).completeOnboarding();
    context.go('/sign-in');
  }

  Future<void> _advance() async {
    if (_pageIndex == _slides.length - 1) {
      _finishOnboarding();
      return;
    }

    await _pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppGradients.backdrop),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (value) => setState(() => _pageIndex = value),
              itemCount: _slides.length,
              itemBuilder: (context, index) {
                final slide = _slides[index];

                return DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.border),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 28,
                        offset: Offset(0, 20),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: _finishOnboarding,
                              child: const Text('Skip'),
                            ),
                          ],
                        ),
                        Expanded(
                          child: PremiumImageBanner(
                            imagePath: slide.imagePath,
                            aspectRatio: 0.7,
                            accent: slide.accent,
                            overlayGradient: slide.overlayGradient,
                            borderRadius: BorderRadius.circular(26),
                            padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Spacer(),
                                Text(
                                  slide.title,
                                  style: theme.textTheme.displaySmall?.copyWith(
                                    color: Colors.white,
                                    height: 1.1,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  slide.subtitle,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.74),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Row(
                                  children: List.generate(_slides.length, (
                                    dotIndex,
                                  ) {
                                    final selected = dotIndex == _pageIndex;
                                    return AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 220,
                                      ),
                                      width: selected ? 22 : 8,
                                      height: 8,
                                      margin: const EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? AppColors.mint
                                            : Colors.white.withValues(
                                                alpha: 0.18,
                                              ),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                                const SizedBox(height: 24),
                                GradientActionButton(
                                  label: slide.buttonLabel,
                                  icon: Icons.arrow_forward_ios_rounded,
                                  onPressed: _advance,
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
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.accent,
    required this.overlayGradient,
  });

  final String imagePath;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final Color accent;
  final Gradient overlayGradient;
}
