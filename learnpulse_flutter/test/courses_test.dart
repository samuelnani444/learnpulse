import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_route.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/app_colors.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/courses/data/mappers/course_dto_mapper.dart';
import 'package:learnpulse/features/courses/data/repositories/mock_courses_repository.dart';
import 'package:learnpulse/features/courses/data/repositories/serverpod_courses_repository.dart';
import 'package:learnpulse/features/courses/domain/models/course_models.dart';
import 'package:learnpulse/features/courses/domain/repositories/courses_repository.dart';
import 'package:learnpulse/features/courses/presentation/controllers/student_courses_controller.dart';
import 'package:learnpulse/features/courses/presentation/controllers/teacher_courses_controller.dart';
import 'package:learnpulse/features/courses/presentation/screens/student_courses_screen.dart';
import 'package:learnpulse/features/courses/presentation/screens/teacher_courses_screen.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;
import 'package:learnpulse_client/learnpulse_client.dart'
    as client_dto
    show MasteryBand;
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import 'helpers/fake_auth_gateway.dart';

class _FakeCoursesClient extends Client {
  _FakeCoursesClient() : super('http://localhost:8080/');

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
      throw UnimplementedError('No handler registered for $key');
    }
    return (await handler(args)) as T;
  }
}

class _FailingThenWorkingCoursesRepository implements CoursesRepository {
  _FailingThenWorkingCoursesRepository(this.delegate);

  final CoursesRepository delegate;
  bool shouldFail = true;

  @override
  bool get isDevelopmentFixture => false;

  @override
  Future<List<CourseCatalogItem>> listAvailableCourses() async {
    if (shouldFail) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.network,
        userMessage: 'Temporary backend outage.',
      );
    }
    return delegate.listAvailableCourses();
  }

  @override
  Future<List<CourseMasterySnapshot>> getMyCourses() => delegate.getMyCourses();

  @override
  Future<CourseDetails> getCourseDetails(String courseId) =>
      delegate.getCourseDetails(courseId);

  @override
  Future<List<CourseSubjectItem>> getCourseSubjects(String courseId) =>
      delegate.getCourseSubjects(courseId);

  @override
  Future<CourseEnrollmentRecord> enrollInCourse(String courseId) =>
      delegate.enrollInCourse(courseId);

  @override
  Future<CourseEnrollmentRecord> withdrawFromCourse(String courseId) =>
      delegate.withdrawFromCourse(courseId);

  @override
  Future<List<CourseEnrollmentRecord>> getMyEnrollments() =>
      delegate.getMyEnrollments();

  @override
  Future<List<TeacherCourseItem>> getTeacherCourses() =>
      delegate.getTeacherCourses();

  @override
  Future<TeacherCourseItem> createCourse(CourseFormInput input) =>
      delegate.createCourse(input);

  @override
  Future<TeacherCourseItem> updateCourse(
    String courseId,
    CourseFormInput input,
  ) => delegate.updateCourse(courseId, input);

  @override
  Future<TeacherCourseItem> publishCourse(String courseId, bool isPublished) =>
      delegate.publishCourse(courseId, isPublished);

  @override
  Future<CourseSubjectItem> createSubject(
    String courseId,
    SubjectFormInput input,
  ) => delegate.createSubject(courseId, input);

  @override
  Future<CourseSubjectItem> updateSubject(
    String subjectId,
    SubjectFormInput input,
  ) => delegate.updateSubject(subjectId, input);
}

