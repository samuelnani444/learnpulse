import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_route.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/assessments/data/repositories/mock_assessments_repository.dart';
import 'package:learnpulse/features/assessments/data/repositories/serverpod_assessments_repository.dart';
import 'package:learnpulse/features/assessments/domain/models/assessment_models.dart';
import 'package:learnpulse/features/assessments/domain/repositories/assessments_repository.dart';
import 'package:learnpulse/features/assessments/presentation/controllers/student_assessments_controller.dart';
import 'package:learnpulse/features/assessments/presentation/controllers/teacher_assessments_controller.dart';
import 'package:learnpulse/features/assessments/presentation/screens/student_assessments_screen.dart';
import 'package:learnpulse/features/assessments/presentation/screens/teacher_assessments_screen.dart';
import 'package:learnpulse_client/learnpulse_client.dart' hide AssessmentStatus;
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';

import 'helpers/fake_auth_gateway.dart';

class _ConfigurableAssessmentsRepository implements AssessmentsRepository {
  _ConfigurableAssessmentsRepository({this.shouldFail = false})
    : _delegate = MockAssessmentsRepository(simulatedLatency: Duration.zero);

  bool shouldFail;
  bool returnEmpty = false;
  Completer<void>? pendingLoad;
  final MockAssessmentsRepository _delegate;

  @override
  Future<TeacherAssessmentsSnapshot> getTeacherAssessments({
    String? courseId,
    AssessmentStatus? status,
    String? query,
  }) async {
    if (pendingLoad != null && !pendingLoad!.isCompleted) {
      await pendingLoad!.future;
    }
    if (shouldFail) {
      throw StateError('Simulated teacher assessments load failure');
    }
    if (returnEmpty) {
      return const TeacherAssessmentsSnapshot(
        assessments: [],
        courses: [
          AssessmentCourseOption(
            courseId: 'cs-204',
            code: 'CS 204',
            title: 'Data Structures & Algorithms',
            subject: 'Computer Science',
          ),
        ],
        metrics: TeacherAssessmentsMetrics(
          totalAssessments: 0,
          publishedAssessments: 0,
          draftAssessments: 0,
          completedAssessments: 0,
        ),
        isDevelopmentFixture: true,
        notice: 'Empty development fixture state.',
      );
    }
    return _delegate.getTeacherAssessments(
      courseId: courseId,
      status: status,
      query: query,
    );
  }

  @override
  Future<AssessmentDefinition> saveAssessment(
    AssessmentDefinition assessment,
  ) => _delegate.saveAssessment(assessment);

  @override
  Future<AssessmentDefinition> setPublishState({
    required String assessmentId,
    required bool publish,
  }) => _delegate.setPublishState(
    assessmentId: assessmentId,
    publish: publish,
  );

  @override
  Future<void> deleteAssessment(String assessmentId) =>
      _delegate.deleteAssessment(assessmentId);

  @override
  Future<StudentAssessmentsSnapshot> getStudentAssessments({
    String? courseId,
    StudentAssessmentBucket? bucket,
    String? query,
  }) async {
    if (shouldFail) {
      throw StateError('Simulated student assessments load failure');
    }
    if (returnEmpty) {
      return const StudentAssessmentsSnapshot(
        assessments: [],
        history: [],
        courses: [],
        isDevelopmentFixture: true,
        notice: 'Empty student assessments fixture.',
      );
    }
    return _delegate.getStudentAssessments(
      courseId: courseId,
      bucket: bucket,
      query: query,
    );
  }

  @override
  Future<StudentAssessmentSession> startAttempt(String assessmentId) =>
      _delegate.startAttempt(assessmentId);

  @override
  Future<AssessmentAttemptResult> submitAttempt({
    required String assessmentId,
    required Map<String, String> answers,
  }) => _delegate.submitAttempt(
    assessmentId: assessmentId,
    answers: answers,
  );

