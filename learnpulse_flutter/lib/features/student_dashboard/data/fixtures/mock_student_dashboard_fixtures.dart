import '../../../../core/theme/app_colors.dart';
import '../../domain/models/assessment_preview.dart';
import '../../domain/models/course_summary.dart';
import '../../domain/models/learning_activity.dart';
import '../../domain/models/mastery_overview.dart';
import '../../domain/models/recommended_activity.dart';
import '../../domain/models/student_dashboard_data.dart';
import '../../domain/models/student_profile.dart';

/// Temporary development-only fixtures for the Student Dashboard.
///
/// Used exclusively by [MockStudentDashboardRepository] while backend domain
/// endpoints are under development. Never treat these values as real learner
/// performance data.
abstract final class MockStudentDashboardFixtures {
  static StudentDashboardData buildDashboard({DateTime? now}) {
    final reference = now ?? DateTime.now();
    final courses = buildCourses();

    return StudentDashboardData(
      profile: buildProfile(),
      overview: buildOverview(),
      enrolledCourses: courses,
      upcomingAssessments: buildUpcomingAssessments(reference),
      recentActivities: buildRecentActivities(reference),
      weakConcepts: buildWeakConcepts(),
      recommendations: buildRecommendations(),
      progressTrends: buildProgressTrends(reference),
      isDevelopmentFixture: true,
      dataSourceNotice:
          'Development Preview Data — Showing sample student fixtures while '
          'backend studentDashboard, course, and learningProgress endpoints are '
          'in progress.',
    );
  }

  static StudentProfileSummary buildProfile() {
    return const StudentProfileSummary(
      userId: 'dev-student-001',
      displayName: 'Maya Lin',
      email: 'maya.lin@learnpulse.dev',
      academicTrack: 'B.S. Computer Science & Applied Math',
      termLabel: 'Fall Term · Week 8',
    );
  }

  static LearningOverviewMetrics buildOverview() {
    return const LearningOverviewMetrics(
      enrolledCoursesCount: 3,
      overallProgressPercent: 68,
      averageMasteryPercent: 72,
      overallBand: MasteryBand.proficient,
      masteryDeltaPercent: 4.5,
      bandDistribution: {
        MasteryBand.mastered: 9,
        MasteryBand.proficient: 8,
        MasteryBand.developing: 5,
        MasteryBand.critical: 2,
        MasteryBand.unassessed: 2,
      },
    );
  }

  static List<EnrolledCourseSummary> buildCourses() {
    return const [
      EnrolledCourseSummary(
        courseId: 'cs-204',
        code: 'CS 204',
        title: 'Data Structures & Algorithms',
        instructorName: 'Dr. Elena Rostova',
        completionPercent: 74,
        averageMasteryPercent: 78,
        masteryBand: MasteryBand.proficient,
        totalConcepts: 10,
        masteredConcepts: 5,
        upcomingAssessmentCount: 1,
      ),
      EnrolledCourseSummary(
        courseId: 'math-210',
        code: 'MATH 210',
        title: 'Linear Algebra & Matrix Methods',
        instructorName: 'Prof. David Park',
        completionPercent: 61,
        averageMasteryPercent: 59,
        masteryBand: MasteryBand.developing,
        totalConcepts: 9,
        masteredConcepts: 2,
        upcomingAssessmentCount: 1,
      ),
      EnrolledCourseSummary(
        courseId: 'phys-115',
        code: 'PHYS 115',
        title: 'Applied Probability & Signals',
        instructorName: 'Dr. Priya Nair',
        completionPercent: 69,
        averageMasteryPercent: 79,
        masteryBand: MasteryBand.proficient,
        totalConcepts: 7,
        masteredConcepts: 2,
        upcomingAssessmentCount: 1,
      ),
    ];
  }

