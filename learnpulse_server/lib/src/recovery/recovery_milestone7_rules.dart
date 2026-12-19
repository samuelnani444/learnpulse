import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Pure Dart representation of recovery activity status matching generated
/// `RecoveryActivityStatus` so validation rules stay independent of codegen.
enum RecoveryTaskLifecycleStatus { pending, inProgress, completed, skipped }

/// Canonical semantic fields defining exact identity for preservation keys and
/// duplicate-intervention prevention.
class ActivitySemanticIdentity {
  final String conceptId;
  final String activityType;
  final String? relatedDocumentId;
  final String? relatedDocumentChunkId;
  final String? relatedAssessmentId;
  final String title;

  const ActivitySemanticIdentity({
    required this.conceptId,
    required this.activityType,
    this.relatedDocumentId,
    this.relatedDocumentChunkId,
    this.relatedAssessmentId,
    required this.title,
  });

  String get normalizedTitle => RecoveryMilestone7Rules.normalizeTitle(title);

  /// Strict field-by-field semantic equality (never relies on hash alone).
  bool semanticallyEquals(ActivitySemanticIdentity other) =>
      conceptId == other.conceptId &&
      activityType == other.activityType &&
      (relatedDocumentId ?? '') == (other.relatedDocumentId ?? '') &&
      (relatedDocumentChunkId ?? '') == (other.relatedDocumentChunkId ?? '') &&
      (relatedAssessmentId ?? '') == (other.relatedAssessmentId ?? '') &&
      normalizedTitle == other.normalizedTitle;
}

/// Pure Dart validation, state-transition, and semantic identity rules for
/// Milestone 7 learning recovery & teacher interventions.
abstract final class RecoveryMilestone7Rules {
  static const int minStudyBudgetMinutes = 10;
  static const int maxStudyBudgetMinutes = 240;
  static const int defaultStudyBudgetMinutes = 60;

  static const int maxActivityNoteLength = 500;
  static const int maxPlanNoteLength = 1000;
  static const int minTitleLength = 3;
  static const int maxTitleLength = 120;
  static const int minDescriptionLength = 5;
  static const int maxDescriptionLength = 500;
  static const int minInstructionsLength = 5;
  static const int maxInstructionsLength = 1000;
  static const int minEstimatedMinutes = 5;
  static const int maxEstimatedMinutes = 180;
  static const int maxPageSize = 50;

  static final RegExp _controlChars = RegExp(
    r'[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]',
  );

  static String normalizeTitle(String raw) =>
      raw.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  /// Deterministic SHA-256 semantic preservation key used for exact
  /// carry-forward matching and DB unique-index duplicate prevention.
  static String computePreservationKey(ActivitySemanticIdentity identity) {
    final payload = [
      identity.conceptId,
      identity.activityType,
      identity.relatedDocumentId ?? '',
      identity.relatedDocumentChunkId ?? '',
      identity.relatedAssessmentId ?? '',
      identity.normalizedTitle,
    ].join('|');
    return sha256.convert(utf8.encode(payload)).toString();
  }

  /// Validates student daily study budget (`10..240` minutes inclusive).
  static int validateStudyBudget(int minutes) {
    if (minutes < minStudyBudgetMinutes || minutes > maxStudyBudgetMinutes) {
      throw const FormatException(
        'Daily study budget must be between 10 and 240 minutes.',
      );
    }
    return minutes;
  }

  /// Validates and normalizes an optional teacher guidance note.
  /// Blank/whitespace-only strings normalize to `null` (clearing the note).
  static String? validateNote(String? raw, {required int maxLength}) {
    if (raw == null) return null;
    if (_controlChars.hasMatch(raw)) {
      throw const FormatException(
        'Teacher note must not contain control characters.',
      );
    }
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxLength) {
      throw FormatException(
        'Teacher note must be at most $maxLength characters.',
      );
    }
    return trimmed;
  }

  /// Validates required text fields on a teacher intervention request.
  static String validateRequiredText(
    String raw, {
    required String fieldName,
    required int minLength,
    required int maxLength,
  }) {
    if (_controlChars.hasMatch(raw)) {
      throw FormatException('$fieldName must not contain control characters.');
    }
    final trimmed = raw.trim();
    if (trimmed.length < minLength || trimmed.length > maxLength) {
      throw FormatException(
        '$fieldName must be between $minLength and $maxLength characters.',
      );
    }
    return trimmed;
  }

  static int validateEstimatedMinutes(int minutes) {
    if (minutes < minEstimatedMinutes || minutes > maxEstimatedMinutes) {
      throw const FormatException(
        'Estimated minutes must be between 5 and 180.',
      );
    }
    return minutes;
  }

  static ({int page, int pageSize, int offset}) validatePage({
    required int page,
    required int pageSize,
  }) {
    if (page < 1) {
      throw const FormatException('Page must be at least 1.');
    }
    if (pageSize < 1 || pageSize > maxPageSize) {
      throw FormatException('Page size must be between 1 and $maxPageSize.');
    }
    return (page: page, pageSize: pageSize, offset: (page - 1) * pageSize);
  }

  /// Strict student status transition table.
  ///
  /// Once an activity reaches `completed`, it cannot be reverted or skipped,
  /// preserving audit integrity and completion evidence.
  static bool canTransitionStatus({
    required RecoveryTaskLifecycleStatus from,
    required RecoveryTaskLifecycleStatus to,
  }) {
    if (from == to) return true;
    if (from == RecoveryTaskLifecycleStatus.completed) return false;
    return true;
  }

  /// Exact semantic match check requiring both identical non-null
  /// `preservationKey` AND field-by-field semantic equality.
  static bool matchesPreservedIdentity({
    required String? existingKey,
    required ActivitySemanticIdentity existingIdentity,
    required String candidateKey,
    required ActivitySemanticIdentity candidateIdentity,
  }) {
    if (existingKey == null || existingKey != candidateKey) return false;
    return existingIdentity.semanticallyEquals(candidateIdentity);
  }
}
