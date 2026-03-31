import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_platform/app/app.dart';
import 'package:gym_platform/features/auth/presentation/sign_in_page.dart';
import 'package:gym_platform/features/shared/application/gym_app_controller.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const GymPlatformApp(),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('renders onboarding entry', (tester) async {
    await pumpApp(tester);

    expect(find.text('Train with\npurpose'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('renders sign-in page', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SignInPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SignInPage), findsOneWidget);
  });

  testWidgets('renders redesigned dashboard shell', (tester) async {
    final container = await pumpApp(tester);
    final notifier = container.read(gymAppControllerProvider.notifier);
    notifier.completeOnboarding();
    notifier.signIn();
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Ali'), findsOneWidget);
    expect(find.text('Workouts'), findsWidgets);
  });

  testWidgets('main tabs fit on a narrow device without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(375, 812));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final container = await pumpApp(tester);
    final notifier = container.read(gymAppControllerProvider.notifier);
    notifier.completeOnboarding();
    notifier.signIn();
    await tester.pumpAndSettle();

    final tabs = ['Home', 'Workouts', 'Habits', 'Progress', 'Profile'];
    for (final tab in tabs) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Overflow on $tab tab');
    }
  });

  testWidgets('habits screen scrolls on a narrow device without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(375, 812));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final container = await pumpApp(tester);
    final notifier = container.read(gymAppControllerProvider.notifier);
    notifier.completeOnboarding();
    notifier.signIn();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Habits').last);
    await tester.pumpAndSettle();

    final scrollable = find.byType(Scrollable).first;
    for (var index = 0; index < 6; index++) {
      await tester.drag(scrollable, const Offset(0, -320));
      await tester.pumpAndSettle();
      expect(
        tester.takeException(),
        isNull,
        reason: 'Overflow while scrolling Habits at step $index',
      );
    }

    await tester.scrollUntilVisible(
      find.text('Challenge Momentum'),
      320,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Challenge Momentum'), findsOneWidget);
  });
}
