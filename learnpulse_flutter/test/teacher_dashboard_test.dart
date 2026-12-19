// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_route.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/app_colors.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/teacher_dashboard/data/fixtures/mock_teacher_dashboard_fixtures.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/serverpod_teacher_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/cohort_analytics.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/teacher_course_overview.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/teacher_dashboard_data.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/teacher_student_record.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/repositories/teacher_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/presentation/controllers/teacher_dashboard_controller.dart';
import 'package:learnpulse/features/teacher_dashboard/presentation/screens/teacher_dashboard_screen.dart';
import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;

import 'helpers/fake_auth_gateway.dart';

class _ConfigurableTeacherRepository implements TeacherDashboardRepository {
  _ConfigurableTeacherRepository({
    this.shouldFail = false,
    this.returnEmpty = false,
  });

  bool shouldFail;
  bool returnEmpty;
  bool failOnRefresh = false;
  int dashboardCalls = 0;

  final _mock = MockTeacherDashboardRepository();

  @override
  Future<TeacherDashboardData> getDashboard({String? courseId}) async {
    dashboardCalls += 1;
    if (shouldFail || (failOnRefresh && dashboardCalls > 1)) {
      throw StateError('Simulated teacher backend failure');
    }
    if (returnEmpty) {
      return TeacherDashboardData(
        profile: MockTeacherDashboardFixtures.buildProfile(),
        courses: const [],
        analytics: const TeacherClassAnalyticsSummary(
          metrics: TeacherCohortMetrics(
            activeCoursesCount: 0,
            totalStudentsCount: 0,
            studentsRequiringAttention: 0,
            cohortAverageMasteryPercent: 0,
            cohortMasteryDeltaPercent: 0,
            assessmentCompletionPercent: 0,
            overallBand: MasteryBand.unassessed,
            bandDistribution: {},
          ),
          trends: [],
          conceptBottlenecks: [],
        ),
        students: const [],
        isDevelopmentFixture: true,
      );
    }
    return _mock.getDashboard(courseId: courseId);
  }

  @override
  Future<TeacherClassAnalyticsSummary> getClassAnalytics({
    String? courseId,
  }) => _mock.getClassAnalytics(courseId: courseId);

  @override
  Future<TeacherCourseOverview> getCourseOverview(String courseId) =>
      _mock.getCourseOverview(courseId);

  @override
  Future<List<TeacherStudentSummary>> getCourseStudents({
    String? courseId,
    String? query,
    StudentRiskFilter filter = StudentRiskFilter.all,
  }) => _mock.getCourseStudents(
    courseId: courseId,
    query: query,
    filter: filter,
  );

  @override
  Future<StudentPerformanceDetail> getStudentPerformanceDetails({
    required String studentId,
    required String courseId,
  }) => _mock.getStudentPerformanceDetails(
    studentId: studentId,
    courseId: courseId,
  );

  @override
  Future<List<TeacherCourseSummary>> getTeacherCourses() =>
      _mock.getTeacherCourses();
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  AuthController createAuthenticatedAuth() {
    final gateway = FakeAuthGateway(
      initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(role: AppRole.teacher),
      sessionInitiallyValid: true,
      verifiedRole: AppRole.teacher,
    );
    final auth = AuthController(gateway: gateway);
    addTearDown(() {
      auth.dispose();
      gateway.dispose();
    });
    return auth;
  }

  group('TeacherDashboard repository & controller', () {
    test(
      'mock repository supports course filtering, student search, and drill-downs',
      () async {
        final repo = MockTeacherDashboardRepository();

        final dashboard = await repo.getDashboard();
        expect(dashboard.isDevelopmentFixture, isTrue);
        expect(dashboard.courses, hasLength(3));
        expect(dashboard.students, hasLength(6));

        final scoped = await repo.getDashboard(courseId: 'cs-312');
        expect(scoped.selectedCourseId, 'cs-312');
        expect(scoped.analytics.metrics.totalStudentsCount, 28);

        final atRisk = await repo.getCourseStudents(
          filter: StudentRiskFilter.atRisk,
        );
        expect(atRisk.every((s) => s.needsAttention), isTrue);

        final search = await repo.getCourseStudents(query: 'Maya');
        expect(search, hasLength(1));
        expect(search.first.displayName, 'Maya Lin');

        final overview = await repo.getCourseOverview('cs-204');
        expect(overview.course.code, 'CS 204');
        expect(overview.topBottleneckConcept, isNotEmpty);

        final studentDetail = await repo.getStudentPerformanceDetails(
          studentId: 'stu-101',
          courseId: 'cs-312',
        );
        expect(studentDetail.conceptScores, isNotEmpty);
        expect(studentDetail.recentAssessments, isNotEmpty);
      },
    );

    test(
      'serverpod repository documents unimplemented teacher endpoints',
      () async {
        final repo = ServerpodTeacherDashboardRepository(
          Client('http://localhost:8080/'),
        );

        await expectLater(repo.getDashboard(), throwsUnimplementedError);
        await expectLater(repo.getTeacherCourses(), throwsUnimplementedError);
        await expectLater(
          repo.getCourseOverview('cs-204'),
          throwsUnimplementedError,
        );
        await expectLater(repo.getClassAnalytics(), throwsUnimplementedError);
        await expectLater(repo.getCourseStudents(), throwsUnimplementedError);
        await expectLater(
          repo.getStudentPerformanceDetails(
            studentId: 'stu-101',
            courseId: 'cs-312',
          ),
          throwsUnimplementedError,
        );
      },
    );

    test(
      'controller manages loading, error retry, refresh warning, scoping, and empty state',
      () async {
        final repo = _ConfigurableTeacherRepository(shouldFail: true);
        final controller = TeacherDashboardController(repository: repo);
        addTearDown(controller.dispose);

        await controller.load();
        expect(controller.status, TeacherDashboardStatus.error);

        repo.shouldFail = false;
        await controller.load();
        expect(controller.status, TeacherDashboardStatus.loaded);
        expect(controller.filteredStudents, hasLength(6));

        await controller.selectCourse('cs-312');
        expect(controller.selectedCourseId, 'cs-312');
        expect(
          controller.filteredStudents.every((s) => s.courseId == 'cs-312'),
          isTrue,
        );

        await controller.updateRiskFilter(StudentRiskFilter.atRisk);
        expect(
          controller.filteredStudents.every((s) => s.needsAttention),
          isTrue,
        );

        repo.failOnRefresh = true;
        await controller.load(refresh: true);
        expect(controller.status, TeacherDashboardStatus.loaded);
        expect(controller.data?.partialWarnings, isNotEmpty);

        repo.failOnRefresh = false;
        repo.returnEmpty = true;
        await controller.load();
        expect(controller.status, TeacherDashboardStatus.empty);
      },
    );
  });