  static CourseDetailSummary buildCourseDetail(String courseId) {
    final courses = buildCourses();
    final course = courses.firstWhere(
      (item) => item.courseId == courseId,
      orElse: () => courses.first,
    );

    return switch (course.courseId) {
      'cs-204' => CourseDetailSummary(
        course: course,
        description:
            'Core algorithmic analysis, trees, graph traversal, and dynamic '
            'programming with server-graded mastery checkpoints.',
        conceptHighlights: const [
          'Asymptotic Complexity & Recurrences',
          'Balanced Binary Search Trees',
          'Shortest Paths & Topological Sort',
          'Dynamic Programming State Transitions',
        ],
        recentMilestone: 'Completed Graph Traversal Quiz (82%)',
        activeRecoveryTaskCount: 1,
      ),
      'math-210' => CourseDetailSummary(
        course: course,
        description:
            'Vector spaces, linear transformations, eigenvalues, and '
            'orthogonality with prerequisite recovery support.',
        conceptHighlights: const [
          'Row Reduction & Rank-Nullity',
          'Basis & Subspace Projections',
          'Eigenvalues & Diagonalization',
          'Singular Value Decomposition',
        ],
        recentMilestone: 'Recovery Task Active: Matrix Inverses',
        activeRecoveryTaskCount: 2,
      ),
      _ => CourseDetailSummary(
        course: course,
        description:
            'Discrete and continuous probability models, expectation, and '
            'linear system signal fundamentals.',
        conceptHighlights: const [
          'Conditional Probability & Bayes Rule',
          'Random Variables & Variance',
          'Joint Distributions & Covariance',
        ],
        recentMilestone: 'Mastered Bayes Theorem Checkpoint',
        activeRecoveryTaskCount: 1,
      ),
    };
  }

  static List<UpcomingAssessmentItem> buildUpcomingAssessments(DateTime now) {
    return [
      UpcomingAssessmentItem(
        assessmentId: 'asm-math-eigen',
        title: 'Eigenvalues & Diagonalization Quiz',
        courseId: 'math-210',
        courseCode: 'MATH 210',
        courseTitle: 'Linear Algebra & Matrix Methods',
        dueAt: now.add(const Duration(hours: 20)),
        status: AssessmentScheduleStatus.dueSoon,
        questionCount: 12,
        estimatedMinutes: 25,
      ),
      UpcomingAssessmentItem(
        assessmentId: 'asm-cs-dp',
        title: 'Dynamic Programming Practice Check',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        courseTitle: 'Data Structures & Algorithms',
        dueAt: now.add(const Duration(days: 3)),
        status: AssessmentScheduleStatus.inProgress,
        questionCount: 8,
        estimatedMinutes: 18,
      ),
      UpcomingAssessmentItem(
        assessmentId: 'asm-phys-cov',
        title: 'Joint Distributions Module Exam',
        courseId: 'phys-115',
        courseCode: 'PHYS 115',
        courseTitle: 'Applied Probability & Signals',
        dueAt: now.add(const Duration(days: 6)),
        status: AssessmentScheduleStatus.scheduled,
        questionCount: 18,
        estimatedMinutes: 40,
      ),
    ];
  }

  static List<LearningActivityItem> buildRecentActivities(DateTime now) {
    return [
      LearningActivityItem(
        id: 'act-1',
        type: LearningActivityType.assessmentCompleted,
        title: 'Shortest Paths & Topological Sort Quiz',
        courseCode: 'CS 204',
        occurredAt: now.subtract(const Duration(hours: 3)),
        outcomeSummary: 'Scored 82% · Mastery +6%',
      ),
      LearningActivityItem(
        id: 'act-2',
        type: LearningActivityType.recoveryTaskCompleted,
        title: 'Reviewed Matrix Determinant Citations (pp. 42–46)',
        courseCode: 'MATH 210',
        occurredAt: now.subtract(const Duration(hours: 19)),
        outcomeSummary: 'Recovery task marked complete',
      ),
      LearningActivityItem(
        id: 'act-3',
        type: LearningActivityType.masteryImproved,
        title: 'Conditional Probability & Bayes Rule',
        courseCode: 'PHYS 115',
        occurredAt: now.subtract(const Duration(days: 2)),
        outcomeSummary: 'Advanced from Developing to Proficient (79%)',
      ),
      LearningActivityItem(
        id: 'act-4',
        type: LearningActivityType.lessonReviewed,
        title: 'Recurrence Relations Lecture Notes',
        courseCode: 'CS 204',
        occurredAt: now.subtract(const Duration(days: 4)),
        outcomeSummary: '15 min study session logged',
      ),
    ];
  }

