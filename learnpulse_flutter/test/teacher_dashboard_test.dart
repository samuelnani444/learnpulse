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
import 'package:learnpulse/features/teacher_dashboard/data/mappers/teacher_dashboard_dto_mapper.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/serverpod_teacher_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/cohort_analytics.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/teacher_course_overview.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/teacher_dashboard_data.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/teacher_dashboard_error.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/models/teacher_student_record.dart';
import 'package:learnpulse/features/teacher_dashboard/domain/repositories/teacher_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/presentation/controllers/teacher_dashboard_controller.dart';
import 'package:learnpulse/features/teacher_dashboard/presentation/screens/teacher_dashboard_screen.dart';
import 'package:learnpulse_client/learnpulse_client.dart'
    show
        AppRole,
        AssessmentType,
        AttemptStatus,
        AttemptSummaryDto,
        Client,
        ConceptImprovementDto,
        EnrollmentStatus,
        GapSeverity,
        GapStatus,
        GradingStatus,
        ImprovementCategory,
        KnowledgeGapDto,
        LearningActivityDto,
        PaginatedActivitiesDto,
        PaginatedTeacherStudentsDto,
        ReassessmentStatus,
        ReassessmentSummaryDto,
        RecoveryPlanStatus,
        RecoveryPlanSummaryDto,
        ServerpodClientUnauthorized,
        TeacherAnalyticsErrorReason,
        TeacherAnalyticsException,
        TeacherAssessmentAnalyticsDto,
        TeacherConceptAnalyticsDto,
        TeacherCourseAnalyticsDto,
        TeacherCourseSummaryDto,
        TeacherDashboardDto,
        TeacherImprovementAnalyticsDto,
        TeacherRecoverySummaryDto,
        TeacherStudentDetailDto,
        TeacherStudentRowDto;
import 'package:learnpulse_client/learnpulse_client.dart'
    as client_dto
    show LearningActivityType, MasteryBand;
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import 'helpers/fake_auth_gateway.dart';

class _FakeTeacherDashboardClient extends Client {
  _FakeTeacherDashboardClient() : super('http://localhost:8080/');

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

class _SwitchableTeacherAuthGateway extends FakeAuthGateway {
  _SwitchableTeacherAuthGateway();

  String activeUserKey = 'teacher-a';
  String activeAuthUserId = '01944c9b-2c45-7000-8000-0000000000t1';

