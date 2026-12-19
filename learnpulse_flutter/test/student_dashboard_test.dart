import 'dart:async';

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
import 'package:learnpulse/features/student_dashboard/data/mappers/student_dashboard_dto_mapper.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/serverpod_student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/assessment_preview.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/course_summary.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/learning_activity.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/mastery_overview.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/student_dashboard_data.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/student_dashboard_error.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/student_profile.dart';
import 'package:learnpulse/features/student_dashboard/domain/repositories/student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/presentation/controllers/student_dashboard_controller.dart';
import 'package:learnpulse/features/student_dashboard/presentation/screens/student_dashboard_screen.dart';
import 'package:learnpulse_client/learnpulse_client.dart'
    show
        AppRole,
        Client,
        CourseDetailDto,
        DashboardErrorReason,
        DashboardException,
        EnrolledCourseSummaryDto,
        LearningActivityDto,
        LearningOverviewMetricsDto,
        PaginatedActivitiesDto,
        ProgressTrendPointDto,
        RecommendedActivityDto,
        ServerpodClientUnauthorized,
        StudentDashboardDto,
        StudentProfileDto,
        UpcomingAssessmentDto,
        WeakConceptItemDto;
import 'package:learnpulse_client/learnpulse_client.dart'
    as client_dto
    show
        AssessmentScheduleStatus,
        LearningActivityType,
        MasteryBand,
        RecommendationPriority,
        RecommendedActivityKind;
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import 'helpers/fake_auth_gateway.dart';

class _FakeDashboardClient extends Client {
  _FakeDashboardClient() : super('http://localhost:8080/');

  final List<({String endpoint, String method, Map<String, dynamic> args})>
  calls = [];
  final Map<String, Future<dynamic> Function(Map<String, dynamic> args)>
  handlers = {};

  @override
  Future<T> callServerEndpoint<T>(
    String endpoint,
    String method,
    Map<String, dynamic> args, {
    bool authenticated = true,
  }) async {
    calls.add((endpoint: endpoint, method: method, args: args));
    final key = '$endpoint.$method';
    final handler = handlers[key];
    if (handler == null) {
      throw UnimplementedError('No fake handler registered for $key');
    }
    return (await handler(args)) as T;
  }
}

class _SwitchableStudentAuthGateway extends FakeAuthGateway {
  _SwitchableStudentAuthGateway();

  String activeUserKey = 'student-a';
  String activeAuthUserId = '01944c9b-2c45-7000-8000-0000000000a1';

  void configureStudent({
    required String userKey,
    required String authUserId,
  }) {
    activeUserKey = userKey;
    activeAuthUserId = authUserId;
    verifiedRole = AppRole.student;
    onboardingComplete = true;
  }

