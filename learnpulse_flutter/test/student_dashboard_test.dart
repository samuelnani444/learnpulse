// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/app_colors.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/student_dashboard/data/fixtures/mock_student_dashboard_fixtures.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/serverpod_student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/course_summary.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/mastery_overview.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/student_dashboard_data.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/student_profile.dart';
import 'package:learnpulse/features/student_dashboard/domain/repositories/student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/presentation/controllers/student_dashboard_controller.dart';
import 'package:learnpulse/features/student_dashboard/presentation/screens/student_dashboard_screen.dart';
import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;

import 'helpers/fake_auth_gateway.dart';

class _ConfigurableDashboardRepository implements StudentDashboardRepository {
  _ConfigurableDashboardRepository({
    this.shouldFail = false,
    this.returnEmpty = false,
  });

  bool shouldFail;
  bool returnEmpty;
  bool failOnRefresh = false;
  int dashboardCalls = 0;

  @override
  Future<StudentDashboardData> getDashboard() async {
    dashboardCalls += 1;
    if (shouldFail || (failOnRefresh && dashboardCalls > 1)) {
      throw StateError('Simulated backend failure');
    }
    if (returnEmpty) {
      return StudentDashboardData(
        profile: MockStudentDashboardFixtures.buildProfile(),
        overview: const LearningOverviewMetrics(
          enrolledCoursesCount: 0,
          overallProgressPercent: 0,
          averageMasteryPercent: 0,
          overallBand: MasteryBand.unassessed,
          masteryDeltaPercent: 0,
          bandDistribution: {},
        ),
        enrolledCourses: const [],
        upcomingAssessments: const [],
        recentActivities: const [],
        weakConcepts: const [],
        recommendations: const [],
        progressTrends: const [],
        isDevelopmentFixture: true,
      );
    }
    return MockStudentDashboardFixtures.buildDashboard();
  }

  @override
  Future<CourseDetailSummary> getCourseDetails(String courseId) async {
    return MockStudentDashboardFixtures.buildCourseDetail(courseId);
  }

  @override
  Future<List<EnrolledCourseSummary>> getMyCourses() async =>
      MockStudentDashboardFixtures.buildCourses();

  @override
  Future<StudentProfileSummary> getMyProfile() async =>
      MockStudentDashboardFixtures.buildProfile();

  @override
  Future<LearningOverviewMetrics> getMyMastery() async =>
      MockStudentDashboardFixtures.buildOverview();

  @override
  Future<List<ProgressTrendPoint>> getProgressTrends() async =>
      MockStudentDashboardFixtures.buildProgressTrends(DateTime.now());

  @override
  Future<List<WeakConceptItem>> getWeakConcepts() async =>
      MockStudentDashboardFixtures.buildWeakConcepts();
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  AuthController createAuthenticatedAuth() {
    final gateway = FakeAuthGateway(
      initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
      sessionInitiallyValid: true,
    );
    final auth = AuthController(gateway: gateway);
    addTearDown(() {
      auth.dispose();
      gateway.dispose();
    });
    return auth;
  }

  group('StudentDashboard repository & controller', () {
    test(
      'mock repository provides complete fixture data and course detail',
      () async {
        final repo = MockStudentDashboardRepository();
        final dashboard = await repo.getDashboard();

        expect(dashboard.isDevelopmentFixture, isTrue);
        expect(dashboard.enrolledCourses, hasLength(3));
        expect(dashboard.upcomingAssessments, isNotEmpty);
        expect(dashboard.recentActivities, isNotEmpty);
        expect(dashboard.weakConcepts, isNotEmpty);
        expect(dashboard.recommendations, isNotEmpty);
        expect(dashboard.progressTrends, hasLength(6));

        final detail = await repo.getCourseDetails('math-210');
        expect(detail.course.code, 'MATH 210');
        expect(detail.conceptHighlights, isNotEmpty);
      },
    );

    test('serverpod repository documents unimplemented endpoints', () async {
      final repo = ServerpodStudentDashboardRepository(
        Client('http://localhost:8080/'),
      );

      await expectLater(repo.getDashboard(), throwsUnimplementedError);
      await expectLater(repo.getMyProfile(), throwsUnimplementedError);
      await expectLater(repo.getMyCourses(), throwsUnimplementedError);
      await expectLater(
        repo.getCourseDetails('cs-204'),
        throwsUnimplementedError,
      );
      await expectLater(repo.getMyMastery(), throwsUnimplementedError);
      await expectLater(repo.getProgressTrends(), throwsUnimplementedError);
      await expectLater(repo.getWeakConcepts(), throwsUnimplementedError);
    });

    test(
      'controller transitions across loading, error, retry, empty, and refresh warning',
      () async {
        final repo = _ConfigurableDashboardRepository(shouldFail: true);
        final controller = StudentDashboardController(repository: repo);
        addTearDown(controller.dispose);

        await controller.load();
        expect(controller.status, StudentDashboardStatus.error);
        expect(controller.errorMessage, isNotNull);

        repo.shouldFail = false;
        await controller.load();
        expect(controller.status, StudentDashboardStatus.loaded);
        expect(controller.data?.enrolledCourses, hasLength(3));

        // Refresh failure preserves loaded content with a partial warning.
        repo.failOnRefresh = true;
        await controller.load(refresh: true);
        expect(controller.status, StudentDashboardStatus.loaded);
        expect(controller.data?.partialWarnings, isNotEmpty);

        // Empty dataset transitions to empty state.
        repo.failOnRefresh = false;
        repo.returnEmpty = true;
        await controller.load();
        expect(controller.status, StudentDashboardStatus.empty);
      },
    );
  });

