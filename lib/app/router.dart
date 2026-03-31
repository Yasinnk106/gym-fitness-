import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/sign_in_page.dart';
import '../features/bookings/presentation/bookings_page.dart';
import '../features/explore/presentation/explore_page.dart';
import '../features/home/presentation/home_page.dart';
import '../features/onboarding/presentation/onboarding_page.dart';
import '../features/profile/presentation/profile_page.dart';
import '../features/progress/presentation/progress_page.dart';
import '../features/shared/application/gym_app_controller.dart';
import '../features/shell/presentation/app_shell.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final hasSeenOnboarding = ref.watch(
    gymAppControllerProvider.select((state) => state.hasSeenOnboarding),
  );
  final isSignedIn = ref.watch(
    gymAppControllerProvider.select((state) => state.isSignedIn),
  );

  return GoRouter(
    initialLocation: '/onboarding',
    redirect: (context, state) {
      final location = state.matchedLocation;
      final isOnboardingRoute = location == '/onboarding';
      final isAuthRoute = location == '/sign-in';

      if (isSignedIn) {
        if (isOnboardingRoute || isAuthRoute) {
          return '/home';
        }
        return null;
      }

      if (!hasSeenOnboarding && !isOnboardingRoute) {
        return '/onboarding';
      }

      if (hasSeenOnboarding && isOnboardingRoute) {
        return '/sign-in';
      }

      if (!isAuthRoute && !isOnboardingRoute) {
        return '/sign-in';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/workouts',
                builder: (context, state) => const ExplorePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/habits',
                builder: (context, state) => const BookingsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/progress',
                builder: (context, state) => const ProgressPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