  @override
  Future<AssessmentAttemptResult> getAttemptReview(String attemptId) =>
      _delegate.getAttemptReview(attemptId);
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('MockAssessmentsRepository & ServerpodAssessmentsRepository', () {
    test(
      'simulated attempt omits answer keys and scores submitted answers locally',
      () async {
        final repo = MockAssessmentsRepository(simulatedLatency: Duration.zero);
        final list = await repo.getStudentAssessments(
          bucket: StudentAssessmentBucket.available,
        );
        expect(list.assessments, isNotEmpty);

        final session = await repo.startAttempt(
          list.assessments.first.assessmentId,
        );
        expect(session.questions.length, 3);
        // Safe StudentQuestionItem exposes no answer keys before submission.
        expect(session.questions.first, isA<StudentQuestionItem>());

        final result = await repo.submitAttempt(
          assessmentId: session.assessment.assessmentId,
          answers: {
            'q-dp-1': '1',
            'q-dp-2': '0',
            'q-dp-3': 'O(N*W)',
          },
        );
        expect(result.isSimulatedGrading, isTrue);
        expect(result.scoreEarned, 15);
        expect(result.percentage, 100);
        expect(result.feedback.every((f) => f.isCorrect), isTrue);
      },
    );

    test(
      'ServerpodAssessmentsRepository throws UnimplementedError cleanly',
      () {
        final repo = ServerpodAssessmentsRepository(
          Client('http://localhost:8080/'),
        );
        expect(() => repo.getTeacherAssessments(), throwsUnimplementedError);
        expect(() => repo.getStudentAssessments(), throwsUnimplementedError);
        expect(() => repo.startAttempt('asm-1'), throwsUnimplementedError);
        expect(
          () => repo.submitAttempt(assessmentId: 'asm-1', answers: const {}),
          throwsUnimplementedError,
        );
      },
    );
  });

  group('TeacherAssessmentsScreen workflows', () {
    testWidgets(
      'supports dashboard KPIs, create assessment, add/edit questions, preview, save draft, publish/unpublish, edit, and delete',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 1100);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final controller = TeacherAssessmentsController(
          repository: MockAssessmentsRepository(
            simulatedLatency: Duration.zero,
          ),
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: TeacherAssessmentsScreen(controller: controller),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // 1. Open assessment dashboard & verify KPIs and existing fixtures
        expect(find.text('Assessments & Quiz Management'), findsOneWidget);
        expect(find.text('Total Assessments'), findsOneWidget);
        expect(find.text('Published'), findsWidgets);
        expect(find.text('Drafts'), findsOneWidget);
        expect(
          find.text('Dynamic Programming & Memoization Quiz'),
          findsOneWidget,
        );

        // 2. Create assessment
        await tester.tap(find.text('Create Assessment'));
        await tester.pumpAndSettle();
        expect(find.text('Create New Assessment'), findsOneWidget);

        await tester.enterText(
          find.widgetWithText(TextField, 'Assessment Title'),
          'Graph Traversal Diagnostic',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Description'),
          'Checks BFS and DFS edge classification.',
        );

        // 3. Add question & edit question
        await tester.ensureVisible(find.text('Add First Question'));
        await tester.tap(find.text('Add First Question'));
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsOneWidget);

        await tester.enterText(
          find.widgetWithText(TextField, 'Question Prompt'),
          'Which traversal finds shortest paths in unweighted graphs?',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(FilledButton, 'Add Question'),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Which traversal finds shortest paths in unweighted graphs?',
          ),
          findsOneWidget,
        );

        await tester.ensureVisible(find.text('Edit Question'));
        await tester.tap(find.text('Edit Question'));
        await tester.pumpAndSettle();
        expect(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Edit Question'),
          ),
          findsOneWidget,
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Question Prompt'),
          'Which algorithm computes shortest unweighted paths?',
        );
        await tester.tap(find.widgetWithText(FilledButton, 'Save'));
        await tester.pumpAndSettle();
        expect(
          find.text('Which algorithm computes shortest unweighted paths?'),
          findsOneWidget,
        );