void main() {
  group('CourseDtoMapper & ServerpodCoursesRepository', () {
    const courseUuid = '11111111-1111-4111-8111-111111111101';
    const subjectUuid = '22222222-2222-4222-8222-222222222101';

    test('maps generated Serverpod course, subject, and enrollment DTOs', () {
      final now = DateTime.utc(2026, 12, 19, 10);

      final catalog = CourseDtoMapper.fromCatalogDto(
        CourseCatalogItemDto(
          courseId: courseUuid,
          code: 'CS101',
          title: 'Algorithms',
          description: null,
          instructorName: 'Dr. Ada',
          subjectCount: 3,
          isEnrolled: true,
        ),
      );
      expect(catalog.courseId, courseUuid);
      expect(catalog.description, isNull);
      expect(catalog.isEnrolled, isTrue);

      final detail = CourseDtoMapper.fromCourseDetailDto(
        CourseDetailDto(
          course: EnrolledCourseSummaryDto(
            courseId: courseUuid,
            code: 'CS101',
            title: 'Algorithms',
            instructorName: 'Dr. Ada',
            completionPercent: 55,
            averageMasteryPercent: 78,
            masteryBand: client_dto.MasteryBand.proficient,
            totalConcepts: 10,
            masteredConcepts: 7,
            upcomingAssessmentCount: 1,
          ),
          description: 'Core algorithms.',
          conceptHighlights: const ['Graphs', 'DP'],
          recentMilestone: 'Passed Diagnostic',
          activeRecoveryTaskCount: 2,
        ),
      );
      expect(detail.summary.masteryBand, MasteryBand.proficient);
      expect(detail.conceptHighlights, ['Graphs', 'DP']);
      expect(detail.activeRecoveryTaskCount, 2);

      final subject = CourseDtoMapper.fromSubjectDto(
        SubjectDto(
          subjectId: subjectUuid,
          courseId: courseUuid,
          code: 'MOD1',
          title: 'Recursion',
          description: null,
          sortOrder: 1,
          createdAt: now,
          updatedAt: now,
        ),
      );
      expect(subject.subjectId, subjectUuid);
      expect(subject.description, isNull);

      final enrollment = CourseDtoMapper.fromEnrollmentDto(
        EnrollmentDto(
          courseId: courseUuid,
          courseCode: 'CS101',
          courseTitle: 'Algorithms',
          instructorName: 'Dr. Ada',
          status: EnrollmentStatus.withdrawn,
          enrolledAt: now,
          updatedAt: now,
        ),
      );
      expect(enrollment.status, CourseEnrollmentState.withdrawn);
      expect(enrollment.isActive, isFalse);

      final teacherCourse = CourseDtoMapper.fromTeacherCourseDto(
        TeacherCourseSummaryDto(
          courseId: courseUuid,
          code: 'CS101',
          title: 'Algorithms',
          description: 'Intro course',
          instructorName: 'Dr. Ada',
          isPublished: false,
          subjectCount: 2,
          activeEnrollmentCount: 14,
          createdAt: now,
          updatedAt: now,
        ),
      );
      expect(teacherCourse.isPublished, isFalse);
      expect(teacherCourse.activeEnrollmentCount, 14);
    });

    test(
      'calls real Serverpod endpoints for student & teacher operations',
      () async {
        final now = DateTime.utc(2026, 12, 19, 10);
        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.listAvailableCourses'] = (_) async => [
          CourseCatalogItemDto(
            courseId: courseUuid,
            code: 'CS101',
            title: 'Algorithms',
            description: 'Graphs & DP',
            instructorName: 'Dr. Ada',
            subjectCount: 1,
            isEnrolled: false,
          ),
        ];
        fakeClient.handlers['course.getMyCourses'] = (_) async => [
          EnrolledCourseSummaryDto(
            courseId: courseUuid,
            code: 'CS101',
            title: 'Algorithms',
            instructorName: 'Dr. Ada',
            completionPercent: 0,
            averageMasteryPercent: 0,
            masteryBand: client_dto.MasteryBand.unassessed,
            totalConcepts: 0,
            masteredConcepts: 0,
            upcomingAssessmentCount: 0,
          ),
        ];
        fakeClient.handlers['enrollment.enrollInCourse'] = (args) async =>
            EnrollmentDto(
              courseId: args['courseId'] as String,
              courseCode: 'CS101',
              courseTitle: 'Algorithms',
              instructorName: 'Dr. Ada',
              status: EnrollmentStatus.active,
              enrolledAt: now,
              updatedAt: now,
            );
        fakeClient.handlers['course.createCourse'] = (args) async {
          final req = args['request'] as CourseRequest;
          return TeacherCourseSummaryDto(
            courseId: courseUuid,
            code: req.code,
            title: req.title,
            description: req.description,
            instructorName: req.instructorDisplayName ?? 'Dr. Ada',
            isPublished: false,
            subjectCount: 0,
            activeEnrollmentCount: 0,
            createdAt: now,
            updatedAt: now,
          );
        };
        fakeClient.handlers['course.publishCourse'] = (args) async =>
            TeacherCourseSummaryDto(
              courseId: args['courseId'] as String,
              code: 'CS101',
              title: 'Algorithms',
              instructorName: 'Dr. Ada',
              isPublished: args['isPublished'] as bool,
              subjectCount: 0,
              activeEnrollmentCount: 0,
              createdAt: now,
              updatedAt: now,
            );
        fakeClient.handlers['course.createSubject'] = (args) async {
          final req = args['request'] as SubjectRequest;
          return SubjectDto(
            subjectId: subjectUuid,
            courseId: args['courseId'] as String,
            code: req.code,
            title: req.title,
            description: req.description,
            sortOrder: req.sortOrder,
            createdAt: now,
            updatedAt: now,
          );
        };

        final repo = ServerpodCoursesRepository(fakeClient);
        expect(repo.isDevelopmentFixture, isFalse);

        final catalog = await repo.listAvailableCourses();
        expect(catalog.single.code, 'CS101');

        final enrolled = await repo.enrollInCourse(courseUuid);
        expect(enrolled.isActive, isTrue);

        final myCourses = await repo.getMyCourses();
        expect(myCourses.single.masteryBand, MasteryBand.unassessed);

        final created = await repo.createCourse(
          const CourseFormInput(
            code: 'cs101',
            title: 'Algorithms',
            description: 'Graphs',
          ),
        );
        expect(created.code, 'CS101');
        expect(created.isPublished, isFalse);

        final published = await repo.publishCourse(courseUuid, true);
        expect(published.isPublished, isTrue);

        final subject = await repo.createSubject(
          courseUuid,
          const SubjectFormInput(
            code: 'mod1',
            title: 'Complexity',
            sortOrder: 1,
          ),
        );
        expect(subject.code, 'MOD1');
      },
    );

    test(
      'maps CourseException and triggers onUnauthorized on HTTP 401 without mock fallback',
      () async {
        var expiredCalls = 0;
        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['enrollment.enrollInCourse'] = (_) async {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message: 'You are already enrolled in CS101.',
          );
        };
        fakeClient.handlers['course.listAvailableCourses'] = (_) async {
          throw ServerpodClientUnauthorized();
        };

        final repo = ServerpodCoursesRepository(
          fakeClient,
          onUnauthorized: () {
            expiredCalls++;
          },
        );

        await expectLater(
          () => repo.enrollInCourse(courseUuid),
          throwsA(
            isA<CourseRepositoryException>()
                .having((e) => e.isDuplicate, 'isDuplicate', isTrue)
                .having(
                  (e) => e.userMessage,
                  'userMessage',
                  'You are already enrolled in CS101.',
                ),
          ),
        );

        await expectLater(
          repo.listAvailableCourses,
          throwsA(
            isA<CourseRepositoryException>().having(
              (e) => e.isUnauthorized,
              'isUnauthorized',
              isTrue,
            ),
          ),
        );
        expect(expiredCalls, 1);
      },
    );

    test(
      'triggers AuthController.handleSessionExpired on repository 401',
      () async {
        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
          verifiedRole: AppRole.student,
        );
        final auth = AuthController(gateway: gateway);
        addTearDown(() {
          auth.dispose();
          gateway.dispose();
        });

        await auth.initialize();
        expect(auth.isAuthenticated, isTrue);

        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.getMyCourses'] = (_) async {
          throw ServerpodClientUnauthorized();
        };

        final repo = ServerpodCoursesRepository(
          fakeClient,
          onUnauthorized: auth.handleSessionExpired,
        );

        await expectLater(
          repo.getMyCourses,
          throwsA(isA<CourseRepositoryException>()),
        );
        expect(auth.isAuthenticated, isFalse);
        expect(auth.errorMessage, contains('session has expired'));
      },
    );
  });

  group('StudentCoursesScreen workflows', () {
    Widget wrapScreen(Widget child) {
      return MaterialApp(
        theme: AppTheme.light(),
        home: child,
      );
    }

    testWidgets(
      'handles loading, error, retry, catalog render, details, enroll, duplicate error, and withdraw',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final fakeClient = _FakeCoursesClient();
        final now = DateTime.utc(2026, 12, 19, 12);
        const mathId = '11111111-1111-4111-8111-111111111201';
        const csId = '11111111-1111-4111-8111-111111111101';
        var enrolledInMath = false;

        fakeClient.handlers['course.listAvailableCourses'] = (_) async => [
          CourseCatalogItemDto(
            courseId: csId,
            code: 'CS101',
            title: 'Data Structures',
            description: 'Trees and graphs.',
            instructorName: 'Dr. Elena Rostova',
            subjectCount: 2,
            isEnrolled: true,
          ),
          CourseCatalogItemDto(
            courseId: mathId,
            code: 'MATH201',
            title: 'Linear Algebra',
            description: 'Matrices and eigenvalues.',
            instructorName: 'Prof. Euler',
            subjectCount: 1,
            isEnrolled: enrolledInMath,
          ),
        ];
        fakeClient.handlers['course.getMyCourses'] = (_) async => [
          EnrolledCourseSummaryDto(
            courseId: csId,
            code: 'CS101',
            title: 'Data Structures',
            instructorName: 'Dr. Elena Rostova',
            completionPercent: 70,
            averageMasteryPercent: 80,
            masteryBand: client_dto.MasteryBand.proficient,
            totalConcepts: 10,
            masteredConcepts: 7,
            upcomingAssessmentCount: 1,
          ),
          if (enrolledInMath)
            EnrolledCourseSummaryDto(
              courseId: mathId,
              code: 'MATH201',
              title: 'Linear Algebra',
              instructorName: 'Prof. Euler',
              completionPercent: 0,
              averageMasteryPercent: 0,
              masteryBand: client_dto.MasteryBand.unassessed,
              totalConcepts: 0,
              masteredConcepts: 0,
              upcomingAssessmentCount: 0,
            ),
        ];
        fakeClient.handlers['enrollment.getMyEnrollments'] = (_) async => [
          EnrollmentDto(
            courseId: csId,
            courseCode: 'CS101',
            courseTitle: 'Data Structures',
            instructorName: 'Dr. Elena Rostova',
            status: EnrollmentStatus.active,
            enrolledAt: now,
            updatedAt: now,
          ),
          if (enrolledInMath)
            EnrollmentDto(
              courseId: mathId,
              courseCode: 'MATH201',
              courseTitle: 'Linear Algebra',
              instructorName: 'Prof. Euler',
              status: EnrollmentStatus.active,
              enrolledAt: now,
              updatedAt: now,
            ),
        ];
        fakeClient.handlers['course.getCourseDetails'] = (args) async =>
            CourseDetailDto(
              course: EnrolledCourseSummaryDto(
                courseId: args['courseId'] as String,
                code: 'CS101',
                title: 'Data Structures',
                instructorName: 'Dr. Elena Rostova',
                completionPercent: 70,
                averageMasteryPercent: 80,
                masteryBand: client_dto.MasteryBand.proficient,
                totalConcepts: 10,
                masteredConcepts: 7,
                upcomingAssessmentCount: 1,
              ),
              description: 'Trees, heaps, and graph traversal.',
              conceptHighlights: const ['Binary Heaps'],
              recentMilestone: '7 of 10 concepts mastered',
              activeRecoveryTaskCount: 1,
            );
        fakeClient.handlers['course.getCourseSubjects'] = (_) async => [
          SubjectDto(
            subjectId: '22222222-2222-4222-8222-222222222101',
            courseId: csId,
            code: 'MOD1',
            title: 'Graph Traversal',
            description: 'BFS and DFS foundations',
            sortOrder: 1,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        fakeClient.handlers['enrollment.enrollInCourse'] = (args) async {
          if (enrolledInMath) {
            throw CourseException(
              reason: CourseErrorReason.alreadyExists,
              message: 'Already enrolled in MATH201.',
            );
          }
          enrolledInMath = true;
          return EnrollmentDto(
            courseId: mathId,
            courseCode: 'MATH201',
            courseTitle: 'Linear Algebra',
            instructorName: 'Prof. Euler',
            status: EnrollmentStatus.active,
            enrolledAt: now,
            updatedAt: now,
          );
        };
        fakeClient.handlers['enrollment.withdrawFromCourse'] = (args) async {
          enrolledInMath = false;
          return EnrollmentDto(
            courseId: mathId,
            courseCode: 'MATH201',
            courseTitle: 'Linear Algebra',
            instructorName: 'Prof. Euler',
            status: EnrollmentStatus.withdrawn,
            enrolledAt: now,
            updatedAt: now,
          );
        };

        final serverRepo = ServerpodCoursesRepository(fakeClient);
        final flakyRepo = _FailingThenWorkingCoursesRepository(serverRepo);
        final controller = StudentCoursesController(repository: flakyRepo);
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          wrapScreen(StudentCoursesScreen(controller: controller)),
        );
        await tester.pumpAndSettle();

        expect(find.text('Could not load courses'), findsOneWidget);
        expect(find.text('Temporary backend outage.'), findsOneWidget);

        flakyRepo.shouldFail = false;
        await tester.tap(find.text('Try again'));
        await tester.pumpAndSettle();

        expect(find.text('Published Course Catalog'), findsOneWidget);
        expect(find.text('Data Structures'), findsOneWidget);
        expect(find.text('Linear Algebra'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('student_courses_dev_banner')),
          findsNothing,
        );

        // Inspect enrolled course details & subjects
        await tester.tap(find.byKey(const ValueKey('catalog_details_$csId')));
        await tester.pumpAndSettle();
        expect(find.text('Course Subjects'), findsOneWidget);
        expect(find.text('MOD1 · Graph Traversal'), findsOneWidget);
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // Enroll in MATH201
        await tester.tap(find.byKey(const ValueKey('catalog_enroll_$mathId')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('student_courses_success_banner')),
          findsOneWidget,
        );
        expect(
          find.text('Enrolled in MATH201 · Linear Algebra.'),
          findsOneWidget,
        );

        // Duplicate enrollment error surfaced from backend
        final dupOk = await controller.enroll(mathId);
        expect(dupOk, isFalse);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('student_courses_action_error')),
          findsOneWidget,
        );
        expect(find.text('Already enrolled in MATH201.'), findsOneWidget);

        // Withdraw from MATH201 with confirmation dialog
        await tester.ensureVisible(
          find.byKey(const ValueKey('catalog_withdraw_$mathId')),
        );
        await tester.tap(
          find.byKey(const ValueKey('catalog_withdraw_$mathId')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Withdraw from MATH201?'), findsOneWidget);
        await tester.tap(find.text('Withdraw').last);
        await tester.pumpAndSettle();
        expect(
          find.text('Withdrew from MATH201 · Linear Algebra.'),
          findsOneWidget,
        );
      },
    );

    testWidgets('renders empty catalog state when no published courses exist', (
      tester,
    ) async {
      final fakeClient = _FakeCoursesClient();
      fakeClient.handlers['course.listAvailableCourses'] = (_) async =>
          <CourseCatalogItemDto>[];
      fakeClient.handlers['course.getMyCourses'] = (_) async =>
          <EnrolledCourseSummaryDto>[];
      fakeClient.handlers['enrollment.getMyEnrollments'] = (_) async =>
          <EnrollmentDto>[];

      final controller = StudentCoursesController(
        repository: ServerpodCoursesRepository(fakeClient),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        wrapScreen(StudentCoursesScreen(controller: controller)),
      );
      await tester.pumpAndSettle();

      expect(find.text('No published courses available'), findsOneWidget);
      expect(find.text('No enrollments recorded yet'), findsOneWidget);
    });
  });

  group('TeacherCoursesScreen workflows', () {
    testWidgets(
      'creates course, edits course, publishes/unpublishes, and creates/edits subjects',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final repo = MockCoursesRepository();
        final controller = TeacherCoursesController(repository: repo);
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: TeacherCoursesScreen(controller: controller),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Managed Courses'), findsOneWidget);

        // Create course
        await tester.tap(
          find.byKey(const ValueKey('teacher_create_course_button')),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey('course_form_code_field')),
          'STAT310',
        );
        await tester.enterText(
          find.byKey(const ValueKey('course_form_title_field')),
          'Probability & Stochastic Processes',
        );
        await tester.tap(
          find.byKey(const ValueKey('course_form_submit_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Probability & Stochastic Processes'), findsOneWidget);
        final created = controller.courses.firstWhere(
          (c) => c.code == 'STAT310',
        );
        expect(created.isPublished, isFalse);

        // Publish course
        await tester.tap(
          find.byKey(ValueKey('teacher_course_publish_${created.courseId}')),
        );
        await tester.pumpAndSettle();
        expect(
          controller.courses
              .firstWhere((c) => c.courseId == created.courseId)
              .isPublished,
          isTrue,
        );

        // Edit course
        await tester.tap(
          find.byKey(ValueKey('teacher_course_edit_${created.courseId}')),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('course_form_title_field')),
          'Applied Stochastic Modeling',
        );
        await tester.tap(
          find.byKey(const ValueKey('course_form_submit_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Applied Stochastic Modeling'), findsOneWidget);

        // Manage subjects: add + edit
        await tester.tap(
          find.byKey(ValueKey('teacher_course_subjects_${created.courseId}')),
        );
        await tester.pumpAndSettle();
        expect(find.text('No subjects yet'), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey('teacher_add_subject_button')),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_code_field')),
          'MC1',
        );
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_title_field')),
          'Markov Chains',
        );
        await tester.tap(
          find.byKey(const ValueKey('subject_form_submit_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('1. MC1 · Markov Chains'), findsOneWidget);
        final addedSubject = controller.subjects.single;

        await tester.tap(
          find.byKey(
            ValueKey('teacher_subject_edit_${addedSubject.subjectId}'),
          ),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_title_field')),
          'Discrete-Time Markov Chains',
        );
        await tester.tap(
          find.byKey(const ValueKey('subject_form_submit_button')),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('1. MC1 · Discrete-Time Markov Chains'),
          findsOneWidget,
        );
      },
    );
  });

  group('LearnPulseApp course repository mode isolation', () {
    testWidgets(
      'demo preview uses MockCoursesRepository with dev banner',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final demoRouter = AppRouter();
        final demoTheme = ThemeController();
        final demoGateway = FakeAuthGateway();
        final demoAuth = AuthController(gateway: demoGateway);
        addTearDown(() {
          demoRouter.dispose();
          demoTheme.dispose();
          demoAuth.dispose();
          demoGateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            router: demoRouter,
            themeController: demoTheme,
            authController: demoAuth,
            allowDemoPreview: true,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey('auth_demo_preview_button')),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Published Course Catalog'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('student_courses_dev_banner')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'verified student and teacher use production ServerpodCoursesRepository without dev banner',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.listAvailableCourses'] = (_) async => [
          CourseCatalogItemDto(
            courseId: '11111111-1111-4111-8111-111111111101',
            code: 'PROD101',
            title: 'Production Backend Course',
            instructorName: 'Prof. Server',
            subjectCount: 2,
            isEnrolled: false,
          ),
        ];
        fakeClient.handlers['course.getMyCourses'] = (_) async =>
            <EnrolledCourseSummaryDto>[];
        fakeClient.handlers['enrollment.getMyEnrollments'] = (_) async =>
            <EnrollmentDto>[];

        final prodGateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
          verifiedRole: AppRole.student,
        );
        final prodAuth = AuthController(gateway: prodGateway);
        final prodRouter = AppRouter(initialRoute: AppRoute.studentDashboard);
        final prodTheme = ThemeController();
        final prodCourseRepo = ServerpodCoursesRepository(fakeClient);
        addTearDown(() {
          prodGateway.dispose();
          prodAuth.dispose();
          prodRouter.dispose();
          prodTheme.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            router: prodRouter,
            themeController: prodTheme,
            authController: prodAuth,
            coursesRepository: prodCourseRepo,
            studentDashboardRepository: MockStudentDashboardRepository(),
            teacherDashboardRepository: MockTeacherDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Production Backend Course'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('student_courses_dev_banner')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'pops pushed student course route and open dialog when 401 expires session',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        const courseId = '11111111-1111-4111-8111-111111111101';
        var shouldReturn401 = false;
        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.listAvailableCourses'] = (_) async => [
          CourseCatalogItemDto(
            courseId: courseId,
            code: 'PROD101',
            title: 'Protected Catalog Course',
            instructorName: 'Prof. Server',
            subjectCount: 1,
            isEnrolled: false,
          ),
        ];
        fakeClient.handlers['course.getMyCourses'] = (_) async =>
            <EnrolledCourseSummaryDto>[];
        fakeClient.handlers['enrollment.getMyEnrollments'] = (_) async =>
            <EnrollmentDto>[];
        fakeClient.handlers['enrollment.enrollInCourse'] = (_) async {
          if (shouldReturn401) {
            throw ServerpodClientUnauthorized();
          }
          throw UnimplementedError();
        };

        final prodGateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
          verifiedRole: AppRole.student,
        );
        final prodAuth = AuthController(gateway: prodGateway);
        final prodRouter = AppRouter(initialRoute: AppRoute.studentDashboard);
        final prodTheme = ThemeController();
        final prodCourseRepo = ServerpodCoursesRepository(
          fakeClient,
          onUnauthorized: prodAuth.handleSessionExpired,
        );
        addTearDown(() {
          prodGateway.dispose();
          prodAuth.dispose();
          prodRouter.dispose();
          prodTheme.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            router: prodRouter,
            themeController: prodTheme,
            authController: prodAuth,
            coursesRepository: prodCourseRepo,
            studentDashboardRepository: MockStudentDashboardRepository(),
            teacherDashboardRepository: MockTeacherDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.pumpAndSettle();

        expect(find.byType(StudentCoursesScreen), findsOneWidget);
        final retiredStudentController = tester
            .widget<StudentCoursesScreen>(find.byType(StudentCoursesScreen))
            .controller;

        // Open detail dialog on top of pushed route.
        await tester.tap(
          find.byKey(const ValueKey('catalog_details_$courseId')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Enroll Now'), findsOneWidget);

        // Trigger 401 while dialog + pushed route are both active.
        shouldReturn401 = true;
        await tester.tap(find.text('Enroll Now'));
        await tester.pumpAndSettle();

        expect(prodAuth.isAuthenticated, isFalse);
        expect(find.byType(StudentCoursesScreen), findsNothing);
        expect(find.text('Enroll Now'), findsNothing);
        expect(find.text('Published Course Catalog'), findsNothing);
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
        expect(find.textContaining('session has expired'), findsOneWidget);
        expect(retiredStudentController.hasActiveListeners, isFalse);
        expect(retiredStudentController.isDisposed, isTrue);
      },
    );

    testWidgets(
      'pops pushed teacher course route and subject dialog on 401 expiry',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final now = DateTime.utc(2026, 12, 19, 12);
        const courseId = '11111111-1111-4111-8111-111111111101';
        var shouldReturn401 = false;
        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.getTeacherCourses'] = (_) async => [
          TeacherCourseSummaryDto(
            courseId: courseId,
            code: 'CS101',
            title: 'Algorithms',
            instructorName: 'Dr. Ada',
            isPublished: true,
            subjectCount: 0,
            activeEnrollmentCount: 5,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        fakeClient.handlers['course.getCourseSubjects'] = (_) async {
          if (shouldReturn401) {
            throw ServerpodClientUnauthorized();
          }
          return <SubjectDto>[];
        };

        final prodGateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(
            role: AppRole.teacher,
          ),
          verifiedRole: AppRole.teacher,
        );
        final prodAuth = AuthController(gateway: prodGateway);
        final prodRouter = AppRouter(initialRole: AppWorkspaceRole.teacher);
        final prodTheme = ThemeController();
        final prodCourseRepo = ServerpodCoursesRepository(
          fakeClient,
          onUnauthorized: prodAuth.handleSessionExpired,
        );
        addTearDown(() {
          prodGateway.dispose();
          prodAuth.dispose();
          prodRouter.dispose();
          prodTheme.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            router: prodRouter,
            themeController: prodTheme,
            authController: prodAuth,
            coursesRepository: prodCourseRepo,
            studentDashboardRepository: MockStudentDashboardRepository(),
            teacherDashboardRepository: MockTeacherDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(const ValueKey('teacher_manage_courses_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('teacher_manage_courses_button')),
        );
        await tester.pumpAndSettle();
        expect(find.byType(TeacherCoursesScreen), findsOneWidget);
        final retiredTeacherController = tester
            .widget<TeacherCoursesScreen>(find.byType(TeacherCoursesScreen))
            .controller;

        shouldReturn401 = true;
        await tester.tap(
          find.byKey(const ValueKey('teacher_course_subjects_$courseId')),
        );
        await tester.pumpAndSettle();

        expect(prodAuth.isAuthenticated, isFalse);
        expect(find.byType(TeacherCoursesScreen), findsNothing);
        expect(find.text('CS101 · Subjects'), findsNothing);
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
        expect(find.textContaining('session has expired'), findsOneWidget);
        expect(retiredTeacherController.hasActiveListeners, isFalse);
        expect(retiredTeacherController.isDisposed, isTrue);
      },
    );

    testWidgets(
      'invalidates cached courses across user sign-out and student-to-teacher identity changes',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final gateway = _SwitchableUserAuthGateway();
        final fakeClient = _FakeCoursesClient();
        final now = DateTime.utc(2026, 12, 19, 12);

        fakeClient.handlers['course.listAvailableCourses'] = (_) async {
          if (gateway.activeUserKey == 'user-a') {
            return [
              CourseCatalogItemDto(
                courseId: '11111111-1111-4111-8111-111111111101',
                code: 'USERA101',
                title: 'User A Private Course',
                instructorName: 'Prof. Alpha',
                subjectCount: 1,
                isEnrolled: true,
              ),
            ];
          }
          return [
            CourseCatalogItemDto(
              courseId: '11111111-1111-4111-8111-111111111202',
              code: 'USERB202',
              title: 'User B Fresh Course',
              instructorName: 'Prof. Beta',
              subjectCount: 2,
              isEnrolled: false,
            ),
          ];
        };
        fakeClient.handlers['course.getMyCourses'] = (_) async =>
            <EnrolledCourseSummaryDto>[];
        fakeClient.handlers['enrollment.getMyEnrollments'] = (_) async =>
            <EnrollmentDto>[];
        fakeClient.handlers['course.getTeacherCourses'] = (_) async => [
          TeacherCourseSummaryDto(
            courseId: '11111111-1111-4111-8111-111111111303',
            code: 'TEACH303',
            title: 'Teacher C Managed Course',
            instructorName: 'Dr. Gamma',
            isPublished: false,
            subjectCount: 0,
            activeEnrollmentCount: 0,
            createdAt: now,
            updatedAt: now,
          ),
        ];

        final auth = AuthController(
          gateway: gateway,
          resendCooldown: Duration.zero,
        );
        final router = AppRouter();
        final theme = ThemeController();
        final repo = ServerpodCoursesRepository(
          fakeClient,
          onUnauthorized: auth.handleSessionExpired,
        );
        addTearDown(() {
          auth.dispose();
          router.dispose();
          theme.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            router: router,
            themeController: theme,
            authController: auth,
            coursesRepository: repo,
            studentDashboardRepository: MockStudentDashboardRepository(),
            teacherDashboardRepository: MockTeacherDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        Future<void> signInViaOtp(String email) async {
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

        // 1. User A logs in and loads courses
        gateway.configureUser(
          userKey: 'user-a',
          authUserId: '01944c9b-2c45-7000-8000-0000000000a1',
          role: AppRole.student,
        );
        await signInViaOtp('usera@school.edu');
        await tester.ensureVisible(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('User A Private Course'), findsOneWidget);

        // Return to dashboard and sign out
        await tester.pageBack();
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('shell_sign_out_button')));
        await tester.pumpAndSettle();
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);

        // 2. User B logs in as student and must receive fresh courses
        gateway.configureUser(
          userKey: 'user-b',
          authUserId: '01944c9b-2c45-7000-8000-0000000000b2',
          role: AppRole.student,
        );
        await signInViaOtp('userb@school.edu');
        await tester.ensureVisible(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('student_open_course_catalog_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('User B Fresh Course'), findsOneWidget);
        expect(find.text('User A Private Course'), findsNothing);

        // Sign out and switch to Teacher C
        await tester.pageBack();
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('shell_sign_out_button')));
        await tester.pumpAndSettle();

        gateway.configureUser(
          userKey: 'teacher-c',
          authUserId: '01944c9b-2c45-7000-8000-0000000000c3',
          role: AppRole.teacher,
        );
        await signInViaOtp('teacherc@school.edu');
        await tester.ensureVisible(
          find.byKey(const ValueKey('teacher_manage_courses_button')),
        );
        await tester.tap(
          find.byKey(const ValueKey('teacher_manage_courses_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Teacher C Managed Course'), findsOneWidget);
        expect(find.text('User B Fresh Course'), findsNothing);
      },
    );
  });

  group('Subject save failures & screen re-entry refresh regressions', () {
    testWidgets(
      'duplicate subject code and failed update show form error while preserving subjects list',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        const courseId = '11111111-1111-4111-8111-111111111101';
        const subjectId = '22222222-2222-4222-8222-222222222101';
        final now = DateTime.utc(2026, 12, 19, 12);
        var failNextUpdate = true;

        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.getTeacherCourses'] = (_) async => [
          TeacherCourseSummaryDto(
            courseId: courseId,
            code: 'CS101',
            title: 'Algorithms',
            instructorName: 'Dr. Ada',
            isPublished: true,
            subjectCount: 1,
            activeEnrollmentCount: 10,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        final subjectRows = <SubjectDto>[
          SubjectDto(
            subjectId: subjectId,
            courseId: courseId,
            code: 'MOD1',
            title: 'Asymptotics',
            description: 'Big-O analysis',
            sortOrder: 1,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        fakeClient.handlers['course.getCourseSubjects'] = (_) async =>
            List<SubjectDto>.of(subjectRows);
        fakeClient.handlers['course.createSubject'] = (args) async {
          final req = args['request'] as SubjectRequest;
          if (subjectRows.any((s) => s.code == req.code)) {
            throw CourseException(
              reason: CourseErrorReason.alreadyExists,
              message: 'A subject with code ${req.code} already exists.',
            );
          }
          final created = SubjectDto(
            subjectId: '22222222-2222-4222-8222-222222222102',
            courseId: courseId,
            code: req.code,
            title: req.title,
            description: req.description,
            sortOrder: req.sortOrder,
            createdAt: now,
            updatedAt: now,
          );
          subjectRows.add(created);
          return created;
        };
        fakeClient.handlers['course.updateSubject'] = (args) async {
          if (failNextUpdate) {
            throw CourseException(
              reason: CourseErrorReason.invalidInput,
              message: 'Server rejected subject edit.',
            );
          }
          final req = args['request'] as SubjectRequest;
          final updated = SubjectDto(
            subjectId: subjectId,
            courseId: courseId,
            code: req.code,
            title: req.title,
            description: req.description,
            sortOrder: req.sortOrder,
            createdAt: now,
            updatedAt: now,
          );
          subjectRows[0] = updated;
          return updated;
        };

        final controller = TeacherCoursesController(
          repository: ServerpodCoursesRepository(fakeClient),
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: TeacherCoursesScreen(controller: controller),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey('teacher_course_subjects_$courseId')),
        );
        await tester.pumpAndSettle();
        expect(find.text('1. MOD1 · Asymptotics'), findsOneWidget);

        // 1. Attempt duplicate subject code -> error stays inside form dialog
        await tester.tap(
          find.byKey(const ValueKey('teacher_add_subject_button')),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_code_field')),
          'MOD1',
        );
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_title_field')),
          'Duplicate Module',
        );
        await tester.tap(
          find.byKey(const ValueKey('subject_form_submit_button')),
        );
        await tester.pumpAndSettle();

        expect(
          find.text('A subject with code MOD1 already exists.'),
          findsOneWidget,
        );
        // Existing subject list remains intact in parent dialog behind form
        expect(controller.subjectsError, isNull);
        expect(find.text('1. MOD1 · Asymptotics'), findsOneWidget);

        // Retry with unique code directly in the same form dialog
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_code_field')),
          'MOD2',
        );
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_title_field')),
          'Graph Traversal',
        );
        await tester.tap(
          find.byKey(const ValueKey('subject_form_submit_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('1. MOD1 · Asymptotics'), findsOneWidget);
        expect(find.text('2. MOD2 · Graph Traversal'), findsOneWidget);

        // 2. Failed subject update keeps list visible and lets teacher retry
        await tester.tap(
          find.byKey(const ValueKey('teacher_subject_edit_$subjectId')),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('subject_form_title_field')),
          'Asymptotic Complexity',
        );
        await tester.tap(
          find.byKey(const ValueKey('subject_form_submit_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Server rejected subject edit.'), findsOneWidget);
        expect(controller.subjectsError, isNull);
        expect(find.text('1. MOD1 · Asymptotics'), findsOneWidget);

        failNextUpdate = false;
        await tester.tap(
          find.byKey(const ValueKey('subject_form_submit_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('1. MOD1 · Asymptotic Complexity'), findsOneWidget);
      },
    );

    testWidgets(
      're-entering StudentCoursesScreen triggers refresh cleanly without duplicate calls',
      (tester) async {
        tester.view.physicalSize = const Size(1366, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var catalogCalls = 0;
        var includeNewCourse = false;
        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.listAvailableCourses'] = (_) async {
          catalogCalls += 1;
          return [
            CourseCatalogItemDto(
              courseId: '11111111-1111-4111-8111-111111111101',
              code: 'CS101',
              title: 'Initial Course',
              instructorName: 'Dr. Ada',
              subjectCount: 1,
              isEnrolled: false,
            ),
            if (includeNewCourse)
              CourseCatalogItemDto(
                courseId: '11111111-1111-4111-8111-111111111102',
                code: 'NEW202',
                title: 'Newly Published Course',
                instructorName: 'Dr. Ada',
                subjectCount: 1,
                isEnrolled: false,
              ),
          ];
        };
        fakeClient.handlers['course.getMyCourses'] = (_) async =>
            <EnrolledCourseSummaryDto>[];
        fakeClient.handlers['enrollment.getMyEnrollments'] = (_) async =>
            <EnrollmentDto>[];

        final controller = StudentCoursesController(
          repository: ServerpodCoursesRepository(fakeClient),
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              StudentCoursesScreen(controller: controller),
                        ),
                      );
                    },
                    child: const Text('Open Catalog'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // First entry
        await tester.tap(find.text('Open Catalog'));
        await tester.pumpAndSettle();
        expect(catalogCalls, 1);
        expect(find.text('Initial Course'), findsOneWidget);
        expect(find.text('Newly Published Course'), findsNothing);

        // Leave and re-enter after backend publishes a new course
        await tester.pageBack();
        await tester.pumpAndSettle();
        includeNewCourse = true;

        await tester.tap(find.text('Open Catalog'));
        await tester.pumpAndSettle();
        expect(catalogCalls, 2);
        expect(find.text('Newly Published Course'), findsOneWidget);
      },
    );
  });

  group('Async request-sequence guards', () {
    test(
      'StudentCoursesController.inspectCourse discards stale out-of-order responses and honors clearDetails',
      () async {
        const courseAId = '11111111-1111-4111-8111-111111111101';
        const courseBId = '11111111-1111-4111-8111-111111111102';
        final now = DateTime.utc(2026, 12, 19, 12);

        final detailA = Completer<CourseDetailDto>();
        final subjectsA = Completer<List<SubjectDto>>();
        final detailB = Completer<CourseDetailDto>();
        final subjectsB = Completer<List<SubjectDto>>();

        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.getCourseDetails'] = (args) {
          return args['courseId'] == courseAId
              ? detailA.future
              : detailB.future;
        };
        fakeClient.handlers['course.getCourseSubjects'] = (args) {
          return args['courseId'] == courseAId
              ? subjectsA.future
              : subjectsB.future;
        };

        final controller = StudentCoursesController(
          repository: ServerpodCoursesRepository(fakeClient),
        );
        addTearDown(controller.dispose);

        const itemA = CourseCatalogItem(
          courseId: courseAId,
          code: 'CS101',
          title: 'Course A',
          instructorName: 'Prof. A',
          subjectCount: 1,
          isEnrolled: true,
        );
        const itemB = CourseCatalogItem(
          courseId: courseBId,
          code: 'CS202',
          title: 'Course B',
          instructorName: 'Prof. B',
          subjectCount: 1,
          isEnrolled: true,
        );

        final futureA = controller.inspectCourse(itemA);
        final futureB = controller.inspectCourse(itemB);

        // Course B completes first
        detailB.complete(
          CourseDetailDto(
            course: EnrolledCourseSummaryDto(
              courseId: courseBId,
              code: 'CS202',
              title: 'Course B',
              instructorName: 'Prof. B',
              completionPercent: 50,
              averageMasteryPercent: 75,
              masteryBand: client_dto.MasteryBand.proficient,
              totalConcepts: 4,
              masteredConcepts: 3,
              upcomingAssessmentCount: 0,
            ),
            description: 'Fresh Course B details',
            conceptHighlights: const ['Topic B'],
            recentMilestone: 'Active',
            activeRecoveryTaskCount: 0,
          ),
        );
        subjectsB.complete([
          SubjectDto(
            subjectId: '22222222-2222-4222-8222-222222222202',
            courseId: courseBId,
            code: 'SUBB',
            title: 'Subject B',
            sortOrder: 1,
            createdAt: now,
            updatedAt: now,
          ),
        ]);
        await futureB;

        expect(controller.selectedDetails?.summary.courseId, courseBId);
        expect(controller.selectedSubjects.single.code, 'SUBB');
        expect(controller.isLoadingDetails, isFalse);

        // Slow Course A completes afterwards and must be discarded
        detailA.complete(
          CourseDetailDto(
            course: EnrolledCourseSummaryDto(
              courseId: courseAId,
              code: 'CS101',
              title: 'Course A',
              instructorName: 'Prof. A',
              completionPercent: 10,
              averageMasteryPercent: 40,
              masteryBand: client_dto.MasteryBand.critical,
              totalConcepts: 4,
              masteredConcepts: 1,
              upcomingAssessmentCount: 1,
            ),
            description: 'Stale Course A details',
            conceptHighlights: const ['Topic A'],
            recentMilestone: 'Stale',
            activeRecoveryTaskCount: 1,
          ),
        );
        subjectsA.complete([
          SubjectDto(
            subjectId: '22222222-2222-4222-8222-222222222101',
            courseId: courseAId,
            code: 'SUBA',
            title: 'Subject A',
            sortOrder: 1,
            createdAt: now,
            updatedAt: now,
          ),
        ]);
        await futureA;

        expect(controller.inspectedCatalogItem?.courseId, courseBId);
        expect(controller.selectedDetails?.summary.courseId, courseBId);
        expect(controller.selectedSubjects.single.code, 'SUBB');

        // Closing the dialog while an inspection is in flight also discards late completion
        final lateDetail = Completer<CourseDetailDto>();
        final lateSubjects = Completer<List<SubjectDto>>();
        fakeClient.handlers['course.getCourseDetails'] = (_) =>
            lateDetail.future;
        fakeClient.handlers['course.getCourseSubjects'] = (_) =>
            lateSubjects.future;

        final clearedFuture = controller.inspectCourse(itemA);
        controller.clearDetails();
        lateDetail.completeError(
          CourseException(
            reason: CourseErrorReason.notFound,
            message: 'Stale error',
          ),
        );
        lateSubjects.complete(const []);
        await clearedFuture;

        expect(controller.inspectedCatalogItem, isNull);
        expect(controller.selectedDetails, isNull);
        expect(controller.selectedSubjects, isEmpty);
        expect(controller.detailsError, isNull);
        expect(controller.isLoadingDetails, isFalse);
      },
    );

    test(
      'TeacherCoursesController.loadSubjects discards stale out-of-order responses and honors clearSubjects',
      () async {
        const courseAId = '11111111-1111-4111-8111-111111111101';
        const courseBId = '11111111-1111-4111-8111-111111111102';
        final now = DateTime.utc(2026, 12, 19, 12);

        final subjectsA = Completer<List<SubjectDto>>();
        final subjectsB = Completer<List<SubjectDto>>();

        final fakeClient = _FakeCoursesClient();
        fakeClient.handlers['course.getCourseSubjects'] = (args) {
          return args['courseId'] == courseAId
              ? subjectsA.future
              : subjectsB.future;
        };

        final controller = TeacherCoursesController(
          repository: ServerpodCoursesRepository(fakeClient),
        );
        addTearDown(controller.dispose);

        final courseA = TeacherCourseItem(
          courseId: courseAId,
          code: 'CS101',
          title: 'Course A',
          instructorName: 'Dr. Ada',
          isPublished: true,
          subjectCount: 1,
          activeEnrollmentCount: 5,
          createdAt: now,
          updatedAt: now,
        );
        final courseB = TeacherCourseItem(
          courseId: courseBId,
          code: 'CS202',
          title: 'Course B',
          instructorName: 'Dr. Ada',
          isPublished: true,
          subjectCount: 1,
          activeEnrollmentCount: 8,
          createdAt: now,
          updatedAt: now,
        );

        final futureA = controller.loadSubjects(courseA);
        final futureB = controller.loadSubjects(courseB);

        subjectsB.complete([
          SubjectDto(
            subjectId: '22222222-2222-4222-8222-222222222202',
            courseId: courseBId,
            code: 'MODB',
            title: 'Newest Course B Subject',
            sortOrder: 1,
            createdAt: now,
            updatedAt: now,
          ),
        ]);
        await futureB;

        expect(controller.selectedCourse?.courseId, courseBId);
        expect(controller.subjects.single.code, 'MODB');
        expect(controller.isLoadingSubjects, isFalse);

        // Slow Course A finishes late and must not overwrite Course B
        subjectsA.complete([
          SubjectDto(
            subjectId: '22222222-2222-4222-8222-222222222101',
            courseId: courseAId,
            code: 'MODA',
            title: 'Stale Course A Subject',
            sortOrder: 1,
            createdAt: now,
            updatedAt: now,
          ),
        ]);
        await futureA;

        expect(controller.selectedCourse?.courseId, courseBId);
        expect(controller.subjects.single.code, 'MODB');

        // Closing the dialog mid-request discards late failures
        final lateSubjects = Completer<List<SubjectDto>>();
        fakeClient.handlers['course.getCourseSubjects'] = (_) =>
            lateSubjects.future;
        final clearedFuture = controller.loadSubjects(courseA);
        controller.clearSubjects();
        lateSubjects.completeError(
          CourseException(
            reason: CourseErrorReason.notFound,
            message: 'Stale subjects error',
          ),
        );
        await clearedFuture;

        expect(controller.selectedCourse, isNull);
        expect(controller.subjects, isEmpty);
        expect(controller.subjectsError, isNull);
        expect(controller.isLoadingSubjects, isFalse);
      },
    );
  });
}

class _SwitchableUserAuthGateway extends FakeAuthGateway {
  _SwitchableUserAuthGateway();

  String activeUserKey = 'user-a';
  String activeAuthUserId = '01944c9b-2c45-7000-8000-0000000000a1';

  void configureUser({
    required String userKey,
    required String authUserId,
    required AppRole role,
  }) {
    activeUserKey = userKey;
    activeAuthUserId = authUserId;
    verifiedRole = role;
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
