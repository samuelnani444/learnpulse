import 'dart:async';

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
import 'package:learnpulse/features/assessments/data/repositories/mock_assessments_repository.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/recovery/data/repositories/mock_recovery_repository.dart';
import 'package:learnpulse/features/recovery/data/repositories/serverpod_recovery_repository.dart';
import 'package:learnpulse/features/recovery/domain/models/recovery_models.dart';
import 'package:learnpulse/features/recovery/domain/repositories/recovery_repository.dart';
import 'package:learnpulse/features/recovery/presentation/controllers/student_recovery_controller.dart';
import 'package:learnpulse/features/recovery/presentation/controllers/teacher_recovery_controller.dart';
import 'package:learnpulse/features/recovery/presentation/screens/student_recovery_screen.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;

import 'helpers/fake_auth_gateway.dart';

class _ConfigurableRecoveryRepository implements RecoveryRepository {
  _ConfigurableRecoveryRepository({this.shouldFail = false})
    : _delegate = MockRecoveryRepository(simulatedLatency: Duration.zero);

  bool shouldFail;
  bool returnEmpty = false;
  Completer<void>? pendingLoad;
  final MockRecoveryRepository _delegate;

  @override
  Future<StudentRecoveryPlanSnapshot> getStudentPlan({
    String? courseId,
    RecoveryTaskStatus? statusFilter,
  }) async {
    if (pendingLoad != null && !pendingLoad!.isCompleted) {
      await pendingLoad!.future;
    }
    if (shouldFail) {
      throw StateError('Simulated recovery load failure');
    }
    if (returnEmpty) {
      return const StudentRecoveryPlanSnapshot(
        planId: 'empty',
        studentId: 'stu-104',
        studentName: 'Maya Lin',
        lifecycle: RecoveryPlanLifecycle.completed,
        dailyMinutesBudget: 30,
        prerequisiteNodes: [],
        tasks: [],
        courses: [],
        isDevelopmentFixture: true,
        notice: 'Empty development fixture state.',
      );
    }
    return _delegate.getStudentPlan(
      courseId: courseId,
      statusFilter: statusFilter,
    );
  }

  @override
  Future<StudentRecoveryPlanSnapshot> updateDailyBudget(int dailyMinutes) =>
      _delegate.updateDailyBudget(dailyMinutes);

  @override
  Future<StudentRecoveryPlanSnapshot> updateTaskStatus({
    required String taskId,
    required RecoveryTaskStatus status,
  }) => _delegate.updateTaskStatus(taskId: taskId, status: status);

  @override
  Future<TeacherRecoverySnapshot> getTeacherRecoveryPlans({
    String? courseId,
    TeacherRecoveryFilter filter = TeacherRecoveryFilter.all,
    String? query,
  }) async {
    if (shouldFail) {
      throw StateError('Simulated teacher recovery failure');
    }
    return _delegate.getTeacherRecoveryPlans(
      courseId: courseId,
      filter: filter,
      query: query,
    );
  }

  @override
  Future<TeacherStudentRecoverySummary> getTeacherStudentPlanDetail(
    String planId,
  ) => _delegate.getTeacherStudentPlanDetail(planId);

  @override
  Future<TeacherStudentRecoverySummary> toggleTaskPin({
    required String planId,
    required String taskId,
    required bool pinned,
  }) => _delegate.toggleTaskPin(planId: planId, taskId: taskId, pinned: pinned);

  @override
  Future<TeacherStudentRecoverySummary> assignInterventionTask(
    AssignRecoveryTaskRequest request,
  ) => _delegate.assignInterventionTask(request);