  group('StudentDashboardScreen widget tests', () {
    testWidgets(
      'renders loading, error with retry, and loaded dashboard sections',
      (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final repo = _ConfigurableDashboardRepository(shouldFail: true);
        final controller = StudentDashboardController(repository: repo);
        final authController = createAuthenticatedAuth();
        final router = AppRouter();
        final themeController = ThemeController();
        addTearDown(() {
          controller.dispose();
          router.dispose();
          themeController.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            router: router,
            themeController: themeController,
            studentDashboardController: controller,
          ),
        );
        await tester.pumpAndSettle();

        // Error state and retry button shown.
        expect(find.text('Could not load student dashboard'), findsOneWidget);
        repo.shouldFail = false;
        await tester.tap(find.text('Try again'));
        await tester.pumpAndSettle();

        // Loaded dashboard sections + development fixture notice.
        expect(
          find.byKey(const ValueKey('dev_fixture_banner')),
          findsOneWidget,
        );
        expect(find.text('Welcome back, Maya Lin'), findsOneWidget);
        expect(find.text('Enrolled Courses'), findsNWidgets(2));
        expect(find.text('Data Structures & Algorithms'), findsOneWidget);
        expect(find.text('Upcoming Assessments'), findsOneWidget);
        expect(find.text('Concepts Needing Attention'), findsOneWidget);
        expect(find.text('Recommended Learning Activities'), findsOneWidget);
        expect(find.text('Recent Learning Activity'), findsOneWidget);

        // Inspect course details dialog.
        await tester.ensureVisible(find.text('Data Structures & Algorithms'));
        await tester.tap(find.text('Data Structures & Algorithms'));
        await tester.pumpAndSettle();
        expect(find.text('Key Concepts'), findsOneWidget);
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets('renders empty state when student has no enrollments', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 820);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final repo = _ConfigurableDashboardRepository(returnEmpty: true);
      final controller = StudentDashboardController(repository: repo);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: StudentDashboardScreen(
              controller: controller,
              onNavigate: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Your dashboard is ready for your first course'),
        findsOneWidget,
      );
    });

    testWidgets('renders loading spinner while fetching dashboard', (
      tester,
    ) async {
      final repo = MockStudentDashboardRepository(
        simulatedDelay: const Duration(milliseconds: 200),
      );
      final controller = StudentDashboardController(repository: repo);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: StudentDashboardScreen(
              controller: controller,
              onNavigate: (_) {},
            ),
          ),
        ),
      );

      expect(
        find.text('Loading your student learning overview...'),
        findsOneWidget,
      );
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
      expect(find.text('Welcome back, Maya Lin'), findsOneWidget);
    });

    testWidgets(
      'renders responsively on desktop, tablet, mobile and dark theme',
      (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final authController = createAuthenticatedAuth();
        final themeController = ThemeController(initialMode: ThemeMode.dark);
        final router = AppRouter();
        final controller = StudentDashboardController(
          repository: MockStudentDashboardRepository(),
        );
        addTearDown(() {
          themeController.dispose();
          router.dispose();
          controller.dispose();
        });

        for (final size in const [
          Size(1440, 900),
          Size(900, 1024),
          Size(390, 844),
        ]) {
          tester.view.physicalSize = size;
          await tester.pumpWidget(
            LearnPulseApp(
              authController: authController,
              router: router,
              themeController: themeController,
              studentDashboardController: controller,
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Welcome back, Maya Lin'), findsOneWidget);
        }

        // Verify student profile menu sign-out action logs user out cleanly.
        tester.view.physicalSize = const Size(1280, 840);
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('student_account_menu_button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sign out').last);
        await tester.pumpAndSettle();

        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
      },
    );
  });
}
