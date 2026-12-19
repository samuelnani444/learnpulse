import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/models/achievement.dart';
import '../../domain/models/gamification_event.dart';
import '../../domain/models/gamification_profile.dart';
import '../../domain/repositories/gamification_repository.dart';
import '../fixtures/gamification_fixtures.dart';

/// Key-value storage abstraction for local gamification persistence.
abstract class GamificationStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  void dispose() {}
}

/// In-memory storage implementation for unit/widget tests.
class InMemoryGamificationStorage implements GamificationStorage {
  final Map<String, String> _store = {};

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  @override
  void dispose() {}
}

/// Persistent storage backed by [FlutterSecureStorage] with in-memory fallback.
class SecureGamificationStorage implements GamificationStorage {
  SecureGamificationStorage({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  final Map<String, String> _fallback = {};
  final Set<Timer> _activeTimers = {};
  bool _disposed = false;

  Future<T?> _runWithTimeout<T>(Future<T?> future, T? fallbackValue) {
    if (_disposed) {
      return Future.value(fallbackValue);
    }
    final completer = Completer<T?>();
    late final Timer timer;
    timer = Timer(const Duration(milliseconds: 500), () {
      _activeTimers.remove(timer);
      if (!completer.isCompleted) {
        completer.complete(fallbackValue);
      }
    });
    _activeTimers.add(timer);

    future.then((value) {
      timer.cancel();
      _activeTimers.remove(timer);
      if (!completer.isCompleted) {
        completer.complete(value);
      }
    }).catchError((Object _) {
      timer.cancel();
      _activeTimers.remove(timer);
      if (!completer.isCompleted) {
        completer.complete(fallbackValue);
      }
    });

    return completer.future;
  }

  @override
  Future<String?> read(String key) {
    return _runWithTimeout(_storage.read(key: key), _fallback[key]);
  }

  @override
  Future<void> write(String key, String value) async {
    _fallback[key] = value;
    await _runWithTimeout<void>(_storage.write(key: key, value: value), null);
  }

  @override
  void dispose() {
    _disposed = true;
    for (final timer in _activeTimers.toList()) {
      timer.cancel();
    }
    _activeTimers.clear();
  }
}

/// Frontend-only [GamificationRepository] with local persistence.
class LocalGamificationRepository implements GamificationRepository {
  LocalGamificationRepository({
    GamificationStorage? storage,
    bool seedWithDemoData = true,
  }) : _storage = storage ?? SecureGamificationStorage(),
       _seedWithDemoData = seedWithDemoData;

  static const String _storageKey = 'learnpulse_gamification_profile_v1';

  final GamificationStorage _storage;
  final bool _seedWithDemoData;
  GamificationProfile? _cachedProfile;

  @override
  Future<GamificationProfile> getProfile() async {
    if (_cachedProfile != null) {
      return _cachedProfile!;
    }

    final raw = await _storage.read(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        _cachedProfile = _fromJson(decoded);
        return _cachedProfile!;
      } catch (_) {
        // Fall back to initial state if stored JSON is corrupted.
      }
    }

    final initial = _seedWithDemoData
        ? GamificationFixtures.initialDemoProfile()
        : GamificationFixtures.emptyProfile();
    _cachedProfile = initial;
    await _persist(initial);
    return initial;
  }

  @override
  Future<GamificationProfile> recordActivity(GamificationEvent event) async {
    final current = await getProfile();

    // Prevent duplicate rewards for the same activity event.
    if (current.awardedEventIds.contains(event.eventId)) {
      return current;
    }

    final xpEarned = event.xpAmount > 0 ? event.xpAmount : 0;
    final nextTotalXp = current.totalXp + xpEarned;
    final nextWeeklyXp = current.weeklyXpEarned + xpEarned;

    final nextActivitiesCount = current.completedActivitiesCount + 1;
    final nextWeeklyActivitiesCount = current.weeklyActivitiesCount + 1;
    final isAssessment =
        event.type == GamificationActivityType.assessmentCompleted;
    final nextAssessmentsCount =
        current.completedAssessmentsCount + (isAssessment ? 1 : 0);
    final nextWeeklyAssessmentsCount =
        current.weeklyAssessmentsCount + (isAssessment ? 1 : 0);

    final eventDay = DateTime(
      event.occurredAt.year,
      event.occurredAt.month,
      event.occurredAt.day,
    );
    final streakResult = _calculateStreak(
      lastActivityDate: current.lastActivityDate,
      currentStreak: current.currentStreakDays,
      longestStreak: current.longestStreakDays,
      activityDay: eventDay,
    );

    final updatedAchievements = _evaluateAchievements(
      existing: current.achievements,
      totalXp: nextTotalXp,
      currentStreak: streakResult.currentStreak,
      longestStreak: streakResult.longestStreak,
      completedActivitiesCount: nextActivitiesCount,
      completedAssessmentsCount: nextAssessmentsCount,
      now: event.occurredAt,
    );

    final updated = GamificationProfile(
      totalXp: nextTotalXp,
      currentStreakDays: streakResult.currentStreak,
      longestStreakDays: streakResult.longestStreak,
      lastActivityDate: streakResult.lastActivityDate,
      completedActivitiesCount: nextActivitiesCount,
      completedAssessmentsCount: nextAssessmentsCount,
      weeklyActivitiesCount: nextWeeklyActivitiesCount,
      weeklyAssessmentsCount: nextWeeklyAssessmentsCount,
      weeklyXpEarned: nextWeeklyXp,
      awardedEventIds: {...current.awardedEventIds, event.eventId},
      achievements: updatedAchievements,
      weeklyChallenges: GamificationFixtures.buildWeeklyChallenges(
        weeklyActivitiesCount: nextWeeklyActivitiesCount,
        weeklyAssessmentsCount: nextWeeklyAssessmentsCount,
        currentStreakDays: streakResult.currentStreak,
        weeklyXpEarned: nextWeeklyXp,
      ),
      isPrototypeDemo: true,
    );

    _cachedProfile = updated;
    await _persist(updated);
    return updated;
  }

  @override
  Future<GamificationProfile> resetDemoData() async {
    final fresh = _seedWithDemoData
        ? GamificationFixtures.initialDemoProfile()
        : GamificationFixtures.emptyProfile();
    _cachedProfile = fresh;
    await _persist(fresh);
    return fresh;
  }

  @override
  void dispose() {
    _storage.dispose();
  }

  ({int currentStreak, int longestStreak, DateTime lastActivityDate})
  _calculateStreak({
    required DateTime? lastActivityDate,
    required int currentStreak,
    required int longestStreak,
    required DateTime activityDay,
  }) {
    if (lastActivityDate == null) {
      return (
        currentStreak: 1,
        longestStreak: max(longestStreak, 1),
        lastActivityDate: activityDay,
      );
    }

    final lastDay = DateTime(
      lastActivityDate.year,
      lastActivityDate.month,
      lastActivityDate.day,
    );
    final dayDiff = activityDay.difference(lastDay).inDays;

    if (dayDiff <= 0) {
      // Same day (or older backdated event): do not increment streak again.
      return (
        currentStreak: currentStreak,
        longestStreak: longestStreak,
        lastActivityDate: lastDay,
      );
    }

    if (dayDiff == 1) {
      final nextStreak = currentStreak + 1;
      return (
        currentStreak: nextStreak,
        longestStreak: max(longestStreak, nextStreak),
        lastActivityDate: activityDay,
      );
    }

    // Missed one or more days: reset streak to 1.
    return (
      currentStreak: 1,
      longestStreak: max(longestStreak, 1),
      lastActivityDate: activityDay,
    );
  }

  List<Achievement> _evaluateAchievements({
    required List<Achievement> existing,
    required int totalXp,
    required int currentStreak,
    required int longestStreak,
    required int completedActivitiesCount,
    required int completedAssessmentsCount,
    required DateTime now,
  }) {
    final effectiveStreak = max(currentStreak, longestStreak);
    return existing.map((badge) {
      if (badge.isUnlocked) return badge;
      final shouldUnlock = switch (badge.id) {
        'first_learning_activity' => completedActivitiesCount >= 1,
        'first_assessment' => completedAssessmentsCount >= 1,
        'streak_3' => effectiveStreak >= 3,
        'streak_7' => effectiveStreak >= 7,
        'activities_10' => completedActivitiesCount >= 10,
        'xp_500' => totalXp >= 500,
        _ => false,
      };
      return shouldUnlock
          ? badge.copyWith(isUnlocked: true, unlockedAt: now)
          : badge;
    }).toList(growable: false);
  }

  Future<void> _persist(GamificationProfile profile) async {
    await _storage.write(_storageKey, jsonEncode(_toJson(profile)));
  }

  Map<String, dynamic> _toJson(GamificationProfile profile) {
    return {
      'totalXp': profile.totalXp,
      'currentStreakDays': profile.currentStreakDays,
      'longestStreakDays': profile.longestStreakDays,
      'lastActivityDate': profile.lastActivityDate?.toIso8601String(),
      'completedActivitiesCount': profile.completedActivitiesCount,
      'completedAssessmentsCount': profile.completedAssessmentsCount,
      'weeklyActivitiesCount': profile.weeklyActivitiesCount,
      'weeklyAssessmentsCount': profile.weeklyAssessmentsCount,
      'weeklyXpEarned': profile.weeklyXpEarned,
      'awardedEventIds': profile.awardedEventIds.toList(),
      'unlockedAchievements': {
        for (final a in profile.achievements.where((a) => a.isUnlocked))
          a.id: a.unlockedAt?.toIso8601String(),
      },
    };
  }

  GamificationProfile _fromJson(Map<String, dynamic> json) {
    final totalXp = json['totalXp'] as int? ?? 0;
    final currentStreakDays = json['currentStreakDays'] as int? ?? 0;
    final longestStreakDays = json['longestStreakDays'] as int? ?? 0;
    final lastDateStr = json['lastActivityDate'] as String?;
    final lastActivityDate =
        lastDateStr != null ? DateTime.tryParse(lastDateStr) : null;
    final completedActivitiesCount =
        json['completedActivitiesCount'] as int? ?? 0;
    final completedAssessmentsCount =
        json['completedAssessmentsCount'] as int? ?? 0;
    final weeklyActivitiesCount = json['weeklyActivitiesCount'] as int? ?? 0;
    final weeklyAssessmentsCount = json['weeklyAssessmentsCount'] as int? ?? 0;
    final weeklyXpEarned = json['weeklyXpEarned'] as int? ?? 0;
    final awardedEventIds =
        (json['awardedEventIds'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toSet();
    final unlockedMap =
        (json['unlockedAchievements'] as Map<String, dynamic>? ?? const {});

    final achievements = GamificationFixtures.baseAchievements().map((badge) {
      if (unlockedMap.containsKey(badge.id)) {
        final dateStr = unlockedMap[badge.id] as String?;
        return badge.copyWith(
          isUnlocked: true,
          unlockedAt: dateStr != null ? DateTime.tryParse(dateStr) : null,
        );
      }
      return badge;
    }).toList(growable: false);

    return GamificationProfile(
      totalXp: totalXp,
      currentStreakDays: currentStreakDays,
      longestStreakDays: longestStreakDays,
      lastActivityDate: lastActivityDate,
      completedActivitiesCount: completedActivitiesCount,
      completedAssessmentsCount: completedAssessmentsCount,
      weeklyActivitiesCount: weeklyActivitiesCount,
      weeklyAssessmentsCount: weeklyAssessmentsCount,
      weeklyXpEarned: weeklyXpEarned,
      awardedEventIds: awardedEventIds,
      achievements: achievements,
      weeklyChallenges: GamificationFixtures.buildWeeklyChallenges(
        weeklyActivitiesCount: weeklyActivitiesCount,
        weeklyAssessmentsCount: weeklyAssessmentsCount,
        currentStreakDays: currentStreakDays,
        weeklyXpEarned: weeklyXpEarned,
      ),
      isPrototypeDemo: true,
    );
  }
}