  static List<WeakConceptItem> buildWeakConcepts() {
    return const [
      WeakConceptItem(
        conceptId: 'con-eigen',
        title: 'Eigenvalues & Characteristic Polynomials',
        courseId: 'math-210',
        courseCode: 'MATH 210',
        masteryPercent: 36,
        confidencePercent: 72,
        band: MasteryBand.critical,
        suggestedAction: 'Review determinant prerequisite & solve 5 drills',
        targetRouteHint: 'recovery',
      ),
      WeakConceptItem(
        conceptId: 'con-dp-state',
        title: 'Dynamic Programming State Transitions',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        masteryPercent: 48,
        confidencePercent: 64,
        band: MasteryBand.developing,
        suggestedAction: 'Complete bottom-up recurrence practice set',
        targetRouteHint: 'assessments',
      ),
      WeakConceptItem(
        conceptId: 'con-orthog',
        title: 'Orthogonal Projections & Gram-Schmidt',
        courseId: 'math-210',
        courseCode: 'MATH 210',
        masteryPercent: 57,
        confidencePercent: 58,
        band: MasteryBand.developing,
        suggestedAction: 'Read Ch. 4 projection examples (pp. 88–92)',
        targetRouteHint: 'recovery',
      ),
    ];
  }

  static List<RecommendedActivityItem> buildRecommendations() {
    return const [
      RecommendedActivityItem(
        id: 'rec-1',
        title: 'Prerequisite Check: Matrix Determinants & Inverses',
        conceptName: 'Eigenvalues & Characteristic Polynomials',
        courseCode: 'MATH 210',
        kind: RecommendedActivityKind.prerequisiteRecovery,
        priority: RecommendationPriority.high,
        estimatedMinutes: 15,
        rationale:
            'Unblocks Eigenvalues mastery before tomorrow\'s MATH 210 quiz.',
        actionLabel: 'Open Recovery Task',
      ),
      RecommendedActivityItem(
        id: 'rec-2',
        title: 'Targeted Drill: Tabulation vs. Memoization',
        conceptName: 'Dynamic Programming State Transitions',
        courseCode: 'CS 204',
        kind: RecommendedActivityKind.practiceQuiz,
        priority: RecommendationPriority.medium,
        estimatedMinutes: 12,
        rationale:
            'Raises confidence above 75% on recent DP subproblem mistakes.',
        actionLabel: 'Start Practice',
      ),
      RecommendedActivityItem(
        id: 'rec-3',
        title: 'Guided Summary: Gram-Schmidt Orthogonalization',
        conceptName: 'Orthogonal Projections & Gram-Schmidt',
        courseCode: 'MATH 210',
        kind: RecommendedActivityKind.conceptReview,
        priority: RecommendationPriority.routine,
        estimatedMinutes: 10,
        rationale: 'Reinforces subspace projection formulas from lecture PDF.',
        actionLabel: 'Review Concept',
      ),
    ];
  }

  static List<ProgressTrendPoint> buildProgressTrends(DateTime now) {
    const scores = [58.0, 61.0, 60.0, 65.0, 68.0, 72.0];
    const completions = [38.0, 44.0, 50.0, 56.0, 63.0, 68.0];
    const labels = ['Wk 3', 'Wk 4', 'Wk 5', 'Wk 6', 'Wk 7', 'Wk 8'];

    return List.generate(labels.length, (index) {
      return ProgressTrendPoint(
        label: labels[index],
        recordedAt: now.subtract(
          Duration(days: (labels.length - 1 - index) * 7),
        ),
        masteryPercent: scores[index],
        completionPercent: completions[index],
      );
    });
  }
}
