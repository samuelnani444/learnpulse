import '../../../../core/theme/app_colors.dart';
import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_dashboard_data.dart';
import '../../domain/models/teacher_student_record.dart';
import '../../domain/repositories/teacher_dashboard_repository.dart';
import '../fixtures/mock_teacher_dashboard_fixtures.dart';

/// Development [TeacherDashboardRepository] backed by
/// [MockTeacherDashboardFixtures].
///
/// Replace with [ServerpodTeacherDashboardRepository] once backend teacher
/// endpoints are generated into `learnpulse_client`.
class MockTeacherDashboardRepository implements TeacherDashboardRepository {
  MockTeacherDashboardRepository({
    this.simulatedDelay = Duration.zero,
  });

  final Duration simulatedDelay;

  @override
  Future<TeacherDashboardData> getDashboard({String? courseId}) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildDashboard(courseId: courseId);
  }

  @override
  Future<List<TeacherCourseSummary>> getTeacherCourses() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildCourses();
  }

  @override
  Future<TeacherCourseOverview> getCourseOverview(String courseId) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildCourseOverview(courseId);
  }

  @override
  Future<TeacherClassAnalyticsSummary> getClassAnalytics({
    String? courseId,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildClassAnalytics(courseId: courseId);
  }

  @override
  Future<List<TeacherStudentSummary>> getCourseStudents({
    String? courseId,
    String? query,
    StudentRiskFilter filter = StudentRiskFilter.all,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    var students = MockTeacherDashboardFixtures.buildStudents(DateTime.now());
    if (courseId != null) {
      students = students.where((s) => s.courseId == courseId).toList();
    }

    final normalizedQuery = query?.trim().toLowerCase() ?? '';
    if (normalizedQuery.isNotEmpty) {
      students = students.where((s) {
        return s.displayName.toLowerCase().contains(normalizedQuery) ||
            s.academicSummary.toLowerCase().contains(normalizedQuery) ||
            s.courseCode.toLowerCase().contains(normalizedQuery);
      }).toList();
    }

    return switch (filter) {
      StudentRiskFilter.all => students,
      StudentRiskFilter.atRisk =>
        students.where((s) => s.needsAttention).toList(),
      StudentRiskFilter.developing =>
        students.where((s) => s.masteryBand == MasteryBand.developing).toList(),
      StudentRiskFilter.onTrack =>
        students
            .where(
              (s) =>
                  s.masteryBand == MasteryBand.proficient ||
                  s.masteryBand == MasteryBand.mastered,
            )
            .toList(),
    };
  }

  @override
  Future<TeacherClassAnalyticsSummary> getDashboardSummary() =>
      getClassAnalytics();

  @override
  Future<TeacherCourseSummary> getCourseAnalytics(String courseId) async {
    final overview = await getCourseOverview(courseId);
    return overview.course;
  }

  @override
  Future<List<ConceptBottleneckItem>> getCourseConceptAnalytics(
    String courseId,
  ) async {
    final analytics = await getClassAnalytics(courseId: courseId);
    return analytics.conceptBottlenecks;
  }

  @override
  Future<PaginatedTeacherStudents> getCourseStudentProgress(
    String courseId, {
    int page = 1,
    int pageSize = 20,
  }) async {
    final all = await getCourseStudents(courseId: courseId);
    final safeStart = ((page - 1) * pageSize).clamp(0, all.length);
    final items = all.skip(safeStart).take(pageSize).toList();
    return PaginatedTeacherStudents(
      items: items,
      page: page,
      pageSize: pageSize,
      totalCount: all.length,
      hasMore: safeStart + items.length < all.length,
    );
  }

  @override
  Future<TeacherImprovementAnalytics> getCourseImprovementAnalytics(
    String courseId,
  ) async {
    final course = (await getTeacherCourses()).firstWhere(
      (c) => c.courseId == courseId,
      orElse: () => MockTeacherDashboardFixtures.buildCourses().first,
    );
    return TeacherImprovementAnalytics(
      courseId: course.courseId,
      courseCode: course.code,
      totalReassessmentSessions: 4,
      completedReassessments: 3,
      measuredConceptCount: course.conceptCount,
      improvedCount: 4,
      unchangedCount: 2,
      declinedCount: 1,
      insufficientEvidenceCount: 1,
      averageImprovementDelta: 6.2,
    );
  }

  @override
  Future<TeacherRecoveryAnalytics> getCourseRecoveryAnalytics(
    String courseId,
  ) async {
    final overview = await getCourseOverview(courseId);
    return TeacherRecoveryAnalytics(
      courseId: overview.course.courseId,
      courseCode: overview.course.code,
      enrolledStudentCount: overview.course.enrolledCount,
      studentsWithActivePlanCount: overview.activeRecoveryPlanCount,
      totalActivePlans: overview.activeRecoveryPlanCount,
      totalCompletedActivities: 18,
      totalActivities: 24,
      commonRecoveryConcepts: [overview.topBottleneckConcept],
    );
  }

  @override
  Future<TeacherAssessmentAnalytics> getCourseAssessmentAnalytics(
    String courseId,
  ) async {
    final course = (await getTeacherCourses()).firstWhere(
      (c) => c.courseId == courseId,
      orElse: () => MockTeacherDashboardFixtures.buildCourses().first,
    );
    return TeacherAssessmentAnalytics(
      courseId: course.courseId,
      courseCode: course.code,
      totalAssessments:
          course.publishedAssessmentCount + course.pendingDraftCount,
      publishedAssessments: course.publishedAssessmentCount,
      draftAssessments: course.pendingDraftCount,
      totalSubmittedAttempts: course.enrolledCount,
      averageScorePercent: course.averageMasteryPercent,
      diagnosticCount: 1,
      practiceCount: course.publishedAssessmentCount - 1,
      reassessmentCount: 1,
    );
  }

  @override
  Future<PaginatedCourseActivities> getRecentCourseActivities(
    String courseId, {
    int limit = 10,
    int offset = 0,
  }) async {
    final now = DateTime.now();
    final items = [
      TeacherCourseActivity(
        id: 'mock-act-1',
        typeLabel: 'Assessment',
        title: 'Submitted cohort diagnostic quiz',
        courseCode: courseId.toUpperCase(),
        occurredAt: now.subtract(const Duration(hours: 3)),
        outcomeSummary: 'Cohort activity sample',
      ),
    ];
    final safeOffset = offset.clamp(0, items.length);
    return PaginatedCourseActivities(
      items: items.skip(safeOffset).take(limit).toList(),
      limit: limit,
      offset: safeOffset,
      totalCount: items.length,
      hasMore: false,
    );
  }

  @override
  Future<StudentPerformanceDetail> getStudentPerformanceDetails({
    required String studentId,
    required String courseId,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildStudentDetail(
      studentId: studentId,
      courseId: courseId,
    );
  }
}