  @override
  Future<AuthSuccess> finishOtpLogin({required String otpLoginToken}) async {
    return (await super.finishOtpLogin(otpLoginToken: otpLoginToken)).copyWith(
      token: 'jwt-$activeUserKey',
      refreshToken: 'refresh-$activeUserKey',
      authUserId: UuidValue.fromString(activeAuthUserId),
    );
  }
}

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
  Future<PaginatedLearningActivities> getRecentActivities({
    int limit = 10,
    int offset = 0,
  }) async {
    final all = MockStudentDashboardFixtures.buildRecentActivities(
      DateTime.now(),
    );
    final safeOffset = offset.clamp(0, all.length);
    final items = all.skip(safeOffset).take(limit).toList();
    return PaginatedLearningActivities(
      items: items,
      limit: limit,
      offset: safeOffset,
      totalCount: all.length,
      hasMore: safeOffset + items.length < all.length,
    );
  }

  @override
  Future<List<UpcomingAssessmentItem>> getUpcomingAssessments() async =>
      MockStudentDashboardFixtures.buildUpcomingAssessments(DateTime.now());

  @override
  Future<LearningOverviewMetrics> getLearningSummary() async =>
      MockStudentDashboardFixtures.buildOverview();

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

    test(
      'serverpod repository maps all dashboard, progress, course, and profile RPCs with zero mock fallback',
      () async {
        final fakeClient = _FakeDashboardClient();
        final now = DateTime.utc(2026, 12, 19, 10);
        const courseId = '11111111-1111-4111-8111-111111111101';

        final sampleCourse = EnrolledCourseSummaryDto(
          courseId: courseId,
          code: 'CS201',
          title: 'Data Structures & Algorithms',
          instructorName: 'Dr. Grace Hopper',
          completionPercent: 42.5,
          averageMasteryPercent: 68.0,
          masteryBand: client_dto.MasteryBand.developing,
          totalConcepts: 14,
          masteredConcepts: 6,
          upcomingAssessmentCount: 1,
        );
        final sampleOverview = LearningOverviewMetricsDto(
          enrolledCoursesCount: 1,
          overallProgressPercent: 42.5,
          averageMasteryPercent: 68.0,
          overallBand: client_dto.MasteryBand.developing,
          masteryDeltaPercent: 5.0,
          bandDistribution: {'developing': 2, 'mastered': 1},
        );
        final sampleActivity = LearningActivityDto(
          id: 'act-1',
          type: client_dto.LearningActivityType.assessmentCompleted,
          title: 'Submitted Graph Traversal Quiz',
          courseCode: 'CS201',
          occurredAt: now.subtract(const Duration(hours: 2)),
          outcomeSummary: 'Score 74%',
        );
        final sampleAssessment = UpcomingAssessmentDto(
          assessmentId: '22222222-2222-4222-8222-222222222201',
          title: 'Midterm Trees & Heaps',
          courseId: courseId,
          courseCode: 'CS201',
          courseTitle: 'Data Structures & Algorithms',
          dueAt: now.add(const Duration(days: 2)),
          status: client_dto.AssessmentScheduleStatus.dueSoon,
          questionCount: 12,
          estimatedMinutes: 25,
        );
        final sampleWeak = WeakConceptItemDto(
          conceptId: '33333333-3333-4333-8333-333333333301',
          title: 'AVL Tree Rotations',
          courseId: courseId,
          courseCode: 'CS201',
          masteryPercent: 38.0,
          confidencePercent: 55.0,
          band: client_dto.MasteryBand.critical,
          suggestedAction: 'Review LL/RR balancing',
          targetRouteHint: 'recovery',
        );
        final sampleTrend = ProgressTrendPointDto(
          label: 'Wk 1',
          recordedAt: now.subtract(const Duration(days: 7)),
          masteryPercent: 62.0,
          completionPercent: 35.0,
        );
        final sampleRec = RecommendedActivityDto(
          id: 'rec-1',
          title: 'Practice AVL Balancing',
          conceptName: 'AVL Tree Rotations',
          courseCode: 'CS201',
          kind: client_dto.RecommendedActivityKind.prerequisiteRecovery,
          priority: client_dto.RecommendationPriority.high,
          estimatedMinutes: 20,
          rationale: 'Prerequisite for Red-Black trees.',
          actionLabel: 'Open Recovery',
        );

        fakeClient.handlers['studentDashboard.getDashboard'] = (_) async =>
            StudentDashboardDto(
              profile: StudentProfileDto(
                displayName: 'Maya Lin',
                institution: 'State University',
                program: 'B.S. Computer Science',
                yearOfStudy: 2,
                createdAt: now,
                updatedAt: now,
              ),
              overview: sampleOverview,
              enrolledCourses: [sampleCourse],
              upcomingAssessments: [sampleAssessment],
              recentActivities: [sampleActivity],
              weakConcepts: [sampleWeak],
              recommendations: [sampleRec],
              progressTrends: [sampleTrend],
            );
        fakeClient.handlers['studentDashboard.getRecentActivities'] =
            (args) async => PaginatedActivitiesDto(
              items: [sampleActivity],
              limit: args['limit'] as int,
              offset: args['offset'] as int,
              totalCount: 15,
              hasMore: true,
            );
        fakeClient.handlers['studentDashboard.getUpcomingAssessments'] =
            (_) async => [sampleAssessment];
        fakeClient.handlers['studentDashboard.getLearningSummary'] =
            (_) async => sampleOverview;
        fakeClient.handlers['studentProfile.getMyProfile'] = (_) async =>
            StudentProfileDto(
              displayName: 'Maya Lin',
              institution: 'State University',
              program: 'B.S. Computer Science',
              yearOfStudy: 2,
              createdAt: now,
              updatedAt: now,
            );
        fakeClient.handlers['course.getMyCourses'] = (_) async => [
          sampleCourse,
        ];
        fakeClient.handlers['course.getCourseDetails'] = (_) async =>
            CourseDetailDto(
              course: sampleCourse,
              description: 'Core trees and graphs.',
              conceptHighlights: ['AVL Rotations', 'BFS/DFS'],
              recentMilestone: 'Completed Module 3',
              activeRecoveryTaskCount: 1,
            );
        fakeClient.handlers['learningProgress.getMyMastery'] = (_) async =>
            sampleOverview;
        fakeClient.handlers['learningProgress.getProgressTrends'] = (_) async =>
            [sampleTrend];
        fakeClient.handlers['learningProgress.getWeakConcepts'] = (_) async => [
          sampleWeak,
        ];

        final repo = ServerpodStudentDashboardRepository(
          fakeClient,
          userIdProvider: () => 'auth-user-1',
          emailProvider: () => 'maya@school.edu',
        );

        final dashboard = await repo.getDashboard();
        expect(dashboard.isDevelopmentFixture, isFalse);
        expect(dashboard.profile.userId, 'auth-user-1');
        expect(dashboard.profile.email, 'maya@school.edu');
        expect(dashboard.profile.displayName, 'Maya Lin');
        expect(
          dashboard.profile.academicTrack,
          'B.S. Computer Science',
        );
        expect(dashboard.profile.termLabel, 'Year 2');
        expect(dashboard.overview.bandDistribution[MasteryBand.developing], 2);
        expect(dashboard.enrolledCourses.single.code, 'CS201');
        expect(
          dashboard.upcomingAssessments.single.title,
          'Midterm Trees & Heaps',
        );
        expect(
          dashboard.recentActivities.single.title,
          'Submitted Graph Traversal Quiz',
        );
        expect(dashboard.weakConcepts.single.title, 'AVL Tree Rotations');
        expect(
          dashboard.recommendations.single.title,
          'Practice AVL Balancing',
        );
        expect(dashboard.progressTrends.single.label, 'Wk 1');

        final page = await repo.getRecentActivities(limit: 10, offset: 0);
        expect(page.totalCount, 15);
        expect(page.hasMore, isTrue);
        expect(page.items, hasLength(1));

        final upcoming = await repo.getUpcomingAssessments();
        expect(upcoming.single.courseCode, 'CS201');

        final summary = await repo.getLearningSummary();
        expect(summary.enrolledCoursesCount, 1);

        final profile = await repo.getMyProfile();
        expect(profile.displayName, 'Maya Lin');

        final myCourses = await repo.getMyCourses();
        expect(myCourses.single.courseId, courseId);

        final detail = await repo.getCourseDetails('  $courseId  ');
        expect(detail.recentMilestone, 'Completed Module 3');
        expect(
          fakeClient.calls
              .firstWhere((c) => c.method == 'getCourseDetails')
              .args['courseId'],
          courseId,
        );

        final mastery = await repo.getMyMastery();
        expect(mastery.overallBand, MasteryBand.developing);

        final trends = await repo.getProgressTrends();
        expect(trends.single.masteryPercent, 62.0);

        final weak = await repo.getWeakConcepts();
        expect(weak.single.band, MasteryBand.critical);

        // No client-supplied user IDs are ever sent to backend endpoints.
        for (final call in fakeClient.calls) {
          expect(call.args.containsKey('userId'), isFalse);
          expect(call.args.containsKey('studentId'), isFalse);
        }
      },
    );

    test(
      'mapper handles nullable profile and unassessed mastery bands cleanly',
      () {
        final mapped = StudentDashboardDtoMapper.fromDashboardDto(
          StudentDashboardDto(
            profile: null,
            overview: LearningOverviewMetricsDto(
              enrolledCoursesCount: 1,
              overallProgressPercent: 0,
              averageMasteryPercent: 0,
              overallBand: client_dto.MasteryBand.unassessed,
              masteryDeltaPercent: 0,
              bandDistribution: const {},
            ),
            enrolledCourses: [
              EnrolledCourseSummaryDto(
                courseId: '11111111-1111-4111-8111-111111111101',
                code: 'MATH101',
                title: 'Calculus I',
                instructorName: 'Prof. Euler',
                completionPercent: 0,
                averageMasteryPercent: 0,
                masteryBand: client_dto.MasteryBand.unassessed,
                totalConcepts: 0,
                masteredConcepts: 0,
                upcomingAssessmentCount: 0,
              ),
            ],
            upcomingAssessments: const [],
            recentActivities: const [],
            weakConcepts: const [],
            recommendations: const [],
            progressTrends: const [],
          ),
          email: 'new.student@school.edu',
        );

        expect(mapped.profile.displayName, 'new.student');
        expect(mapped.profile.academicTrack, 'Enrolled Student');
        expect(mapped.profile.termLabel, '');
        expect(mapped.overview.overallBand, MasteryBand.unassessed);
        expect(
          mapped.enrolledCourses.single.masteryBand,
          MasteryBand.unassessed,
        );
        expect(mapped.enrolledCourses, hasLength(1));
      },
    );

    test(
      'serverpod repository validates inputs, maps exceptions, and triggers onUnauthorized on 401',
      () async {
        final fakeClient = _FakeDashboardClient();
        var unauthorizedCount = 0;

        final repo = ServerpodStudentDashboardRepository(
          fakeClient,
          onUnauthorized: () async => unauthorizedCount += 1,
        );

        // Client-side validation catches invalid UUID / pagination bounds before RPC.
        await expectLater(
          repo.getCourseDetails('not-a-uuid'),
          throwsA(
            isA<StudentDashboardRepositoryException>().having(
              (e) => e.kind,
              'kind',
              DashboardFailureKind.invalidInput,
            ),
          ),
        );
        await expectLater(
          repo.getRecentActivities(limit: 51, offset: 0),
          throwsA(isA<StudentDashboardRepositoryException>()),
        );
        expect(fakeClient.calls, isEmpty);

        // DashboardException maps deterministically without mock fallback.
        fakeClient.handlers['studentDashboard.getDashboard'] = (_) async {
          throw DashboardException(
            reason: DashboardErrorReason.forbidden,
            message: 'Student role required.',
          );
        };
        await expectLater(
          repo.getDashboard(),
          throwsA(
            isA<StudentDashboardRepositoryException>()
                .having((e) => e.kind, 'kind', DashboardFailureKind.forbidden)
                .having(
                  (e) => e.userMessage,
                  'userMessage',
                  'Student role required.',
                ),
          ),
        );

        // ServerpodClientUnauthorized triggers onUnauthorized callback.
        fakeClient.handlers['studentDashboard.getDashboard'] = (_) async {
          throw ServerpodClientUnauthorized();
        };
        await expectLater(
          repo.getDashboard(),
          throwsA(
            isA<StudentDashboardRepositoryException>().having(
              (e) => e.isUnauthorized,
              'isUnauthorized',
              isTrue,
            ),
          ),
        );
        expect(unauthorizedCount, 1);
      },
    );

    test(
      'controller paginates recent activities, handles page error safely, and discards stale loads',
      () async {
        final fakeClient = _FakeDashboardClient();
        final now = DateTime.utc(2026, 12, 19, 10);

        final firstPageCompleter = Completer<StudentDashboardDto>();
        final secondPageCompleter = Completer<StudentDashboardDto>();
        var callIndex = 0;

        fakeClient.handlers['studentDashboard.getDashboard'] = (_) {
          callIndex += 1;
          return callIndex == 1
              ? firstPageCompleter.future
              : secondPageCompleter.future;
        };

        final controller = StudentDashboardController(
          repository: ServerpodStudentDashboardRepository(fakeClient),
        );
        addTearDown(controller.dispose);

        // Fire initial load then trigger superseding refresh; slow response must be discarded.
        final slowLoad = controller.load();
        final fastLoad = controller.load(refresh: true);

        secondPageCompleter.complete(
          StudentDashboardDto(
            profile: StudentProfileDto(
              displayName: 'Latest User',
              createdAt: now,
              updatedAt: now,
            ),
            overview: LearningOverviewMetricsDto(
              enrolledCoursesCount: 1,
              overallProgressPercent: 20,
              averageMasteryPercent: 0,
              overallBand: client_dto.MasteryBand.unassessed,
              masteryDeltaPercent: 0,
              bandDistribution: const {},
            ),
            enrolledCourses: [
              EnrolledCourseSummaryDto(
                courseId: '11111111-1111-4111-8111-111111111101',
                code: 'NEW200',
                title: 'Fresh Course',
                instructorName: 'Prof. New',
                completionPercent: 20,
                averageMasteryPercent: 0,
                masteryBand: client_dto.MasteryBand.unassessed,
                totalConcepts: 2,
                masteredConcepts: 0,
                upcomingAssessmentCount: 0,
              ),
            ],
            upcomingAssessments: const [],
            recentActivities: List.generate(
              10,
              (index) => LearningActivityDto(
                id: 'act-$index',
                type: client_dto.LearningActivityType.lessonReviewed,
                title: 'Reviewed Item $index',
                courseCode: 'NEW200',
                occurredAt: now.subtract(Duration(minutes: index)),
                outcomeSummary: 'Done',
              ),
            ),
            weakConcepts: const [],
            recommendations: const [],
            progressTrends: const [],
          ),
        );
        await fastLoad;

        firstPageCompleter.complete(
          StudentDashboardDto(
            profile: StudentProfileDto(
              displayName: 'Stale User',
              createdAt: now,
              updatedAt: now,
            ),
            overview: LearningOverviewMetricsDto(
              enrolledCoursesCount: 0,
              overallProgressPercent: 0,
              averageMasteryPercent: 0,
              overallBand: client_dto.MasteryBand.unassessed,
              masteryDeltaPercent: 0,
              bandDistribution: const {},
            ),
            enrolledCourses: const [],
            upcomingAssessments: const [],
            recentActivities: const [],
            weakConcepts: const [],
            recommendations: const [],
            progressTrends: const [],
          ),
        );
        await slowLoad;

        expect(controller.data?.profile.displayName, 'Latest User');
        expect(controller.hasMoreActivities, isTrue);

        // Activity page error preserves initial 10 items and surfaces activitiesError.
        var failPage = true;
        fakeClient.handlers['studentDashboard.getRecentActivities'] =
            (args) async {
              if (failPage) {
                throw DashboardException(
                  reason: DashboardErrorReason.invalidInput,
                  message: 'Temporary pagination issue',
                );
              }
              return PaginatedActivitiesDto(
                items: [
                  LearningActivityDto(
                    id: 'act-10',
                    type: client_dto.LearningActivityType.lessonReviewed,
                    title: 'Enrolled in NEW200',
                    courseCode: 'NEW200',
                    occurredAt: now.subtract(const Duration(days: 1)),
                    outcomeSummary: 'Enrolled',
                  ),
                ],
                limit: args['limit'] as int,
                offset: args['offset'] as int,
                totalCount: 11,
                hasMore: false,
              );
            };

        await controller.loadMoreActivities();
        expect(controller.activitiesError, 'Temporary pagination issue');
        expect(controller.data?.recentActivities, hasLength(10));

        failPage = false;
        await controller.loadMoreActivities();
        expect(controller.activitiesError, isNull);
        expect(controller.data?.recentActivities, hasLength(11));
        expect(controller.data?.recentActivities.last.id, 'act-10');
        expect(controller.hasMoreActivities, isFalse);
      },
    );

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

    testWidgets(
      'production student dashboard hides dev banner, renders unassessed bands truthfully, paginates activities, and isolates users across sign-out',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final gateway = _SwitchableStudentAuthGateway();
        final fakeClient = _FakeDashboardClient();
        final now = DateTime.utc(2026, 12, 19, 12);

        fakeClient.handlers['studentDashboard.getDashboard'] = (_) async {
          if (gateway.activeUserKey == 'student-a') {
            return StudentDashboardDto(
              profile: StudentProfileDto(
                displayName: 'Alice Rivera',
                program: 'B.S. Physics',
                yearOfStudy: 1,
                createdAt: now,
                updatedAt: now,
              ),
              overview: LearningOverviewMetricsDto(
                enrolledCoursesCount: 1,
                overallProgressPercent: 10,
                averageMasteryPercent: 0,
                overallBand: client_dto.MasteryBand.unassessed,
                masteryDeltaPercent: 0,
                bandDistribution: const {},
              ),
              enrolledCourses: [
                EnrolledCourseSummaryDto(
                  courseId: '11111111-1111-4111-8111-111111111101',
                  code: 'PHYS101',
                  title: 'Mechanics Foundations',
                  instructorName: 'Prof. Newton',
                  completionPercent: 10,
                  averageMasteryPercent: 0,
                  masteryBand: client_dto.MasteryBand.unassessed,
                  totalConcepts: 4,
                  masteredConcepts: 0,
                  upcomingAssessmentCount: 0,
                ),
              ],
              upcomingAssessments: const [],
              recentActivities: List.generate(
                10,
                (i) => LearningActivityDto(
                  id: 'alice-act-$i',
                  type: client_dto.LearningActivityType.lessonReviewed,
                  title: 'Alice Activity $i',
                  courseCode: 'PHYS101',
                  occurredAt: now.subtract(Duration(minutes: i)),
                  outcomeSummary: 'Reviewed',
                ),
              ),
              weakConcepts: const [],
              recommendations: const [],
              progressTrends: const [],
            );
          }

          return StudentDashboardDto(
            profile: StudentProfileDto(
              displayName: 'Bob Chen',
              program: 'B.S. Mathematics',
              yearOfStudy: 3,
              createdAt: now,
              updatedAt: now,
            ),
            overview: LearningOverviewMetricsDto(
              enrolledCoursesCount: 1,
              overallProgressPercent: 75,
              averageMasteryPercent: 84,
              overallBand: client_dto.MasteryBand.mastered,
              masteryDeltaPercent: 4,
              bandDistribution: const {'mastered': 4},
            ),
            enrolledCourses: [
              EnrolledCourseSummaryDto(
                courseId: '11111111-1111-4111-8111-111111111202',
                code: 'MATH301',
                title: 'Real Analysis',
                instructorName: 'Prof. Cauchy',
                completionPercent: 75,
                averageMasteryPercent: 84,
                masteryBand: client_dto.MasteryBand.mastered,
                totalConcepts: 4,
                masteredConcepts: 4,
                upcomingAssessmentCount: 0,
              ),
            ],
            upcomingAssessments: const [],
            recentActivities: const [],
            weakConcepts: const [],
            recommendations: const [],
            progressTrends: const [],
          );
        };

        fakeClient.handlers['studentDashboard.getRecentActivities'] =
            (args) async => PaginatedActivitiesDto(
              items: [
                LearningActivityDto(
                  id: 'alice-act-10',
                  type: client_dto.LearningActivityType.lessonReviewed,
                  title: 'Alice Older Enrollment',
                  courseCode: 'PHYS101',
                  occurredAt: now.subtract(const Duration(days: 2)),
                  outcomeSummary: 'Enrolled',
                ),
              ],
              limit: args['limit'] as int,
              offset: args['offset'] as int,
              totalCount: 11,
              hasMore: false,
            );

        final auth = AuthController(
          gateway: gateway,
          resendCooldown: Duration.zero,
        );
        final router = AppRouter();
        final theme = ThemeController();
        final prodRepo = ServerpodStudentDashboardRepository(
          fakeClient,
          onUnauthorized: auth.handleSessionExpired,
          userIdProvider: () => auth.currentAuthInfo?.authUserId.toString(),
          emailProvider: () => auth.signedInEmail,
        );
        addTearDown(() {
          auth.dispose();
          router.dispose();
          theme.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: auth,
            router: router,
            themeController: theme,
            studentDashboardRepository: prodRepo,
          ),
        );
        await tester.pumpAndSettle();

        Future<void> signIn(String email) async {
          await tester.enterText(
            find.byKey(const ValueKey('auth_email_field')),
            email,
          );
          await tester.tap(
            find.byKey(const ValueKey('auth_request_otp_button')),
          );
          await tester.pumpAndSettle();
          await tester.enterText(
            find.byKey(const ValueKey('auth_otp_field')),
            '123456',
          );
          await tester.tap(
            find.byKey(const ValueKey('auth_verify_otp_button')),
          );
          await tester.pumpAndSettle();
        }

        // 1. Alice loads production dashboard cleanly with unassessed metrics & no dev banner.
        gateway.configureStudent(
          userKey: 'student-a',
          authUserId: '01944c9b-2c45-7000-8000-0000000000a1',
        );
        await signIn('alice@school.edu');

        expect(find.byKey(const ValueKey('dev_fixture_banner')), findsNothing);
        expect(find.text('Welcome back, Alice Rivera'), findsOneWidget);
        expect(find.text('Mechanics Foundations'), findsOneWidget);
        expect(find.text('--'), findsWidgets);
        expect(find.text('Not yet assessed'), findsOneWidget);

        // Load older paginated activity page.
        await tester.ensureVisible(
          find.byKey(const ValueKey('student_load_more_activities_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('student_load_more_activities_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Alice Older Enrollment'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('student_load_more_activities_button')),
          findsNothing,
        );

        // 2. Sign out Alice -> sign in Bob -> must never see Alice's cached data.
        await tester.tap(find.byKey(const ValueKey('shell_sign_out_button')));
        await tester.pumpAndSettle();

        gateway.configureStudent(
          userKey: 'student-b',
          authUserId: '01944c9b-2c45-7000-8000-0000000000b2',
        );
        await signIn('bob@school.edu');

        expect(find.text('Welcome back, Bob Chen'), findsOneWidget);
        expect(find.text('Real Analysis'), findsOneWidget);
        expect(find.text('Mechanics Foundations'), findsNothing);
        expect(find.text('Alice Rivera'), findsNothing);

        // 3. 401 on refresh returns user to auth screen cleanly.
        fakeClient.handlers['studentDashboard.getDashboard'] = (_) async {
          throw ServerpodClientUnauthorized();
        };
        await tester.tap(
          find.byKey(const ValueKey('student_dashboard_refresh_button')),
        );
        await tester.pumpAndSettle();

        expect(auth.isAuthenticated, isFalse);
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
        expect(find.textContaining('session has expired'), findsOneWidget);
      },
    );
  });
}