  void configureTeacher({
    required String userKey,
    required String authUserId,
  }) {
    activeUserKey = userKey;
    activeAuthUserId = authUserId;
    verifiedRole = AppRole.teacher;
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

  @override
  Future<TeacherClassAnalyticsSummary> getDashboardSummary() =>
      _mock.getDashboardSummary();

  @override
  Future<TeacherCourseSummary> getCourseAnalytics(String courseId) =>
      _mock.getCourseAnalytics(courseId);

  @override
  Future<List<ConceptBottleneckItem>> getCourseConceptAnalytics(
    String courseId,
  ) => _mock.getCourseConceptAnalytics(courseId);

  @override
  Future<PaginatedTeacherStudents> getCourseStudentProgress(
    String courseId, {
    int page = 1,
    int pageSize = 20,
  }) => _mock.getCourseStudentProgress(
    courseId,
    page: page,
    pageSize: pageSize,
  );

  @override
  Future<TeacherImprovementAnalytics> getCourseImprovementAnalytics(
    String courseId,
  ) => _mock.getCourseImprovementAnalytics(courseId);

  @override
  Future<TeacherRecoveryAnalytics> getCourseRecoveryAnalytics(
    String courseId,
  ) => _mock.getCourseRecoveryAnalytics(courseId);

  @override
  Future<TeacherAssessmentAnalytics> getCourseAssessmentAnalytics(
    String courseId,
  ) => _mock.getCourseAssessmentAnalytics(courseId);

  @override
  Future<PaginatedCourseActivities> getRecentCourseActivities(
    String courseId, {
    int limit = 10,
    int offset = 0,
  }) => _mock.getRecentCourseActivities(
    courseId,
    limit: limit,
    offset: offset,
  );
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
      'serverpod repository integrates all 10 teacherDashboard RPCs without mock fallback or privacy leaks',
      () async {
        final fakeClient = _FakeTeacherDashboardClient();
        final now = DateTime.utc(2026, 12, 19, 14);
        const courseId = '11111111-1111-4111-8111-111111111101';
        const enrollmentId = '22222222-2222-4222-8222-222222222201';
        const conceptId = '33333333-3333-4333-8333-333333333301';

        final courseSummaryDto = TeacherCourseSummaryDto(
          courseId: courseId,
          code: 'CS204',
          title: 'Data Structures & Algorithms',
          description: 'Core trees, graphs, and dynamic programming.',
          instructorName: 'Dr. Elena Rostova',
          isPublished: true,
          subjectCount: 4,
          activeEnrollmentCount: 12,
          createdAt: now,
          updatedAt: now,
        );
        final dashboardDto = TeacherDashboardDto(
          totalOwnedCourses: 1,
          publishedCourses: 1,
          totalActiveEnrollments: 12,
          totalAssessments: 3,
          studentsWithEvidenceCount: 10,
          averageCourseMasteryPercent: 74.5,
          bandDistribution: {
            'mastered': 4,
            'proficient': 4,
            'developing': 1,
            'critical': 1,
            'unassessed': 2,
          },
          totalActiveKnowledgeGaps: 5,
          totalCompletedRecoveryActivities: 15,
          totalRecoveryActivities: 20,
          completedReassessments: 6,
          averageImprovementDelta: 6.5,
          courses: [courseSummaryDto],
          lastUpdatedAt: now,
        );
        final courseAnalyticsDto = TeacherCourseAnalyticsDto(
          courseId: courseId,
          courseCode: 'CS204',
          title: 'Data Structures & Algorithms',
          enrolledStudentCount: 12,
          assessedStudentCount: 10,
          unassessedStudentCount: 2,
          assessmentCount: 3,
          completedAttemptCount: 18,
          averageAssessmentScorePercent: 76.0,
          averageMasteryPercent: 74.5,
          bandDistribution: {
            'mastered': 4,
            'proficient': 4,
            'developing': 1,
            'critical': 1,
          },
          activeGapCount: 3,
          recoveryCompletionPercent: 75.0,
          completedReassessments: 6,
          averageImprovementDelta: 6.5,
          weakestConceptNames: ['AVL Rotations', 'Topological Sort'],
          lastUpdatedAt: now,
        );
        final conceptDto = TeacherConceptAnalyticsDto(
          conceptId: conceptId,
          conceptName: 'AVL Rotations',
          assessedStudentCount: 10,
          masteredCount: 2,
          proficientCount: 4,
          developingCount: 3,
          criticalCount: 1,
          unassessedStudentCount: 2,
          averageMasteryPercent: 61.0,
          activeGapCount: 4,
          prerequisiteRelatedGapCount: 2,
          averageImprovementDelta: 4.0,
        );
        final studentRowDto = TeacherStudentRowDto(
          studentEnrollmentId: enrollmentId,
          displayName: 'Jordan Reyes',
          program: 'B.S. Computer Science',
          yearOfStudy: 2,
          enrollmentStatus: EnrollmentStatus.active,
          assessedConceptCount: 5,
          averageMasteryPercent: 41.0,
          overallBand: client_dto.MasteryBand.critical,
          activeGapCount: 3,
          activeRecoveryProgressPercent: 30.0,
          completedReassessments: 1,
          averageImprovementDelta: -2.5,
        );
        final improvementDto = TeacherImprovementAnalyticsDto(
          courseId: courseId,
          courseCode: 'CS204',
          totalReassessmentSessions: 8,
          completedReassessments: 6,
          measuredConceptCount: 10,
          improvedCount: 6,
          unchangedCount: 2,
          declinedCount: 1,
          insufficientEvidenceCount: 1,
          averageImprovementDelta: 6.5,
          lastEvaluatedAt: now,
        );
        final recoveryDto = TeacherRecoverySummaryDto(
          courseId: courseId,
          courseCode: 'CS204',
          enrolledStudentCount: 12,
          studentsWithActivePlanCount: 4,
          totalActivePlans: 4,
          totalCompletedActivities: 15,
          totalActivities: 20,
          commonRecoveryConcepts: ['AVL Rotations'],
          lastUpdatedAt: now,
        );
        final assessmentDto = TeacherAssessmentAnalyticsDto(
          courseId: courseId,
          courseCode: 'CS204',
          totalAssessments: 3,
          publishedAssessments: 2,
          draftAssessments: 1,
          totalSubmittedAttempts: 18,
          averageScorePercent: 76.0,
          diagnosticCount: 1,
          practiceCount: 1,
          reassessmentCount: 1,
        );
        final activityDto = LearningActivityDto(
          id: 'tact-1',
          type: client_dto.LearningActivityType.assessmentCompleted,
          title: 'Diagnostic Attempt Graded',
          courseCode: 'CS204',
          occurredAt: now.subtract(const Duration(hours: 1)),
          outcomeSummary: 'Cohort average 76%',
        );

        fakeClient.handlers['teacherDashboard.getDashboardSummary'] =
            (_) async => dashboardDto;
        fakeClient.handlers['teacherDashboard.getMyCoursesOverview'] =
            (_) async => [courseSummaryDto];
        fakeClient.handlers['teacherDashboard.getCourseAnalytics'] =
            (_) async => courseAnalyticsDto;
        fakeClient.handlers['teacherDashboard.getCourseConceptAnalytics'] =
            (_) async => [conceptDto];
        fakeClient.handlers['teacherDashboard.getCourseStudentProgress'] =
            (args) async => PaginatedTeacherStudentsDto(
              items: [studentRowDto],
              page: args['page'] as int,
              pageSize: args['pageSize'] as int,
              totalCount: 25,
              hasMore: true,
            );
        fakeClient.handlers['teacherDashboard.getStudentCourseProgress'] =
            (_) async => TeacherStudentDetailDto(
              student: studentRowDto,
              institution: 'State University',
              courseId: courseId,
              courseCode: 'CS204',
              recentAttempts: [
                AttemptSummaryDto(
                  attemptId: '44444444-4444-4444-8444-444444444401',
                  assessmentId: '55555555-5555-4555-8555-555555555501',
                  assessmentTitle: 'Midterm Trees Diagnostic',
                  assessmentType: AssessmentType.diagnostic,
                  courseId: courseId,
                  status: AttemptStatus.submitted,
                  gradingStatus: GradingStatus.graded,
                  startedAt: now.subtract(const Duration(days: 1)),
                  submittedAt: now.subtract(const Duration(hours: 23)),
                  totalEarnedMarks: 15,
                  totalMaxMarks: 30,
                  percentageScore: 50,
                ),
              ],
              activeGaps: [
                KnowledgeGapDto(
                  gapId: '66666666-6666-4666-8666-666666666601',
                  courseId: courseId,
                  courseCode: 'CS204',
                  conceptId: conceptId,
                  conceptName: 'AVL Rotations',
                  masteryPercent: 41.0,
                  confidencePercent: 70.0,
                  band: client_dto.MasteryBand.critical,
                  severity: GapSeverity.high,
                  diagnosisReason: 'Missed double rotation questions.',
                  isPrerequisiteRelated: true,
                  isUnassessed: false,
                  status: GapStatus.active,
                  evidenceCount: 3,
                  algorithmVersion: 'v1',
                  prerequisiteLinks: const [],
                  evidences: const [],
                  updatedAt: now,
                ),
              ],
              recoveryPlans: [
                RecoveryPlanSummaryDto(
                  planId: '77777777-7777-4777-8777-777777777701',
                  courseId: courseId,
                  courseCode: 'CS204',
                  title: 'Trees Recovery Plan',
                  description: 'Focus on rotations',
                  status: RecoveryPlanStatus.active,
                  diagnosisVersion: 'v1',
                  planGenerationVersion: 'v1',
                  aiEnriched: false,
                  totalActivityCount: 4,
                  completedActivityCount: 1,
                  progressPercent: 25,
                  estimatedTotalMinutes: 45,
                  teacherNote: 'Review single vs double rotations.',
                  createdAt: now,
                  updatedAt: now,
                ),
              ],
              reassessments: [
                ReassessmentSummaryDto(
                  reassessmentId: '88888888-8888-4888-8888-888888888801',
                  courseId: courseId,
                  courseCode: 'CS204',
                  title: 'Trees Reassessment',
                  status: ReassessmentStatus.completed,
                  targetConceptCount: 0,
                  questionCount: 4,
                  planningVersion: 'v1',
                  createdAt: now,
                  updatedAt: now,
                ),
              ],
              improvements: [
                ConceptImprovementDto(
                  courseId: courseId,
                  courseCode: 'CS204',
                  conceptId: conceptId,
                  conceptName: 'AVL Rotations',
                  baselineMasteryPercent: 35,
                  reassessmentMasteryPercent: 41,
                  improvementDelta: 6,
                  baselineBand: client_dto.MasteryBand.critical,
                  reassessmentBand: client_dto.MasteryBand.critical,
                  category: ImprovementCategory.improved,
                  algorithmVersion: 'v1',
                  recordedAt: now,
                ),
              ],
            );
        fakeClient.handlers['teacherDashboard.getCourseImprovementAnalytics'] =
            (_) async => improvementDto;
        fakeClient.handlers['teacherDashboard.getCourseRecoveryAnalytics'] =
            (_) async => recoveryDto;
        fakeClient.handlers['teacherDashboard.getCourseAssessmentAnalytics'] =
            (_) async => assessmentDto;
        fakeClient.handlers['teacherDashboard.getRecentCourseActivities'] =
            (args) async => PaginatedActivitiesDto(
              items: [activityDto],
              limit: args['limit'] as int,
              offset: args['offset'] as int,
              totalCount: 12,
              hasMore: true,
            );

        final repo = ServerpodTeacherDashboardRepository(
          fakeClient,
          displayNameProvider: () => 'Dr. Elena Rostova',
          emailProvider: () => 'elena@school.edu',
        );

        final dashboard = await repo.getDashboard(courseId: courseId);
        expect(dashboard.isDevelopmentFixture, isFalse);
        expect(dashboard.profile.displayName, 'Dr. Elena Rostova');
        expect(dashboard.courses.single.code, 'CS204');
        expect(dashboard.analytics.metrics.cohortAverageMasteryPercent, 74.5);
        expect(
          dashboard.analytics.improvementAnalytics?.improvedCount,
          6,
        );
        expect(
          dashboard.analytics.recoveryAnalytics?.studentsWithActivePlanCount,
          4,
        );
        expect(
          dashboard.analytics.metrics.isBandDistributionProvisional,
          isTrue,
        );
        expect(
          dashboard.analytics.metrics.studentsRequiringAttention,
          3,
        );
        expect(
          dashboard.analytics.assessmentAnalytics?.publishedAssessments,
          2,
        );
        expect(
          dashboard
              .analytics
              .assessmentAnalytics
              ?.areSubmittedAttemptsProvisional,
          isTrue,
        );
        expect(dashboard.analytics.recentActivities?.hasMore, isTrue);
        expect(dashboard.analytics.recentActivities?.isProvisional, isTrue);
        expect(dashboard.hasMoreStudents, isTrue);

        // Uses opaque enrollmentId and never exposes student email or raw user ID.
        final student = dashboard.students.single;
        expect(student.studentId, enrollmentId);
        expect(student.email, isEmpty);
        expect(student.academicSummary, 'B.S. Computer Science · Year 2');

        final summaryOnly = await repo.getDashboardSummary();
        expect(summaryOnly.metrics.totalAssessmentsCount, 3);

        final coursesOnly = await repo.getTeacherCourses();
        expect(coursesOnly.single.subjectCount, 4);

        final courseAnalytics = await repo.getCourseAnalytics(courseId);
        expect(courseAnalytics.enrolledCount, 12);

        final concepts = await repo.getCourseConceptAnalytics(courseId);
        expect(concepts.single.title, 'AVL Rotations');

        final overview = await repo.getCourseOverview(courseId);
        expect(overview.activeRecoveryPlanCount, 4);
        expect(overview.averageAssessmentScorePercent, 76.0);

        final studentPage = await repo.getCourseStudentProgress(
          courseId,
          page: 2,
          pageSize: 10,
        );
        expect(studentPage.page, 2);
        expect(studentPage.hasMore, isTrue);

        final detail = await repo.getStudentPerformanceDetails(
          studentId: enrollmentId,
          courseId: courseId,
        );
        expect(
          detail.recentAssessments.single.assessmentTitle,
          'Midterm Trees Diagnostic',
        );
        expect(detail.improvedConceptCount, 1);
        expect(detail.reassessments.single.targetConceptCount, isNull);
        expect(
          detail.reassessments.single.isTargetConceptCountAvailable,
          isFalse,
        );
        expect(detail.teacherNote, 'Review single vs double rotations.');

        final improvement = await repo.getCourseImprovementAnalytics(courseId);
        expect(improvement.improvedCount, 6);

        final recovery = await repo.getCourseRecoveryAnalytics(courseId);
        expect(recovery.commonRecoveryConcepts, contains('AVL Rotations'));

        final assessment = await repo.getCourseAssessmentAnalytics(courseId);
        expect(assessment.totalSubmittedAttempts, 18);

        final activityPage = await repo.getRecentCourseActivities(
          courseId,
          limit: 10,
          offset: 0,
        );
        expect(activityPage.totalCount, 12);
        expect(activityPage.hasMore, isTrue);

        // No raw student emails or client-supplied teacher IDs sent in any RPC.
        for (final call in fakeClient.calls) {
          expect(call.args.containsKey('userId'), isFalse);
          expect(call.args.containsKey('teacherId'), isFalse);
        }
      },
    );

