// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnpulse/features/gamification/data/repositories/local_gamification_repository.dart';
import 'package:learnpulse/features/gamification/domain/models/gamification_event.dart';
import 'package:learnpulse/features/gamification/domain/models/level_info.dart';
import 'package:learnpulse/features/gamification/presentation/controllers/gamification_controller.dart';
import 'package:learnpulse/features/gamification/presentation/screens/gamification_screen.dart';
import 'package:learnpulse/features/gamification/presentation/widgets/student_gamification_section.dart';

void main() {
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

      expect(find.text('Learning Momentum'), findsOneWidget);
      expect(find.text('Prototype / Local Demo'), findsOneWidget);

      await tester.tap(find.text('View all'));
      expect(openedDetails, isTrue);

      await tester.pumpWidget(
        MaterialApp(
          home: GamificationScreen(controller: controller),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Weekly Challenges'), findsOneWidget);
      expect(find.text('First Learning Activity'), findsOneWidget);
    });
  });
}
