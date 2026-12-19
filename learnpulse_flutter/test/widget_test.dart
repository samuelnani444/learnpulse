// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_route.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/app_colors.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;
import 'package:learnpulse/shared/states/empty_state_view.dart';
import 'package:learnpulse/shared/states/error_state_view.dart';
import 'package:learnpulse/shared/states/loading_state_view.dart';
import 'package:learnpulse/shared/widgets/mastery_band_badge.dart';

import 'helpers/fake_auth_gateway.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  AuthController createAuthenticatedController() {
    final gateway = FakeAuthGateway(
      initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
      sessionInitiallyValid: true,
    );
    final controller = AuthController(gateway: gateway);
    addTearDown(() {
      controller.dispose();
      gateway.dispose();
    });
    return controller;
  }

  Widget wrapWithSize(Widget child, Size size) {
    return MediaQuery(
      data: MediaQueryData(size: size),
      child: child,
    );
  }

  testWidgets('renders desktop shell and navigates student routes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = AppRouter();
    final themeController = ThemeController();
    final authController = createAuthenticatedController();
    addTearDown(router.dispose);
    addTearDown(themeController.dispose);

    await tester.pumpWidget(
      LearnPulseApp(
        router: router,
        themeController: themeController,
        authController: authController,
        studentDashboardRepository: MockStudentDashboardRepository(),
        teacherDashboardRepository: MockTeacherDashboardRepository(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('LearnPulse'), findsOneWidget);
    expect(find.text('STUDENT WORKSPACE'), findsOneWidget);
    expect(find.text('Assessments'), findsOneWidget);

    await tester.tap(find.text('Assessments'));
    await tester.pumpAndSettle();

    expect(router.currentRoute, AppRoute.studentAssessments);
  });

  testWidgets(
    'switches between student and teacher workspaces in demo preview mode',
    (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1366, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = AppRouter();
      final themeController = ThemeController();
      final gateway = FakeAuthGateway();
      final authController = AuthController(gateway: gateway);
      addTearDown(() {
        router.dispose();
        themeController.dispose();
        authController.dispose();
        gateway.dispose();
      });

      await tester.pumpWidget(
        LearnPulseApp(
          router: router,
          themeController: themeController,
          authController: authController,
          allowDemoPreview: true,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('auth_demo_preview_button')));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Teacher'));
      await tester.pumpAndSettle();

      expect(router.role, AppWorkspaceRole.teacher);
      expect(router.currentRoute, AppRoute.teacherDashboard);
      expect(find.text('TEACHER WORKSPACE'), findsOneWidget);
      expect(find.text('Materials & PDFs'), findsOneWidget);
      expect(find.text('Class Analytics'), findsOneWidget);
    },
  );

  testWidgets('renders verified teacher shell when role is teacher', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final gateway = FakeAuthGateway(
      initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(role: AppRole.teacher),
      verifiedRole: AppRole.teacher,
    );
    final authController = AuthController(gateway: gateway);
    final router = AppRouter(initialRole: AppWorkspaceRole.teacher);
    final themeController = ThemeController();
    addTearDown(() {
      gateway.dispose();
      authController.dispose();
      router.dispose();
      themeController.dispose();
    });

    await tester.pumpWidget(
      LearnPulseApp(
        router: router,
        themeController: themeController,
        authController: authController,
        studentDashboardRepository: MockStudentDashboardRepository(),
        teacherDashboardRepository: MockTeacherDashboardRepository(),
      ),
    );
    await tester.pumpAndSettle();

    expect(router.role, AppWorkspaceRole.teacher);
    expect(find.text('TEACHER WORKSPACE'), findsOneWidget);
    expect(find.text('Verified Teacher'), findsOneWidget);
    expect(find.text('Materials & PDFs'), findsOneWidget);
    expect(find.text('Class Analytics'), findsOneWidget);
  });

  testWidgets('renders tablet rail and mobile bottom bar responsively', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = AppRouter();
    final themeController = ThemeController();
    final authController = createAuthenticatedController();
    addTearDown(router.dispose);
    addTearDown(themeController.dispose);

    await tester.pumpWidget(
      LearnPulseApp(
        router: router,
        themeController: themeController,
        authController: authController,
        studentDashboardRepository: MockStudentDashboardRepository(),
        teacherDashboardRepository: MockTeacherDashboardRepository(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets('toggles light and dark theme cleanly', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = AppRouter();
    final themeController = ThemeController();
    final authController = createAuthenticatedController();
    addTearDown(router.dispose);
    addTearDown(themeController.dispose);

    await tester.pumpWidget(
      LearnPulseApp(
        router: router,
        themeController: themeController,
        authController: authController,
        studentDashboardRepository: MockStudentDashboardRepository(),
        teacherDashboardRepository: MockTeacherDashboardRepository(),
      ),
    );
    await tester.pumpAndSettle();

    expect(themeController.themeMode, ThemeMode.light);

    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pumpAndSettle();

    expect(themeController.themeMode, ThemeMode.dark);
    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
  });

  testWidgets('renders shared state views and mastery badges', (tester) async {
    var retried = false;
    var actionCalled = false;

    await tester.pumpWidget(
      MaterialApp(
        home: wrapWithSize(
          Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const LoadingStateView(message: 'Loading courses...'),
                  EmptyStateView(
                    icon: Icons.school_outlined,
                    title: 'No courses yet',
                    message: 'Join a course to start tracking mastery.',
                    actionLabel: 'Join course',
                    onAction: () => actionCalled = true,
                  ),
                  ErrorStateView(
                    message: 'Could not reach server.',
                    onRetry: () => retried = true,
                  ),
                  const MasteryBandBadge(
                    band: MasteryBand.mastered,
                    scorePercentage: 92,
                  ),
                ],
              ),
            ),
          ),
          const Size(800, 900),
        ),
      ),
    );

    expect(find.text('Loading courses...'), findsOneWidget);
    expect(find.text('No courses yet'), findsOneWidget);
    expect(find.text('Could not reach server.'), findsOneWidget);
    expect(find.text('Mastered · 92%'), findsOneWidget);

    await tester.ensureVisible(find.text('Join course'));
    await tester.tap(find.text('Join course'));
    await tester.ensureVisible(find.text('Try again'));
    await tester.tap(find.text('Try again'));
    expect(actionCalled, isTrue);
    expect(retried, isTrue);
  });
}