    test(
      'preserves nullable mastery as Unassessed, validates inputs, and triggers onUnauthorized on 401',
      () async {
        final fakeClient = _FakeTeacherDashboardClient();
        var unauthorizedCount = 0;

        final repo = ServerpodTeacherDashboardRepository(
          fakeClient,
          onUnauthorized: () async => unauthorizedCount += 1,
        );

        await expectLater(
          repo.getCourseAnalytics('not-a-uuid'),
          throwsA(
            isA<TeacherDashboardRepositoryException>().having(
              (e) => e.kind,
              'kind',
              TeacherDashboardFailureKind.invalidInput,
            ),
          ),
        );
        await expectLater(
          repo.getCourseStudentProgress(
            '11111111-1111-4111-8111-111111111101',
            page: 0,
            pageSize: 20,
          ),
          throwsA(isA<TeacherDashboardRepositoryException>()),
        );
        expect(fakeClient.calls, isEmpty);

        // Nullable mastery & deltas preserve Unassessed truthfully.
        final mappedSummary = TeacherDashboardDtoMapper.fromDashboardDto(
          TeacherDashboardDto(
            totalOwnedCourses: 1,
            publishedCourses: 0,
            totalActiveEnrollments: 3,
            totalAssessments: 0,
            studentsWithEvidenceCount: 0,
            averageCourseMasteryPercent: null,
            bandDistribution: const {'unassessed': 3},
            totalActiveKnowledgeGaps: 0,
            totalCompletedRecoveryActivities: 0,
            totalRecoveryActivities: 0,
            completedReassessments: 0,
            averageImprovementDelta: null,
            courses: const [],
          ),
        );
        expect(mappedSummary.metrics.overallBand, MasteryBand.unassessed);
        expect(mappedSummary.metrics.isMasteryAssessed, isFalse);
        expect(mappedSummary.metrics.hasImprovementDelta, isFalse);

        final unassessedConcept =
            TeacherDashboardDtoMapper.fromConceptAnalyticsDto(
              TeacherConceptAnalyticsDto(
                conceptId: '33333333-3333-4333-8333-333333333301',
                conceptName: 'Eigenvalues',
                assessedStudentCount: 0,
                masteredCount: 0,
                proficientCount: 0,
                developingCount: 0,
                criticalCount: 0,
                unassessedStudentCount: 3,
                averageMasteryPercent: null,
                activeGapCount: 0,
                prerequisiteRelatedGapCount: 0,
                averageImprovementDelta: null,
              ),
              courseId: '11111111-1111-4111-8111-111111111101',
              courseCode: 'MATH210',
            );
        expect(unassessedConcept.band, MasteryBand.unassessed);
        expect(unassessedConcept.isAssessed, isFalse);

        // TeacherAnalyticsException & 401 behavior with zero mock fallback.
        fakeClient.handlers['teacherDashboard.getDashboardSummary'] =
            (_) async {
              throw TeacherAnalyticsException(
                reason: TeacherAnalyticsErrorReason.forbidden,
                message: 'Teacher role required.',
              );
            };
        await expectLater(
          repo.getDashboard(),
          throwsA(
            isA<TeacherDashboardRepositoryException>().having(
              (e) => e.kind,
              'kind',
              TeacherDashboardFailureKind.forbidden,
            ),
          ),
        );

        fakeClient.handlers['teacherDashboard.getDashboardSummary'] =
            (_) async {
              throw ServerpodClientUnauthorized();
            };
        await expectLater(
          repo.getDashboard(),
          throwsA(
            isA<TeacherDashboardRepositoryException>().having(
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

    testWidgets(
      'production teacher dashboard renders unassessed cohort metrics, paginates roster and activities, hides student emails, and isolates teachers across sign-out',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final gateway = _SwitchableTeacherAuthGateway();
        final fakeClient = _FakeTeacherDashboardClient();
        final now = DateTime.utc(2026, 12, 19, 15);
        const courseAId = '11111111-1111-4111-8111-111111111101';
        const courseBId = '11111111-1111-4111-8111-111111111202';

        fakeClient.handlers['teacherDashboard.getDashboardSummary'] =
            (_) async {
              if (gateway.activeUserKey == 'teacher-a') {
                return TeacherDashboardDto(
                  totalOwnedCourses: 1,
                  publishedCourses: 1,
                  totalActiveEnrollments: 2,
                  totalAssessments: 1,
                  studentsWithEvidenceCount: 0,
                  averageCourseMasteryPercent: null,
                  bandDistribution: const {'unassessed': 2},
                  totalActiveKnowledgeGaps: 0,
                  totalCompletedRecoveryActivities: 0,
                  totalRecoveryActivities: 0,
                  completedReassessments: 0,
                  averageImprovementDelta: null,
                  courses: [
                    TeacherCourseSummaryDto(
                      courseId: courseAId,
                      code: 'PHYS101',
                      title: 'Quantum Foundations',
                      instructorName: 'Prof. Curie',
                      isPublished: true,
                      subjectCount: 2,
                      activeEnrollmentCount: 2,
                      createdAt: now,
                      updatedAt: now,
                    ),
                  ],
                );
              }

              return TeacherDashboardDto(
                totalOwnedCourses: 1,
                publishedCourses: 1,
                totalActiveEnrollments: 1,
                totalAssessments: 1,
                studentsWithEvidenceCount: 1,
                averageCourseMasteryPercent: 88,
                bandDistribution: const {'mastered': 1},
                totalActiveKnowledgeGaps: 0,
                totalCompletedRecoveryActivities: 2,
                totalRecoveryActivities: 2,
                completedReassessments: 1,
                averageImprovementDelta: 7.5,
                courses: [
                  TeacherCourseSummaryDto(
                    courseId: courseBId,
                    code: 'CHEM202',
                    title: 'Organic Synthesis',
                    instructorName: 'Prof. Kekule',
                    isPublished: true,
                    subjectCount: 3,
                    activeEnrollmentCount: 1,
                    createdAt: now,
                    updatedAt: now,
                  ),
                ],
              );
            };

        fakeClient.handlers['teacherDashboard.getCourseAnalytics'] =
            (args) async {
              final id = args['courseId'] as String;
              if (id == courseAId) {
                return TeacherCourseAnalyticsDto(
                  courseId: courseAId,
                  courseCode: 'PHYS101',
                  title: 'Quantum Foundations',
                  enrolledStudentCount: 2,
                  assessedStudentCount: 0,
                  unassessedStudentCount: 2,
                  assessmentCount: 1,
                  completedAttemptCount: 0,
                  averageAssessmentScorePercent: null,
                  averageMasteryPercent: null,
                  bandDistribution: const {'unassessed': 2},
                  activeGapCount: 0,
                  recoveryCompletionPercent: 0,
                  completedReassessments: 0,
                  averageImprovementDelta: null,
                  weakestConceptNames: const [],
                );
              }
              return TeacherCourseAnalyticsDto(
                courseId: courseBId,
                courseCode: 'CHEM202',
                title: 'Organic Synthesis',
                enrolledStudentCount: 1,
                assessedStudentCount: 1,
                unassessedStudentCount: 0,
                assessmentCount: 1,
                completedAttemptCount: 1,
                averageAssessmentScorePercent: 88,
                averageMasteryPercent: 88,
                bandDistribution: const {'mastered': 1},
                activeGapCount: 0,
                recoveryCompletionPercent: 100,
                completedReassessments: 1,
                averageImprovementDelta: 7.5,
                weakestConceptNames: const [],
              );
            };

        fakeClient.handlers['teacherDashboard.getCourseConceptAnalytics'] =
            (_) async => const <TeacherConceptAnalyticsDto>[];

        fakeClient.handlers['teacherDashboard.getCourseStudentProgress'] =
            (args) async {
              final id = args['courseId'] as String;
              final page = args['page'] as int;
              if (id == courseAId && page == 1) {
                return PaginatedTeacherStudentsDto(
                  items: [
                    TeacherStudentRowDto(
                      studentEnrollmentId:
                          '22222222-2222-4222-8222-222222222101',
                      displayName: 'New Student One',
                      program: 'B.S. Physics',
                      yearOfStudy: 1,
                      enrollmentStatus: EnrollmentStatus.active,
                      assessedConceptCount: 0,
                      averageMasteryPercent: null,
                      overallBand: client_dto.MasteryBand.unassessed,
                      activeGapCount: 0,
                      activeRecoveryProgressPercent: 0,
                      completedReassessments: 0,
                      averageImprovementDelta: null,
                    ),
                  ],
                  page: 1,
                  pageSize: 20,
                  totalCount: 2,
                  hasMore: true,
                );
              }
              if (id == courseAId && page == 2) {
                return PaginatedTeacherStudentsDto(
                  items: [
                    TeacherStudentRowDto(
                      studentEnrollmentId:
                          '22222222-2222-4222-8222-222222222102',
                      displayName: 'Paged Student Two',
                      program: 'B.S. Physics',
                      yearOfStudy: 2,
                      enrollmentStatus: EnrollmentStatus.active,
                      assessedConceptCount: 0,
                      averageMasteryPercent: null,
                      overallBand: client_dto.MasteryBand.unassessed,
                      activeGapCount: 0,
                      activeRecoveryProgressPercent: 0,
                      completedReassessments: 0,
                      averageImprovementDelta: null,
                    ),
                  ],
                  page: 2,
                  pageSize: 20,
                  totalCount: 2,
                  hasMore: false,
                );
              }
              return PaginatedTeacherStudentsDto(
                items: [
                  TeacherStudentRowDto(
                    studentEnrollmentId: '22222222-2222-4222-8222-222222222201',
                    displayName: 'Teacher B Student',
                    program: 'B.S. Chemistry',
                    yearOfStudy: 3,
                    enrollmentStatus: EnrollmentStatus.active,
                    assessedConceptCount: 3,
                    averageMasteryPercent: 88,
                    overallBand: client_dto.MasteryBand.mastered,
                    activeGapCount: 0,
                    activeRecoveryProgressPercent: 100,
                    completedReassessments: 1,
                    averageImprovementDelta: 7.5,
                  ),
                ],
                page: 1,
                pageSize: 20,
                totalCount: 1,
                hasMore: false,
              );
            };

        fakeClient.handlers['teacherDashboard.getCourseImprovementAnalytics'] =
            (args) async => TeacherImprovementAnalyticsDto(
              courseId: args['courseId'] as String,
              courseCode: args['courseId'] == courseAId ? 'PHYS101' : 'CHEM202',
              totalReassessmentSessions: 0,
              completedReassessments: 0,
              measuredConceptCount: 0,
              improvedCount: 0,
              unchangedCount: 0,
              declinedCount: 0,
              insufficientEvidenceCount: 0,
            );
        fakeClient.handlers['teacherDashboard.getCourseRecoveryAnalytics'] =
            (args) async => TeacherRecoverySummaryDto(
              courseId: args['courseId'] as String,
              courseCode: args['courseId'] == courseAId ? 'PHYS101' : 'CHEM202',
              enrolledStudentCount: 1,
              studentsWithActivePlanCount: 0,
              totalActivePlans: 0,
              totalCompletedActivities: 0,
              totalActivities: 0,
              commonRecoveryConcepts: const [],
            );
        fakeClient.handlers['teacherDashboard.getCourseAssessmentAnalytics'] =
            (args) async => TeacherAssessmentAnalyticsDto(
              courseId: args['courseId'] as String,
              courseCode: args['courseId'] == courseAId ? 'PHYS101' : 'CHEM202',
              totalAssessments: 1,
              publishedAssessments: 1,
              draftAssessments: 0,
              totalSubmittedAttempts: 0,
              diagnosticCount: 1,
              practiceCount: 0,
              reassessmentCount: 0,
            );
        fakeClient.handlers['teacherDashboard.getRecentCourseActivities'] =
            (args) async {
              final offset = args['offset'] as int;
              if (args['courseId'] == courseAId && offset == 0) {
                return PaginatedActivitiesDto(
                  items: [
                    LearningActivityDto(
                      id: 'tact-1',
                      type: client_dto.LearningActivityType.lessonReviewed,
                      title: 'Syllabus PDF Indexed',
                      courseCode: 'PHYS101',
                      occurredAt: now.subtract(const Duration(minutes: 30)),
                      outcomeSummary: 'Published',
                    ),
                  ],
                  limit: args['limit'] as int,
                  offset: 0,
                  totalCount: 2,
                  hasMore: true,
                );
              }
              return PaginatedActivitiesDto(
                items: [
                  LearningActivityDto(
                    id: 'tact-2',
                    type: client_dto.LearningActivityType.assessmentCompleted,
                    title: 'Earlier Course Activity',
                    courseCode: 'PHYS101',
                    occurredAt: now.subtract(const Duration(days: 1)),
                    outcomeSummary: 'Recorded',
                  ),
                ],
                limit: args['limit'] as int,
                offset: offset,
                totalCount: 2,
                hasMore: false,
              );
            };

        final auth = AuthController(
          gateway: gateway,
          resendCooldown: Duration.zero,
        );
        final router = AppRouter();
        final theme = ThemeController();
        final prodRepo = ServerpodTeacherDashboardRepository(
          fakeClient,
          onUnauthorized: auth.handleSessionExpired,
          displayNameProvider: () => auth.accountDisplayLabel,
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
            teacherDashboardRepository: prodRepo,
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

        fakeClient.handlers['teacherDashboard.getStudentCourseProgress'] =
            (_) async => TeacherStudentDetailDto(
              student: TeacherStudentRowDto(
                studentEnrollmentId: '22222222-2222-4222-8222-222222222101',
                displayName: 'New Student One',
                program: 'B.S. Physics',
                yearOfStudy: 1,
                enrollmentStatus: EnrollmentStatus.active,
                assessedConceptCount: 0,
                averageMasteryPercent: null,
                overallBand: client_dto.MasteryBand.unassessed,
                activeGapCount: 0,
                activeRecoveryProgressPercent: 0,
                completedReassessments: 1,
                averageImprovementDelta: null,
              ),
              institution: 'State University',
              courseId: courseAId,
              courseCode: 'PHYS101',
              recentAttempts: const [],
              activeGaps: const [],
              recoveryPlans: const [],
              reassessments: [
                ReassessmentSummaryDto(
                  reassessmentId: '88888888-8888-4888-8888-888888888802',
                  courseId: courseAId,
                  courseCode: 'PHYS101',
                  title: 'Kinematics Reassessment',
                  status: ReassessmentStatus.completed,
                  targetConceptCount: 0,
                  questionCount: 5,
                  planningVersion: 'v1',
                  createdAt: now,
                  updatedAt: now,
                ),
              ],
              improvements: const [],
            );

        // 1. Teacher A signs in -> loads production dashboard with provisional markers, unassessed cohort metrics, & no dev banner.
        gateway.configureTeacher(
          userKey: 'teacher-a',
          authUserId: '01944c9b-2c45-7000-8000-0000000000t1',
        );
        await signIn('teachera@school.edu');

        expect(
          find.byKey(const ValueKey('teacher_dev_fixture_banner')),
          findsNothing,
        );
        expect(find.text('Quantum Foundations'), findsOneWidget);
        expect(
          find.text('Cohort Mastery Distribution · Provisional Snapshot'),
          findsOneWidget,
        );
        expect(
          find.byKey(
            const ValueKey('teacher_band_distribution_provisional_notice'),
          ),
          findsOneWidget,
        );
        expect(find.textContaining('snapshots'), findsWidgets);
        expect(
          find.textContaining('0 submissions (provisional)'),
          findsOneWidget,
        );
        expect(
          find.text('Recent Course Activity (Provisional)'),
          findsOneWidget,
        );
        expect(find.text('--'), findsWidgets);
        expect(find.text('Not yet assessed'), findsOneWidget);
        expect(find.text('New Student One'), findsOneWidget);
        expect(
          find.textContaining('PHYS101 · B.S. Physics · Year 1'),
          findsOneWidget,
        );

        // Inspect student detail dialog -> targetConceptCount 0 renders as Unavailable.
        await tester.ensureVisible(find.text('New Student One'));
        await tester.tap(find.text('New Student One'));
        await tester.pumpAndSettle();
        expect(find.text('Target concepts: Unavailable'), findsOneWidget);
        expect(find.textContaining('0 target concepts'), findsNothing);
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // Scope to PHYS101 -> paginate students and course activities.
        await tester.ensureVisible(find.text('Filter cohort'));
        await tester.tap(find.text('Filter cohort'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(const ValueKey('teacher_load_more_students_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('teacher_load_more_students_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Paged Student Two'), findsOneWidget);

        await tester.ensureVisible(
          find.byKey(
            const ValueKey('teacher_load_more_course_activities_button'),
          ),
        );
        await tester.tap(
          find.byKey(
            const ValueKey('teacher_load_more_course_activities_button'),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.textContaining('Earlier Course Activity'), findsOneWidget);

        // 2. Sign out Teacher A -> Teacher B signs in -> zero stale Teacher A data.
        await tester.tap(find.byKey(const ValueKey('shell_sign_out_button')));
        await tester.pumpAndSettle();

        gateway.configureTeacher(
          userKey: 'teacher-b',
          authUserId: '01944c9b-2c45-7000-8000-0000000000t2',
        );
        await signIn('teacherb@school.edu');

        expect(find.text('Organic Synthesis'), findsOneWidget);
        expect(find.text('Teacher B Student'), findsOneWidget);
        expect(find.text('Quantum Foundations'), findsNothing);
        expect(find.text('New Student One'), findsNothing);

        // 3. 401 expires session safely cleanly.
        fakeClient.handlers['teacherDashboard.getDashboardSummary'] =
            (_) async {
              throw ServerpodClientUnauthorized();
            };
        await tester.tap(
          find.byKey(const ValueKey('teacher_dashboard_refresh_button')),
        );
        await tester.pumpAndSettle();

        expect(auth.isAuthenticated, isFalse);
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
        expect(find.textContaining('session has expired'), findsOneWidget);
      },
    );
  });
}