  group('TeacherDashboardScreen widget tests', () {
    testWidgets(
      'integrates with AppShell and renders all teacher dashboard sections',
      (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final authController = createAuthenticatedAuth();
        final router = AppRouter(
          initialRole: AppWorkspaceRole.teacher,
          initialRoute: AppRoute.teacherDashboard,
        );
        final themeController = ThemeController();
        final teacherController = TeacherDashboardController(
          repository: MockTeacherDashboardRepository(),
        );
        addTearDown(() {
          router.dispose();
          themeController.dispose();
          teacherController.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            router: router,
            themeController: themeController,
            teacherDashboardController: teacherController,
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey('teacher_dev_fixture_banner')),
          findsOneWidget,
        );
        expect(
          find.text('Instructor Overview · Dr. Elena Rostova'),
          findsOneWidget,
        );
        expect(find.text('Cohort Mastery & Completion Trend'), findsOneWidget);
        expect(find.text('Course Overview'), findsOneWidget);
        expect(
          find.text('Class Analytics · Concept Bottlenecks'),
          findsOneWidget,
        );
        expect(
          find.text('Student Management & Performance Roster'),
          findsOneWidget,
        );

        // Filter by At Risk chip and inspect Jordan Reyes.
        await tester.ensureVisible(
          find.byKey(const ValueKey('teacher_filter_atRisk')),
        );
        await tester.tap(find.byKey(const ValueKey('teacher_filter_atRisk')));
        await tester.pumpAndSettle();

        expect(find.text('Jordan Reyes'), findsOneWidget);
        expect(find.text('Sofia Alvarez'), findsNothing);

        await tester.ensureVisible(find.text('Jordan Reyes'));
        await tester.tap(find.text('Jordan Reyes'));
        await tester.pumpAndSettle();

        expect(find.text('Concept Breakdown'), findsOneWidget);
        expect(find.text('Recent Graded Assessments'), findsOneWidget);
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // Inspect course overview dialog.
        await tester.ensureVisible(find.text('Algorithms & Graph Theory'));
        await tester.tap(find.text('Algorithms & Graph Theory'));
        await tester.pumpAndSettle();

        expect(find.text('Top Cohort Bottleneck'), findsOneWidget);
        expect(find.text('Latest Source PDF'), findsOneWidget);
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'handles search empty state, error retry, and empty courses state',
      (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1280, 860);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final repo = _ConfigurableTeacherRepository(shouldFail: true);
        final controller = TeacherDashboardController(repository: repo);
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: TeacherDashboardScreen(
                controller: controller,
                onNavigate: (_) {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Could not load teacher dashboard'), findsOneWidget);

        repo.shouldFail = false;
        await tester.tap(find.text('Try again'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(const ValueKey('teacher_student_search_field')),
        );
        await tester.enterText(
          find.byKey(const ValueKey('teacher_student_search_field')),
          'nonexistent-learner',
        );
        await tester.pumpAndSettle();

        expect(find.text('No matching students'), findsOneWidget);
        await tester.ensureVisible(find.text('Reset filters'));
        await tester.tap(find.text('Reset filters'));
        await tester.pumpAndSettle();

        expect(find.text('Jordan Reyes'), findsOneWidget);
      },
    );

    testWidgets(
      'renders empty state when teacher has no managed courses',
      (tester) async {
        final repo = _ConfigurableTeacherRepository(returnEmpty: true);
        final controller = TeacherDashboardController(repository: repo);
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: TeacherDashboardScreen(
                controller: controller,
                onNavigate: (_) {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('No courses assigned yet'), findsOneWidget);
      },
    );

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
        final router = AppRouter(
          initialRole: AppWorkspaceRole.teacher,
          initialRoute: AppRoute.teacherDashboard,
        );
        final controller = TeacherDashboardController(
          repository: MockTeacherDashboardRepository(),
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
              teacherDashboardController: controller,
            ),
          );
          await tester.pumpAndSettle();
          expect(
            find.text('Instructor Overview · Dr. Elena Rostova'),
            findsOneWidget,
          );
        }
      },
    );
  });
}
