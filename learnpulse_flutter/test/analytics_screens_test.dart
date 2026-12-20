// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/core/routing/app_route.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/presentation/controllers/student_dashboard_controller.dart';
import 'package:learnpulse/features/student_dashboard/presentation/screens/student_analytics_screen.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/presentation/controllers/teacher_dashboard_controller.dart';
import 'package:learnpulse/features/teacher_dashboard/presentation/screens/teacher_analytics_screen.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
    'StudentAnalyticsScreen shows demo label, mastery chart, weak concepts, and navigates to recovery',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final controller = StudentDashboardController(
        repository: MockStudentDashboardRepository(),
      );
      addTearDown(controller.dispose);
      AppRoute? navigatedTo;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: StudentAnalyticsScreen(
              controller: controller,
              onNavigate: (route) => navigatedTo = route,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Progress & Mastery'), findsOneWidget);
      expect(find.text('Offline Demo Data'), findsOneWidget);
      expect(find.text('Mastery Trend'), findsOneWidget);
      expect(find.text('Priority Knowledge Gaps'), findsOneWidget);
      expect(find.text('Course Mastery Breakdown'), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey('student_analytics_open_recovery')),
      );
      await tester.pumpAndSettle();
      expect(navigatedTo, AppRoute.studentRecovery);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'TeacherAnalyticsScreen surfaces at-risk students, bottlenecks, demo label, and navigates to recovery interventions',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final controller = TeacherDashboardController(
        repository: MockTeacherDashboardRepository(),
      );
      addTearDown(controller.dispose);
      AppRoute? navigatedTo;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: TeacherAnalyticsScreen(
              controller: controller,
              onNavigate: (route) => navigatedTo = route,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Class Analytics & Early Warnings'), findsOneWidget);
      expect(find.text('Offline Demo Data'), findsOneWidget);
      expect(find.text('Early-Warning Watchlist'), findsOneWidget);
      expect(find.text('Concept Bottlenecks'), findsWidgets);
      expect(find.text('Cohort Mastery Trend'), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey('teacher_analytics_open_recovery')),
      );
      await tester.pumpAndSettle();
      expect(navigatedTo, AppRoute.teacherRecovery);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'both analytics screens render cleanly on mobile dark theme without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final studentController = StudentDashboardController(
        repository: MockStudentDashboardRepository(),
      );
      final teacherController = TeacherDashboardController(
        repository: MockTeacherDashboardRepository(),
      );
      addTearDown(() {
        studentController.dispose();
        teacherController.dispose();
      });

      await tester.pumpWidget(
        MaterialApp(
          themeMode: ThemeMode.dark,
          darkTheme: AppTheme.dark(),
          home: Scaffold(
            body: StudentAnalyticsScreen(
              controller: studentController,
              onNavigate: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        MaterialApp(
          themeMode: ThemeMode.dark,
          darkTheme: AppTheme.dark(),
          home: Scaffold(
            body: TeacherAnalyticsScreen(
              controller: teacherController,
              onNavigate: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
}