        // 4. Preview assessment
        await tester.ensureVisible(find.text('Preview'));
        await tester.tap(find.text('Preview'));
        await tester.pumpAndSettle();
        expect(find.text('Teacher Preview Mode'), findsOneWidget);
        await tester.tap(find.text('Close Preview'));
        await tester.pumpAndSettle();

        // 5. Save as draft
        await tester.ensureVisible(find.text('Save as Draft'));
        await tester.tap(find.text('Save as Draft'));
        await tester.pumpAndSettle();
        expect(find.text('Graph Traversal Diagnostic'), findsOneWidget);
        expect(
          find.textContaining('Saved draft "Graph Traversal Diagnostic"'),
          findsOneWidget,
        );

        // 6. Publish & unpublish
        await tester.ensureVisible(find.text('Publish').first);
        await tester.tap(find.text('Publish').first);
        await tester.pumpAndSettle();
        expect(
          find.textContaining('Published "Graph Traversal Diagnostic"'),
          findsOneWidget,
        );

        await tester.ensureVisible(find.text('Unpublish').first);
        await tester.tap(find.text('Unpublish').first);
        await tester.pumpAndSettle();
        expect(
          find.textContaining(
            'Moved "Graph Traversal Diagnostic" back to Draft',
          ),
          findsOneWidget,
        );

