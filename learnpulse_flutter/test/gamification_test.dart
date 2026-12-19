// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/gamification/data/repositories/local_gamification_repository.dart';
import 'package:learnpulse/features/gamification/domain/models/gamification_event.dart';
import 'package:learnpulse/features/gamification/domain/models/level_info.dart';
import 'package:learnpulse/features/gamification/presentation/controllers/gamification_controller.dart';
import 'package:learnpulse/features/gamification/presentation/screens/gamification_screen.dart';
import 'package:learnpulse/features/gamification/presentation/widgets/student_gamification_section.dart';
import 'package:learnpulse/features/student_dashboard/data/fixtures/mock_student_dashboard_fixtures.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/student_dashboard/domain/models/student_dashboard_data.dart';
import 'package:learnpulse/features/student_dashboard/presentation/controllers/student_dashboard_controller.dart';
import 'package:learnpulse/features/student_dashboard/presentation/screens/student_dashboard_screen.dart';

import 'helpers/fake_auth_gateway.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  group('LevelInfo', () {
    test('calculates level thresholds and progress accurately', () {
      final level1 = LevelInfo.fromXp(0);
      expect(level1.level, 1);
      expect(level1.xpRemainingToNextLevel, 100);
      expect(level1.progress, 0.0);

      final level1Half = LevelInfo.fromXp(50);
      expect(level1Half.level, 1);
      expect(level1Half.progress, closeTo(0.5, 0.001));

      final level2 = LevelInfo.fromXp(100);
      expect(level2.level, 2);
      expect(level2.levelStartXp, 100);
      expect(level2.nextLevelXp, 300);
      expect(level2.xpRemainingToNextLevel, 200);

      final level3 = LevelInfo.fromXp(350);
      expect(level3.level, 3);
      expect(level3.xpIntoLevel, 50);
    });
  });

  group('LocalGamificationRepository', () {
    test('awards XP and prevents duplicate rewards for the same eventId', () async {
      final storage = InMemoryGamificationStorage();
      final repo = LocalGamificationRepository(
        storage: storage,
        seedWithDemoData: false,
      );

      final event = GamificationEvent(
        eventId: 'activity_1',
        type: GamificationActivityType.learningActivity,
        title: 'Reviewed Linear Algebra',
        occurredAt: DateTime(2026, 12, 20, 10, 0),
      );

      final afterFirst = await repo.recordActivity(event);
      expect(afterFirst.totalXp, 25);
      expect(afterFirst.completedActivitiesCount, 1);

      final afterDuplicate = await repo.recordActivity(event);
      expect(afterDuplicate.totalXp, 25);
      expect(afterDuplicate.completedActivitiesCount, 1);
    });

    test('tracks daily streaks, prevents same-day increment, and resets on missed day', () async {
      final storage = InMemoryGamificationStorage();
      final repo = LocalGamificationRepository(
        storage: storage,
        seedWithDemoData: false,
      );

      // Day 1
      var profile = await repo.recordActivity(
        GamificationEvent(
          eventId: 'd1_a',
          type: GamificationActivityType.learningActivity,
          title: 'Day 1 A',
          occurredAt: DateTime(2026, 12, 10, 9, 0),
        ),
      );
      expect(profile.currentStreakDays, 1);

      // Same day: no streak increment
      profile = await repo.recordActivity(
        GamificationEvent(
          eventId: 'd1_b',
          type: GamificationActivityType.learningActivity,
          title: 'Day 1 B',
          occurredAt: DateTime(2026, 12, 10, 18, 0),
        ),
      );
      expect(profile.currentStreakDays, 1);

      // Consecutive Day 2
      profile = await repo.recordActivity(
        GamificationEvent(
          eventId: 'd2',
          type: GamificationActivityType.learningActivity,
          title: 'Day 2',
          occurredAt: DateTime(2026, 12, 11, 10, 0),
        ),
      );
      expect(profile.currentStreakDays, 2);

      // Consecutive Day 3 -> unlocks 3-Day Streak badge
      profile = await repo.recordActivity(
        GamificationEvent(
          eventId: 'd3',
          type: GamificationActivityType.learningActivity,
          title: 'Day 3',
          occurredAt: DateTime(2026, 12, 12, 10, 0),
        ),
      );
      expect(profile.currentStreakDays, 3);
      expect(
        profile.achievements.firstWhere((a) => a.id == 'streak_3').isUnlocked,
        isTrue,
      );

      // Missed Day 4, active on Day 5 -> resets to 1, longest stays 3
      profile = await repo.recordActivity(
        GamificationEvent(
          eventId: 'd5',
          type: GamificationActivityType.learningActivity,
          title: 'Day 5',
          occurredAt: DateTime(2026, 12, 14, 10, 0),
        ),
      );
      expect(profile.currentStreakDays, 1);
      expect(profile.longestStreakDays, 3);
    });

    test('unlocks assessment, 10-activity, and 500 XP badges and persists state', () async {
      final storage = InMemoryGamificationStorage();
      final repo = LocalGamificationRepository(
        storage: storage,
        seedWithDemoData: false,
      );

      await repo.recordActivity(
        GamificationEvent(
          eventId: 'assess_1',
          type: GamificationActivityType.assessmentCompleted,
          title: 'Quiz 1',
          occurredAt: DateTime(2026, 12, 1, 10, 0),
        ),
      );

      for (var i = 0; i < 9; i++) {
        await repo.recordActivity(
          GamificationEvent(
            eventId: 'act_$i',
            type: GamificationActivityType.learningActivity,
            title: 'Activity $i',
            occurredAt: DateTime(2026, 12, 2 + i, 10, 0),
            xpOverride: 50,
          ),
        );
      }

      // Reload from a fresh repository instance using the same storage
      final reloadedRepo = LocalGamificationRepository(
        storage: storage,
        seedWithDemoData: false,
      );
      final persisted = await reloadedRepo.getProfile();

      expect(persisted.totalXp, 500);
      expect(persisted.completedActivitiesCount, 10);
      expect(
        persisted.achievements
            .firstWhere((a) => a.id == 'first_assessment')
            .isUnlocked,
        isTrue,
      );
      expect(
        persisted.achievements
            .firstWhere((a) => a.id == 'activities_10')
            .isUnlocked,
        isTrue,
      );
      expect(
        persisted.achievements.firstWhere((a) => a.id == 'xp_500').isUnlocked,
        isTrue,
      );
    });
  });

  group('Gamification UI', () {
    testWidgets('renders dashboard section and dedicated screen', (tester) async {
      final controller = GamificationController(
        repository: LocalGamificationRepository(
          storage: InMemoryGamificationStorage(),
          seedWithDemoData: true,
        ),
      );
      await controller.load();

      var openedDetails = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StudentGamificationSection(
              controller: controller,
              onOpenDetails: () => openedDetails = true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Learning Momentum & Rewards'), findsOneWidget);
      expect(find.text('Prototype / Local Demo'), findsOneWidget);
      expect(find.text('View Gamification'), findsOneWidget);
      expect(find.textContaining('XP'), findsWidgets);
      expect(find.textContaining('streak'), findsOneWidget);
      expect(find.textContaining('badges'), findsOneWidget);
      expect(find.textContaining('challenges'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('view_gamification_button')));
      expect(openedDetails, isTrue);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: GamificationScreen(controller: controller),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Weekly Challenges'), findsOneWidget);
      expect(find.text('First Learning Activity'), findsOneWidget);
    });

    testWidgets(
      'navigates from StudentDashboardScreen to GamificationScreen and back on desktop and mobile',
      (tester) async {
        for (final viewportSize in const [
          Size(1440, 900),
          Size(375, 812),
        ]) {
          tester.view.physicalSize = viewportSize;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.reset);

          final dashboardController = StudentDashboardController(
            repository: MockStudentDashboardRepository(),
          );
          final gamificationController = GamificationController(
            repository: LocalGamificationRepository(
              storage: InMemoryGamificationStorage(),
              seedWithDemoData: true,
            ),
          );
          addTearDown(() {
            dashboardController.dispose();
            gamificationController.dispose();
          });

          await tester.pumpWidget(
            MaterialApp(
              theme: AppTheme.light(),
              home: Scaffold(
                body: StudentDashboardScreen(
                  controller: dashboardController,
                  gamificationController: gamificationController,
                  onNavigate: (_) {},
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final section = find.byKey(
            const ValueKey('student_gamification_section'),
          );
          expect(section, findsOneWidget);

          final viewButton = find.byKey(
            const ValueKey('view_gamification_button'),
          );
          await tester.ensureVisible(viewButton);
          await tester.tap(viewButton);
          await tester.pumpAndSettle();

          expect(find.byType(GamificationScreen), findsOneWidget);
          expect(find.text('Learning Momentum & Badges'), findsOneWidget);
          expect(find.text('Weekly Challenges'), findsOneWidget);
          expect(find.textContaining('Total XP'), findsOneWidget);

          await tester.tap(
            find.byKey(const ValueKey('gamification_back_button')),
          );
          await tester.pumpAndSettle();

          expect(find.byType(GamificationScreen), findsNothing);
          expect(find.byType(StudentDashboardScreen), findsOneWidget);
        }
      },
    );

    testWidgets(
      'displays Gamification on StudentDashboardScreen even when dashboard has zero courses',
      (tester) async {
        final emptyRepo = _EmptyStudentDashboardRepository();
        final dashboardController = StudentDashboardController(
          repository: emptyRepo,
        );
        final gamificationController = GamificationController(
          repository: LocalGamificationRepository(
            storage: InMemoryGamificationStorage(),
            seedWithDemoData: true,
          ),
        );
        addTearDown(() {
          dashboardController.dispose();
          gamificationController.dispose();
        });

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: StudentDashboardScreen(
                controller: dashboardController,
                gamificationController: gamificationController,
                onNavigate: (_) {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey('student_gamification_section')),
          findsOneWidget,
        );
        expect(find.text('View Gamification'), findsOneWidget);
      },
    );

    testWidgets(
      'shows Gamification in normal authenticated student experience (not demo mode) and navigates cleanly',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
          sessionInitiallyValid: true,
        );
        final authController = AuthController(gateway: gateway);
        addTearDown(() {
          authController.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            studentDashboardRepository: MockStudentDashboardRepository(),
            allowDemoPreview: false,
          ),
        );
        await tester.pumpAndSettle();
        await tester.pump(const Duration(milliseconds: 600));
        await tester.pumpAndSettle();

        final viewButton = find.byKey(
          const ValueKey('view_gamification_button'),
        );
        expect(viewButton, findsOneWidget);

        await tester.ensureVisible(viewButton);
        await tester.tap(viewButton);
        await tester.pumpAndSettle();

        expect(find.byType(GamificationScreen), findsOneWidget);
        expect(find.text('Weekly Challenges'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('gamification_back_button')));
        await tester.pumpAndSettle();

        expect(find.byType(GamificationScreen), findsNothing);
        expect(
          find.byKey(const ValueKey('student_gamification_section')),
          findsOneWidget,
        );
      },
    );
  });
}

class _EmptyStudentDashboardRepository extends MockStudentDashboardRepository {
  @override
  Future<StudentDashboardData> getDashboard() async {
    final base = MockStudentDashboardFixtures.buildDashboard();
    return StudentDashboardData(
      profile: base.profile,
      overview: base.overview,
      enrolledCourses: const [],
      upcomingAssessments: const [],
      recentActivities: const [],
      weakConcepts: const [],
      recommendations: const [],
      progressTrends: const [],
      isDevelopmentFixture: false,
    );
  }
}
