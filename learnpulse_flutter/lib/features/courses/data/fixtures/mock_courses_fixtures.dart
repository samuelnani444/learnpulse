import '../../../../core/theme/app_colors.dart';
import '../../domain/models/course_models.dart';

/// Stateful in-memory development fixtures backing [MockCoursesRepository]
/// strictly for `ALLOW_DEMO_PREVIEW=true` offline preview and widget tests.
class MockCoursesFixtures {
  MockCoursesFixtures({DateTime? clock})
    : _now = clock ?? DateTime.utc(2026, 12, 18, 12) {
    _seed();
  }

  final DateTime _now;
  int _sequence = 100;

  final List<TeacherCourseItem> courses = [];
  final Map<String, List<CourseSubjectItem>> subjectsByCourse = {};
  final Map<String, CourseEnrollmentRecord> studentEnrollments = {};
  final Map<String, CourseMasterySnapshot> studentMasteryByCourse = {};

  void _seed() {
    const cs101Id = '11111111-1111-4111-8111-111111111101';
    const math201Id = '11111111-1111-4111-8111-111111111201';
    const phys105Id = '11111111-1111-4111-8111-111111111105';
    const bio301Id = '11111111-1111-4111-8111-111111111301';

    courses.addAll([
      TeacherCourseItem(
        courseId: cs101Id,
        code: 'CS101',
        title: 'Foundations of Algorithms & Data Structures',
        description:
            'Asymptotic complexity, recursion, trees, graphs, and dynamic programming.',
        instructorName: 'Dr. Elena Rostova',
        isPublished: true,
        subjectCount: 2,
        activeEnrollmentCount: 28,
        createdAt: _now.subtract(const Duration(days: 45)),
        updatedAt: _now.subtract(const Duration(days: 2)),
      ),
      TeacherCourseItem(
        courseId: math201Id,
        code: 'MATH201',
        title: 'Linear Algebra & Matrix Theory',
        description:
            'Vector spaces, eigenvalues, orthogonality, and SVD decompositions.',
        instructorName: 'Dr. Elena Rostova',
        isPublished: true,
        subjectCount: 2,
        activeEnrollmentCount: 24,
        createdAt: _now.subtract(const Duration(days: 40)),
        updatedAt: _now.subtract(const Duration(days: 4)),
      ),
      TeacherCourseItem(
        courseId: phys105Id,
        code: 'PHYS105',
        title: 'Applied Mechanics & Electromagnetism',
        description:
            'Newtonian dynamics, Gauss law, Maxwell equations, and circuit transients.',
        instructorName: 'Prof. Marcus Vance',
        isPublished: true,
        subjectCount: 1,
        activeEnrollmentCount: 19,
        createdAt: _now.subtract(const Duration(days: 30)),
        updatedAt: _now.subtract(const Duration(days: 5)),
      ),
      TeacherCourseItem(
        courseId: bio301Id,
        code: 'BIO301',
        title: 'Computational Genomics Lab',
        description:
            'Draft syllabus covering sequence alignment and HMM gene finding.',
        instructorName: 'Dr. Elena Rostova',
        isPublished: false,
        subjectCount: 1,
        activeEnrollmentCount: 0,
        createdAt: _now.subtract(const Duration(days: 10)),
        updatedAt: _now.subtract(const Duration(days: 1)),
      ),
    ]);

    subjectsByCourse[cs101Id] = [
      CourseSubjectItem(
        subjectId: '22222222-2222-4222-8222-222222222101',
        courseId: cs101Id,
        code: 'MOD1',
        title: 'Asymptotics & Recurrence Relations',
        description: 'Master theorem, recursion trees, and tight bounds.',
        sortOrder: 1,
        createdAt: _now.subtract(const Duration(days: 44)),
        updatedAt: _now.subtract(const Duration(days: 10)),
      ),
      CourseSubjectItem(
        subjectId: '22222222-2222-4222-8222-222222222102',
        courseId: cs101Id,
        code: 'MOD2',
        title: 'Graph Traversal & Shortest Paths',
        description: 'BFS, DFS, topological ordering, and Dijkstra.',
        sortOrder: 2,
        createdAt: _now.subtract(const Duration(days: 42)),
        updatedAt: _now.subtract(const Duration(days: 8)),
      ),
    ];

    subjectsByCourse[math201Id] = [
      CourseSubjectItem(
        subjectId: '22222222-2222-4222-8222-222222222201',
        courseId: math201Id,
        code: 'LIN1',
        title: 'Vector Spaces & Basis',
        description: 'Linear independence, span, rank, and nullspace.',
        sortOrder: 1,
        createdAt: _now.subtract(const Duration(days: 38)),
        updatedAt: _now.subtract(const Duration(days: 9)),
      ),
      CourseSubjectItem(
        subjectId: '22222222-2222-4222-8222-222222222202',
        courseId: math201Id,
        code: 'LIN2',
        title: 'Eigenvalues & Diagonalization',
        description: 'Characteristic polynomials and spectral theorem.',
        sortOrder: 2,
        createdAt: _now.subtract(const Duration(days: 35)),
        updatedAt: _now.subtract(const Duration(days: 6)),
      ),
    ];

    subjectsByCourse[phys105Id] = [
      CourseSubjectItem(
        subjectId: '22222222-2222-4222-8222-222222222301',
        courseId: phys105Id,
        code: 'EM1',
        title: 'Electrostatics & Gauss Law',
        description: 'Flux integrals and electric potential.',
        sortOrder: 1,
        createdAt: _now.subtract(const Duration(days: 28)),
        updatedAt: _now.subtract(const Duration(days: 5)),
      ),
    ];

    subjectsByCourse[bio301Id] = [
      CourseSubjectItem(
        subjectId: '22222222-2222-4222-8222-222222222401',
        courseId: bio301Id,
        code: 'GEN1',
        title: 'Sequence Alignment',
        description: 'Needleman-Wunsch and Smith-Waterman DP tables.',
        sortOrder: 1,
        createdAt: _now.subtract(const Duration(days: 9)),
        updatedAt: _now.subtract(const Duration(days: 1)),
      ),
    ];

    studentEnrollments[cs101Id] = CourseEnrollmentRecord(
      courseId: cs101Id,
      courseCode: 'CS101',
      courseTitle: 'Foundations of Algorithms & Data Structures',
      instructorName: 'Dr. Elena Rostova',
      status: CourseEnrollmentState.active,
      enrolledAt: _now.subtract(const Duration(days: 30)),
      updatedAt: _now.subtract(const Duration(days: 30)),
    );

    studentEnrollments[phys105Id] = CourseEnrollmentRecord(
      courseId: phys105Id,
      courseCode: 'PHYS105',
      courseTitle: 'Applied Mechanics & Electromagnetism',
      instructorName: 'Prof. Marcus Vance',
      status: CourseEnrollmentState.withdrawn,
      enrolledAt: _now.subtract(const Duration(days: 22)),
      updatedAt: _now.subtract(const Duration(days: 12)),
    );

    studentMasteryByCourse[cs101Id] = const CourseMasterySnapshot(
      courseId: cs101Id,
      code: 'CS101',
      title: 'Foundations of Algorithms & Data Structures',
      instructorName: 'Dr. Elena Rostova',
      completionPercent: 72,
      averageMasteryPercent: 79,
      masteryBand: MasteryBand.proficient,
      totalConcepts: 8,
      masteredConcepts: 6,
      upcomingAssessmentCount: 1,
    );
  }

  String nextUuid(String prefix) {
    _sequence += 1;
    final suffix = _sequence.toString().padLeft(12, '0');
    return '$prefix-0000-4000-8000-$suffix';
  }
}