  @override
  Future<TeacherStudentRecoverySummary> saveTeacherGuidanceNote({
    required String planId,
    required String guidanceNote,
  }) => _delegate.saveTeacherGuidanceNote(
    planId: planId,
    guidanceNote: guidanceNote,
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('RecoveryEngine & MockRecoveryRepository', () {
    test(
      'detects dependency cycles and sorts acyclic prerequisites topologically',
      () {
        const cyclic = [
          PrerequisiteConceptNode(
            conceptId: 'a',
            courseId: 'math-210',
            courseCode: 'MATH 210',
            title: 'Concept A',
            masteryPercent: 40,
            confidencePercent: 60,
            band: MasteryBand.developing,
            prerequisiteIds: ['b'],
            dependentConceptIds: ['b'],
            topologicalOrder: 1,
            isRootBlocker: false,
            rationale: 'Cycle test',
          ),
          PrerequisiteConceptNode(
            conceptId: 'b',
            courseId: 'math-210',
            courseCode: 'MATH 210',
            title: 'Concept B',
            masteryPercent: 50,
            confidencePercent: 60,
            band: MasteryBand.developing,
            prerequisiteIds: ['a'],
            dependentConceptIds: ['a'],
            topologicalOrder: 2,
            isRootBlocker: false,
            rationale: 'Cycle test',
          ),
        ];
        expect(RecoveryEngine.hasPrerequisiteCycle(cyclic), isTrue);
        expect(
          () => RecoveryEngine.topologicalSort(cyclic),
          throwsStateError,
        );

        const acyclic = [
          PrerequisiteConceptNode(
            conceptId: 'leaf',
            courseId: 'math-210',
            courseCode: 'MATH 210',
            title: 'Dependent Concept',
            masteryPercent: 25,
            confidencePercent: 70,
            band: MasteryBand.critical,
            prerequisiteIds: ['root'],
            dependentConceptIds: [],
            topologicalOrder: 0,
            isRootBlocker: false,
            rationale: 'Depends on root',
          ),
          PrerequisiteConceptNode(
            conceptId: 'root',
            courseId: 'math-210',
            courseCode: 'MATH 210',
            title: 'Root Concept',
            masteryPercent: 55,
            confidencePercent: 70,
            band: MasteryBand.developing,
            prerequisiteIds: [],
            dependentConceptIds: ['leaf'],
            topologicalOrder: 0,
            isRootBlocker: true,
            rationale: 'Root prerequisite',
          ),
        ];
        expect(RecoveryEngine.hasPrerequisiteCycle(acyclic), isFalse);
        final sorted = RecoveryEngine.topologicalSort(acyclic);
        expect(sorted.map((n) => n.conceptId).toList(), ['root', 'leaf']);
        expect(sorted.first.isRootBlocker, isTrue);
        expect(sorted.first.topologicalOrder, 1);
      },
    );

    test(
      'daily study budget dynamically re-allocates task day offsets and reflects read-only assessment signals',
      () async {
        final assessmentsRepo = MockAssessmentsRepository(
          simulatedLatency: Duration.zero,
        );
        // Submit an intentionally low score attempt in read-only assessments repo
        await assessmentsRepo.submitAttempt(
          assessmentId: 'asm-cs204-dp-quiz',
          answers: const {'q-dp-1': '0', 'q-dp-2': '1', 'q-dp-3': 'wrong'},
        );

        final recoveryRepo = MockRecoveryRepository(
          assessmentsRepository: assessmentsRepo,
          simulatedLatency: Duration.zero,
        );

        final tightBudgetPlan = await recoveryRepo.updateDailyBudget(15);
        final activeTight = tightBudgetPlan.tasks
            .where((t) => !t.isDone)
            .toList();
        expect(activeTight.any((t) => t.dayOffset >= 2), isTrue);
        expect(
          tightBudgetPlan.tasks.any(
            (t) =>
                t.taskId == 'rec-asm-asm-cs204-dp-quiz' &&
                t.title.contains('Dynamic Programming & Memoization Quiz'),
          ),
          isTrue,
        );

        final generousPlan = await recoveryRepo.updateDailyBudget(60);
        final day0CountGenerous = generousPlan.tasks
            .where((t) => !t.isDone && t.dayOffset == 0)
            .length;
        expect(day0CountGenerous, greaterThan(1));
      },
    );

    test('ServerpodRecoveryRepository throws UnimplementedError cleanly', () {
      final repo = ServerpodRecoveryRepository(
        Client('http://localhost:8080/'),
      );
      expect(() => repo.getStudentPlan(), throwsUnimplementedError);
      expect(() => repo.updateDailyBudget(30), throwsUnimplementedError);
      expect(
        () => repo.getTeacherRecoveryPlans(),
        throwsUnimplementedError,
      );
      expect(
        () => repo.saveTeacherGuidanceNote(
          planId: 'p1',
          guidanceNote: 'note',
        ),
        throwsUnimplementedError,
      );
    });
  });

  group('StudentRecoveryScreen & TeacherRecoveryScreen workflows', () {
    testWidgets(
      'student updates task status & study budget, views task details, and navigates to Materials & Assessments',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 1000);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final navigatedRoutes = <AppRoute>[];
        final controller = StudentRecoveryController(
          repository: MockRecoveryRepository(simulatedLatency: Duration.zero),
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: StudentRecoveryScreen(
                controller: controller,
                onNavigate: navigatedRoutes.add,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Learning Recovery & Study Plan'), findsOneWidget);
        expect(find.text('Prerequisite Recovery Sequence'), findsOneWidget);
        expect(find.text('20%'), findsOneWidget); // 1 of 5 initial tasks done

        // Mark next pending task complete and verify completion percentage rises to 40%
        await tester.ensureVisible(find.text('Mark Complete').first);
        await tester.tap(find.text('Mark Complete').first);
        await tester.pumpAndSettle();
        expect(find.text('40%'), findsOneWidget);

        // Change daily study budget chip from 30 min/day to 45 min/day
        await tester.ensureVisible(find.text('45 min/day'));
        await tester.tap(find.text('45 min/day'));
        await tester.pumpAndSettle();
        expect(find.text('45 min'), findsOneWidget);

        // Open Details modal and test navigation shortcuts to Materials & Assessments
        await tester.ensureVisible(find.text('Details').first);
        await tester.tap(find.text('Details').first);
        await tester.pumpAndSettle();
        expect(find.text('Open Materials'), findsOneWidget);
        await tester.tap(find.text('Open Materials'));
        await tester.pumpAndSettle();
        expect(navigatedRoutes, [AppRoute.studentMaterials]);

        await tester.ensureVisible(find.text('Quiz').first);
        await tester.tap(find.text('Quiz').first);
        await tester.pumpAndSettle();
        expect(navigatedRoutes, [
          AppRoute.studentMaterials,
          AppRoute.studentAssessments,
        ]);
      },
    );

    testWidgets(
      'teacher monitoring assigns task & guidance note that reflect in shared Student Recovery workspace and 5-tab mobile nav works cleanly',
      (tester) async {
        final router = AppRouter(initialRoute: AppRoute.teacherRecovery);
        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(
            role: AppRole.teacher,
          ),
          verifiedRole: AppRole.teacher,
        );
        final authController = AuthController(gateway: gateway);
        final sharedRecoveryRepo = MockRecoveryRepository(
          simulatedLatency: Duration.zero,
        );
        final studentController = StudentRecoveryController(
          repository: sharedRecoveryRepo,
        );
        final teacherController = TeacherRecoveryController(
          repository: sharedRecoveryRepo,
        );
        final themeController = ThemeController();

        addTearDown(() {
          router.dispose();
          authController.dispose();
          gateway.dispose();
          studentController.dispose();
          teacherController.dispose();
          themeController.dispose();
        });

        // Start at 390x844 mobile width to verify 5-destination Teacher NavigationBar
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            router: router,
            themeController: themeController,
            authController: authController,
            studentRecoveryController: studentController,
            teacherRecoveryController: teacherController,
            studentDashboardRepository: MockStudentDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        // Confirm all 5 teacher destinations fit on 390px mobile NavigationBar with zero overflow
        expect(
          find.text('Recovery Monitoring & Interventions'),
          findsOneWidget,
        );
        expect(find.byType(NavigationBar), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Switch to desktop size for ergonomic dialog interaction
        tester.view.physicalSize = const Size(1440, 1000);
        await tester.pumpAndSettle();

        // Assign custom intervention task for Maya Lin (selected first)
        await tester.ensureVisible(find.text('Assign Task'));
        await tester.tap(find.text('Assign Task'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextField, 'Intervention Task Title'),
          '1-on-1 Determinant Practice Drill',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(FilledButton, 'Assign Task'),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('1-on-1 Determinant Practice Drill'),
          findsOneWidget,
        );

        // Save instructor guidance note
        await tester.ensureVisible(find.text('Edit Note'));
        await tester.tap(find.text('Edit Note'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.widgetWithText(TextField, 'Instructor Guidance Note'),
          'Complete the pinned drill before Friday lab.',
        );
        await tester.tap(find.widgetWithText(FilledButton, 'Save Note'));
        await tester.pumpAndSettle();

        // Switch to verified Student session and verify shared intervention & note appear
        gateway.verifiedRole = AppRole.student;
        await authController.refreshCurrentUserState();
        await tester.pumpAndSettle();
        router.goTo(AppRoute.studentRecovery);
        await tester.pumpAndSettle();
        expect(
          find.text('1-on-1 Determinant Practice Drill'),
          findsOneWidget,
        );
        expect(
          find.text('Complete the pinned drill before Friday lab.'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        // Check dark theme + tablet (900x1024) responsiveness
        tester.view.physicalSize = const Size(900, 1024);
        themeController.setThemeMode(ThemeMode.dark);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('handles loading, empty, and error/retry states safely', (
      tester,
    ) async {
      final repo = _ConfigurableRecoveryRepository(shouldFail: true);
      repo.pendingLoad = Completer<void>();
      final controller = StudentRecoveryController(repository: repo);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: StudentRecoveryScreen(
              controller: controller,
              onNavigate: (_) {},
            ),
          ),
        ),
      );
      await tester.pump();
      expect(
        find.text('Loading prerequisite gaps and personalized study plan...'),
        findsOneWidget,
      );

      repo.pendingLoad!.complete();
      await tester.pumpAndSettle();
      expect(find.text('Unable to load recovery plan'), findsOneWidget);

      repo.shouldFail = false;
      repo.returnEmpty = true;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('No active recovery plan needed'), findsOneWidget);
    });
  });
}