        // 7. Edit existing and delete assessment with confirmation
        await tester.ensureVisible(find.text('Edit').first);
        await tester.tap(find.text('Edit').first);
        await tester.pumpAndSettle();
        expect(find.text('Edit Assessment'), findsOneWidget);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Delete').first);
        await tester.tap(find.text('Delete').first);
        await tester.pumpAndSettle();
        expect(find.text('Delete Assessment?'), findsOneWidget);
        await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
        await tester.pumpAndSettle();
        expect(find.text('Graph Traversal Diagnostic'), findsNothing);
      },
    );

    testWidgets('handles loading, empty, and error/retry states safely', (
      tester,
    ) async {
      final repo = _ConfigurableAssessmentsRepository(shouldFail: true);
      repo.pendingLoad = Completer<void>();
      final controller = TeacherAssessmentsController(repository: repo);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: TeacherAssessmentsScreen(controller: controller),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Loading course assessments...'), findsOneWidget);

      repo.pendingLoad!.complete();
      await tester.pumpAndSettle();
      expect(find.text('Unable to load assessments'), findsOneWidget);

      repo.shouldFail = false;
      repo.returnEmpty = true;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('No assessments created yet'), findsOneWidget);
    });
  });

  group('StudentAssessmentsScreen workflows', () {
    testWidgets(
      'supports viewing available/upcoming/completed/expired assessments, instructions, start, navigation, answering, submission, and results review',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final controller = StudentAssessmentsController(
          repository: MockAssessmentsRepository(
            simulatedLatency: Duration.zero,
          ),
          enableCountdownTimer: false,
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: StudentAssessmentsScreen(controller: controller),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // 1. View available, upcoming, completed, expired buckets & history
        expect(find.text('Student Assessments & Quizzes'), findsOneWidget);
        expect(
          find.text('Dynamic Programming & Memoization Quiz'),
          findsOneWidget,
        );
        expect(
          find.text('Eigenvalues & Diagonalization Timed Quiz'),
          findsOneWidget,
        );
        expect(
          find.text('Assessment History (Simulated Results)'),
          findsOneWidget,
        );

        // 2. Open assessment instructions
        await tester.tap(find.text('Open Instructions & Start').first);
        await tester.pumpAndSettle();
        expect(find.text('Instructions'), findsOneWidget);
        expect(find.text('Start Assessment'), findsOneWidget);

        // 3. Start assessment confirmation
        await tester.tap(find.text('Start Assessment'));
        await tester.pumpAndSettle();
        expect(find.text('Start Assessment?'), findsOneWidget);
        await tester.tap(find.text('Begin Now'));
        await tester.pumpAndSettle();

        // 4. Answer MCQ, navigate Next to True/False, Next to Short Answer
        expect(find.textContaining('Question 1 of 3'), findsOneWidget);
        await tester.tap(
          find.textContaining(
            'Optimal substructure and overlapping subproblems',
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Question 2 of 3'), findsOneWidget);
        await tester.tap(find.text('True'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Question 3 of 3'), findsOneWidget);
        await tester.enterText(find.byType(TextField), 'O(N*W)');
        await tester.pumpAndSettle();

        // Verify Previous navigation
        await tester.tap(find.text('Previous'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Question 2 of 3'), findsOneWidget);

        // 5. Submit with confirmation
        await tester.tap(find.text('Submit Assessment'));
        await tester.pumpAndSettle();
        expect(find.text('Submit Assessment?'), findsOneWidget);
        expect(find.textContaining('3 of 3 questions'), findsOneWidget);
        await tester.tap(find.text('Submit Answers'));
        await tester.pumpAndSettle();

        // 6. View results and answer explanations
        expect(find.text('Simulated Development Grading'), findsOneWidget);
        expect(find.text('15 / 15'), findsOneWidget);
        expect(find.text('100.0%'), findsOneWidget);
        expect(find.text('Attempt Answer Review (3)'), findsOneWidget);
        expect(find.text('Correct'), findsNWidgets(3));

        await tester.tap(find.text('Back to Assessments').first);
        await tester.pumpAndSettle();
        expect(find.text('Student Assessments & Quizzes'), findsOneWidget);
      },
    );

    testWidgets(
      'renders responsively across desktop, tablet, mobile, dark theme, and AppShell routes',
      (tester) async {
        final router = AppRouter(initialRoute: AppRoute.studentAssessments);
        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
          verifiedRole: AppRole.student,
        );
        final authController = AuthController(gateway: gateway);
        final studentController = StudentAssessmentsController(
          repository: MockAssessmentsRepository(
            simulatedLatency: Duration.zero,
          ),
          enableCountdownTimer: false,
        );
        final teacherController = TeacherAssessmentsController(
          repository: MockAssessmentsRepository(
            simulatedLatency: Duration.zero,
          ),
        );

        addTearDown(() {
          router.dispose();
          authController.dispose();
          gateway.dispose();
          studentController.dispose();
          teacherController.dispose();
        });

        for (final size in const [
          Size(1440, 900),
          Size(900, 1024),
          Size(390, 844),
        ]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;

          final themeController = ThemeController(
            initialMode: size.width < 500 ? ThemeMode.dark : ThemeMode.light,
          );
          addTearDown(themeController.dispose);

          gateway.verifiedRole = AppRole.student;
          await authController.refreshCurrentUserState();

          await tester.pumpWidget(
            LearnPulseApp(
              router: router,
              themeController: themeController,
              authController: authController,
              studentAssessmentsController: studentController,
              teacherAssessmentsController: teacherController,
              studentDashboardRepository: MockStudentDashboardRepository(),
              teacherDashboardRepository: MockTeacherDashboardRepository(),
            ),
          );
          await tester.pumpAndSettle();
          router.goTo(AppRoute.studentAssessments);
          await tester.pumpAndSettle();
          expect(find.text('Student Assessments & Quizzes'), findsOneWidget);
          expect(tester.takeException(), isNull);

          gateway.verifiedRole = AppRole.teacher;
          await authController.refreshCurrentUserState();
          await tester.pumpAndSettle();
          router.goTo(AppRoute.teacherAssessments);
          await tester.pumpAndSettle();
          expect(find.text('Assessments & Quiz Management'), findsOneWidget);
          expect(tester.takeException(), isNull);
        }

        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      },
    );
  });
}
