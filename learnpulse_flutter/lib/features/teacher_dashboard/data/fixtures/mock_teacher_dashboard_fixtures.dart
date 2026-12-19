import '../../../../core/theme/app_colors.dart';
import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_dashboard_data.dart';
import '../../domain/models/teacher_profile.dart';
import '../../domain/models/teacher_student_record.dart';

/// Temporary development-only fixtures for the Teacher Dashboard.
///
/// Kept strictly separate from student fixtures and production repositories.
/// Never represent these sample figures as live classroom performance.
abstract final class MockTeacherDashboardFixtures {
  static TeacherDashboardData buildDashboard({
    String? courseId,
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    final courses = buildCourses();
    final scopedCourseId =
        courseId != null && courses.any((c) => c.courseId == courseId)
        ? courseId
        : null;

    final allStudents = buildStudents(reference);
    final scopedStudents = scopedCourseId == null
        ? allStudents
        : allStudents.where((s) => s.courseId == scopedCourseId).toList();

    return TeacherDashboardData(
      profile: buildProfile(),
      courses: courses,
      analytics: buildClassAnalytics(courseId: scopedCourseId),
      students: scopedStudents,
      selectedCourseId: scopedCourseId,
      isDevelopmentFixture: true,
      dataSourceNotice:
          'Development Preview Data — Showing sample cohort and roster fixtures '
          'while backend teacherDashboard, teacherCourse, teacherRoster, and '
          'teacherAnalytics endpoints are in progress.',
    );
  }

  static TeacherProfileSummary buildProfile() {
    return const TeacherProfileSummary(
      userId: 'dev-teacher-001',
      displayName: 'Dr. Elena Rostova',
      email: 'elena.rostova@learnpulse.dev',
      department: 'Computer Science & Data Systems',
      termLabel: 'Fall Term · Week 8',
    );
  }

  static List<TeacherCourseSummary> buildCourses() {
    return const [
      TeacherCourseSummary(
        courseId: 'cs-204',
        code: 'CS 204',
        title: 'Data Structures & Algorithms',
        termLabel: 'Fall 2026',
        inviteCode: 'LP-CS204-F26',
        enrolledCount: 42,
        atRiskCount: 6,
        averageMasteryPercent: 74,
        completionPercent: 79,
        masteryBand: MasteryBand.proficient,
        conceptCount: 10,
        publishedAssessmentCount: 5,
        pendingDraftCount: 3,
      ),
      TeacherCourseSummary(
        courseId: 'cs-312',
        code: 'CS 312',
        title: 'Algorithms & Graph Theory',
        termLabel: 'Fall 2026',
        inviteCode: 'LP-CS312-F26',
        enrolledCount: 28,
        atRiskCount: 5,
        averageMasteryPercent: 61,
        completionPercent: 66,
        masteryBand: MasteryBand.developing,
        conceptCount: 8,
        publishedAssessmentCount: 4,
        pendingDraftCount: 2,
      ),
      TeacherCourseSummary(
        courseId: 'data-180',
        code: 'DATA 180',
        title: 'Statistical Learning Foundations',
        termLabel: 'Fall 2026',
        inviteCode: 'LP-D180-F26',
        enrolledCount: 34,
        atRiskCount: 2,
        averageMasteryPercent: 81,
        completionPercent: 84,
        masteryBand: MasteryBand.proficient,
        conceptCount: 9,
        publishedAssessmentCount: 6,
        pendingDraftCount: 0,
      ),
    ];
  }

  static TeacherCourseOverview buildCourseOverview(String courseId) {
    final courses = buildCourses();
    final course = courses.firstWhere(
      (c) => c.courseId == courseId,
      orElse: () => courses.first,
    );

    return switch (course.courseId) {
      'cs-204' => TeacherCourseOverview(
        course: course,
        description:
            'Core tree structures, graph traversals, greedy strategies, and '
            'dynamic programming with automated prerequisite recovery.',
        activeRecoveryPlanCount: 11,
        recentDocumentTitle: 'Week_08_Dynamic_Programming_Notes.pdf',
        topBottleneckConcept: 'Dynamic Programming State Transitions',
        upcomingDeadlineTitle: 'DP Practice Check · Due in 3 days',
      ),
      'cs-312' => TeacherCourseOverview(
        course: course,
        description:
            'Network flows, NP-completeness reductions, amortized analysis, '
            'and shortest-path correctness proofs.',
        activeRecoveryPlanCount: 9,
        recentDocumentTitle: 'Ch06_MaxFlow_MinCut_Lecture.pdf',
        topBottleneckConcept: 'Max-Flow Min-Cut Augmenting Paths',
        upcomingDeadlineTitle: 'Graph Reductions Quiz · Due tomorrow',
      ),
      _ => TeacherCourseOverview(
        course: course,
        description:
            'Regression diagnostics, bias-variance tradeoffs, cross-validation, '
            'and probabilistic classification models.',
        activeRecoveryPlanCount: 4,
        recentDocumentTitle: 'Bias_Variance_Lab_Guide.pdf',
        topBottleneckConcept: 'Regularization & Cross-Validation Tuning',
        upcomingDeadlineTitle: 'Module 4 Checkpoint · Due in 5 days',
      ),
    };
  }

  static TeacherClassAnalyticsSummary buildClassAnalytics({String? courseId}) {
    final allBottlenecks = buildBottlenecks();
    final bottlenecks = courseId == null
        ? allBottlenecks
        : allBottlenecks.where((b) => b.courseId == courseId).toList();

    final metrics = switch (courseId) {
      'cs-204' => const TeacherCohortMetrics(
        activeCoursesCount: 1,
        totalStudentsCount: 42,
        studentsRequiringAttention: 6,
        cohortAverageMasteryPercent: 74,
        cohortMasteryDeltaPercent: 3.4,
        assessmentCompletionPercent: 79,
        overallBand: MasteryBand.proficient,
        bandDistribution: {
          MasteryBand.mastered: 12,
          MasteryBand.proficient: 17,
          MasteryBand.developing: 7,
          MasteryBand.critical: 4,
          MasteryBand.unassessed: 2,
        },
      ),
      'cs-312' => const TeacherCohortMetrics(
        activeCoursesCount: 1,
        totalStudentsCount: 28,
        studentsRequiringAttention: 5,
        cohortAverageMasteryPercent: 61,
        cohortMasteryDeltaPercent: -1.8,
        assessmentCompletionPercent: 66,
        overallBand: MasteryBand.developing,
        bandDistribution: {
          MasteryBand.mastered: 4,
          MasteryBand.proficient: 9,
          MasteryBand.developing: 9,
          MasteryBand.critical: 5,
          MasteryBand.unassessed: 1,
        },
      ),
      'data-180' => const TeacherCohortMetrics(
        activeCoursesCount: 1,
        totalStudentsCount: 34,
        studentsRequiringAttention: 2,
        cohortAverageMasteryPercent: 81,
        cohortMasteryDeltaPercent: 4.9,
        assessmentCompletionPercent: 84,
        overallBand: MasteryBand.proficient,
        bandDistribution: {
          MasteryBand.mastered: 14,
          MasteryBand.proficient: 14,
          MasteryBand.developing: 4,
          MasteryBand.critical: 1,
          MasteryBand.unassessed: 1,
        },
      ),
      _ => const TeacherCohortMetrics(
        activeCoursesCount: 3,
        totalStudentsCount: 104,
        studentsRequiringAttention: 13,
        cohortAverageMasteryPercent: 72,
        cohortMasteryDeltaPercent: 2.6,
        assessmentCompletionPercent: 77,
        overallBand: MasteryBand.proficient,
        bandDistribution: {
          MasteryBand.mastered: 30,
          MasteryBand.proficient: 40,
          MasteryBand.developing: 20,
          MasteryBand.critical: 10,
          MasteryBand.unassessed: 4,
        },
      ),
    };

    final trends = switch (courseId) {
      'cs-312' => const [
        CohortTrendPoint(
          label: 'Wk 3',
          averageMasteryPercent: 66,
          completionPercent: 42,
        ),
        CohortTrendPoint(
          label: 'Wk 4',
          averageMasteryPercent: 65,
          completionPercent: 49,
        ),
        CohortTrendPoint(
          label: 'Wk 5',
          averageMasteryPercent: 63,
          completionPercent: 54,
        ),
        CohortTrendPoint(
          label: 'Wk 6',
          averageMasteryPercent: 62,
          completionPercent: 59,
        ),
        CohortTrendPoint(
          label: 'Wk 7',
          averageMasteryPercent: 62,
          completionPercent: 63,
        ),
        CohortTrendPoint(
          label: 'Wk 8',
          averageMasteryPercent: 61,
          completionPercent: 66,
        ),
      ],
      'data-180' => const [
        CohortTrendPoint(
          label: 'Wk 3',
          averageMasteryPercent: 69,
          completionPercent: 52,
        ),
        CohortTrendPoint(
          label: 'Wk 4',
          averageMasteryPercent: 72,
          completionPercent: 60,
        ),
        CohortTrendPoint(
          label: 'Wk 5',
          averageMasteryPercent: 74,
          completionPercent: 67,
        ),
        CohortTrendPoint(
          label: 'Wk 6',
          averageMasteryPercent: 77,
          completionPercent: 73,
        ),
        CohortTrendPoint(
          label: 'Wk 7',
          averageMasteryPercent: 79,
          completionPercent: 79,
        ),
        CohortTrendPoint(
          label: 'Wk 8',
          averageMasteryPercent: 81,
          completionPercent: 84,
        ),
      ],
      _ => const [
        CohortTrendPoint(
          label: 'Wk 3',
          averageMasteryPercent: 63,
          completionPercent: 46,
        ),
        CohortTrendPoint(
          label: 'Wk 4',
          averageMasteryPercent: 65,
          completionPercent: 53,
        ),
        CohortTrendPoint(
          label: 'Wk 5',
          averageMasteryPercent: 66,
          completionPercent: 60,
        ),
        CohortTrendPoint(
          label: 'Wk 6',
          averageMasteryPercent: 68,
          completionPercent: 66,
        ),
        CohortTrendPoint(
          label: 'Wk 7',
          averageMasteryPercent: 70,
          completionPercent: 72,
        ),
        CohortTrendPoint(
          label: 'Wk 8',
          averageMasteryPercent: 72,
          completionPercent: 77,
        ),
      ],
    };

    return TeacherClassAnalyticsSummary(
      metrics: metrics,
      trends: trends,
      conceptBottlenecks: bottlenecks,
    );
  }

  static List<ConceptBottleneckItem> buildBottlenecks() {
    return const [
      ConceptBottleneckItem(
        conceptId: 'b-flow',
        title: 'Max-Flow Min-Cut Augmenting Paths',
        courseId: 'cs-312',
        courseCode: 'CS 312',
        averageMasteryPercent: 42,
        band: MasteryBand.developing,
        studentsBelowProficient: 17,
        totalAssessedStudents: 28,
      ),
      ConceptBottleneckItem(
        conceptId: 'b-dp',
        title: 'Dynamic Programming State Transitions',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        averageMasteryPercent: 51,
        band: MasteryBand.developing,
        studentsBelowProficient: 19,
        totalAssessedStudents: 42,
      ),
      ConceptBottleneckItem(
        conceptId: 'b-np',
        title: 'Polynomial-Time Reductions',
        courseId: 'cs-312',
        courseCode: 'CS 312',
        averageMasteryPercent: 38,
        band: MasteryBand.critical,
        studentsBelowProficient: 21,
        totalAssessedStudents: 28,
      ),
      ConceptBottleneckItem(
        conceptId: 'b-reg',
        title: 'Regularization & Cross-Validation Tuning',
        courseId: 'data-180',
        courseCode: 'DATA 180',
        averageMasteryPercent: 63,
        band: MasteryBand.developing,
        studentsBelowProficient: 9,
        totalAssessedStudents: 34,
      ),
    ];
  }

  static List<TeacherStudentSummary> buildStudents(DateTime now) {
    return [
      TeacherStudentSummary(
        studentId: 'stu-101',
        displayName: 'Jordan Reyes',
        email: 'jordan.reyes@learnpulse.dev',
        courseId: 'cs-312',
        courseCode: 'CS 312',
        overallMasteryPercent: 34,
        masteryDeltaPercent: -6.2,
        completionPercent: 48,
        masteryBand: MasteryBand.critical,
        activeRecoveryTasks: 4,
        lastActiveAt: now.subtract(const Duration(days: 3)),
      ),
      TeacherStudentSummary(
        studentId: 'stu-102',
        displayName: 'Amara Okafor',
        email: 'amara.okafor@learnpulse.dev',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        overallMasteryPercent: 39,
        masteryDeltaPercent: -3.5,
        completionPercent: 52,
        masteryBand: MasteryBand.critical,
        activeRecoveryTasks: 3,
        lastActiveAt: now.subtract(const Duration(hours: 18)),
      ),
      TeacherStudentSummary(
        studentId: 'stu-103',
        displayName: 'Liam Chen',
        email: 'liam.chen@learnpulse.dev',
        courseId: 'cs-312',
        courseCode: 'CS 312',
        overallMasteryPercent: 55,
        masteryDeltaPercent: 1.4,
        completionPercent: 64,
        masteryBand: MasteryBand.developing,
        activeRecoveryTasks: 2,
        lastActiveAt: now.subtract(const Duration(hours: 6)),
      ),
      TeacherStudentSummary(
        studentId: 'stu-104',
        displayName: 'Maya Lin',
        email: 'maya.lin@learnpulse.dev',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        overallMasteryPercent: 78,
        masteryDeltaPercent: 5.8,
        completionPercent: 74,
        masteryBand: MasteryBand.proficient,
        activeRecoveryTasks: 1,
        lastActiveAt: now.subtract(const Duration(hours: 3)),
      ),
      TeacherStudentSummary(
        studentId: 'stu-105',
        displayName: 'Sofia Alvarez',
        email: 'sofia.alvarez@learnpulse.dev',
        courseId: 'data-180',
        courseCode: 'DATA 180',
        overallMasteryPercent: 91,
        masteryDeltaPercent: 4.1,
        completionPercent: 92,
        masteryBand: MasteryBand.mastered,
        activeRecoveryTasks: 0,
        lastActiveAt: now.subtract(const Duration(hours: 2)),
      ),
      TeacherStudentSummary(
        studentId: 'stu-106',
        displayName: 'Noah Patel',
        email: 'noah.patel@learnpulse.dev',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        overallMasteryPercent: 61,
        masteryDeltaPercent: -2.0,
        completionPercent: 68,
        masteryBand: MasteryBand.developing,
        activeRecoveryTasks: 2,
        lastActiveAt: now.subtract(const Duration(days: 1)),
      ),
    ];
  }

  static StudentPerformanceDetail buildStudentDetail({
    required String studentId,
    required String courseId,
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    final students = buildStudents(reference);
    final student = students.firstWhere(
      (s) => s.studentId == studentId && s.courseId == courseId,
      orElse: () => students.firstWhere(
        (s) => s.studentId == studentId,
        orElse: () => students.first,
      ),
    );
    final course = buildCourses().firstWhere(
      (c) => c.courseId == student.courseId,
      orElse: () => buildCourses().first,
    );

    final isCritical = student.masteryBand == MasteryBand.critical;

    return StudentPerformanceDetail(
      student: student,
      courseTitle: course.title,
      conceptScores: isCritical
          ? const [
              StudentConceptScore(
                conceptTitle: 'Graph Representations & BFS/DFS',
                masteryPercent: 62,
                confidencePercent: 70,
                band: MasteryBand.developing,
              ),
              StudentConceptScore(
                conceptTitle: 'Topological Sort & Recurrences',
                masteryPercent: 41,
                confidencePercent: 65,
                band: MasteryBand.developing,
              ),
              StudentConceptScore(
                conceptTitle: 'Dynamic Programming / Reductions',
                masteryPercent: 28,
                confidencePercent: 78,
                band: MasteryBand.critical,
              ),
            ]
          : const [
              StudentConceptScore(
                conceptTitle: 'Asymptotic Analysis & Recurrences',
                masteryPercent: 88,
                confidencePercent: 85,
                band: MasteryBand.mastered,
              ),
              StudentConceptScore(
                conceptTitle: 'Trees & Balanced Indexing',
                masteryPercent: 79,
                confidencePercent: 76,
                band: MasteryBand.proficient,
              ),
              StudentConceptScore(
                conceptTitle: 'Dynamic Programming Transitions',
                masteryPercent: 63,
                confidencePercent: 68,
                band: MasteryBand.developing,
              ),
            ],
      recentAssessments: [
        StudentAssessmentScore(
          assessmentTitle: '${course.code} Module 3 Checkpoint',
          scorePercent: student.overallMasteryPercent,
          submittedAt: reference.subtract(const Duration(days: 2)),
        ),
        StudentAssessmentScore(
          assessmentTitle: '${course.code} Prerequisite Diagnostic',
          scorePercent: (student.overallMasteryPercent + 7).clamp(0, 100),
          submittedAt: reference.subtract(const Duration(days: 9)),
        ),
      ],
      recoveryPlanStatus: student.activeRecoveryTasks > 0
          ? 'Active (${student.activeRecoveryTasks} tasks remaining)'
          : 'No active recovery needed',
      completedRecoveryTasks: isCritical ? 1 : 3,
      totalRecoveryTasks: (isCritical ? 1 : 3) + student.activeRecoveryTasks,
      teacherNote: isCritical
          ? 'Prerequisite gap detected before upcoming module quiz; prioritize guided office-hour check-in.'
          : 'Steady progress across core concepts; monitor upcoming checkpoint.',
    );
  }
}
