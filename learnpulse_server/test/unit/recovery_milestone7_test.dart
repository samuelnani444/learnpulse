import 'package:learnpulse_server/src/recovery/recovery_milestone7_rules.dart';
import 'package:test/test.dart';

void main() {
  group('RecoveryMilestone7Rules.validateStudyBudget', () {
    test('accepts boundary values 10, 60, and 240', () {
      expect(RecoveryMilestone7Rules.validateStudyBudget(10), 10);
      expect(RecoveryMilestone7Rules.validateStudyBudget(60), 60);
      expect(RecoveryMilestone7Rules.validateStudyBudget(240), 240);
    });

    test('rejects values outside 10..240', () {
      expect(
        () => RecoveryMilestone7Rules.validateStudyBudget(9),
        throwsFormatException,
      );
      expect(
        () => RecoveryMilestone7Rules.validateStudyBudget(241),
        throwsFormatException,
      );
      expect(
        () => RecoveryMilestone7Rules.validateStudyBudget(-5),
        throwsFormatException,
      );
    });
  });

  group('RecoveryMilestone7Rules.validateNote & text bounds', () {
    test('trims valid notes and normalizes blanks to null', () {
      expect(
        RecoveryMilestone7Rules.validateNote(
          '   Focus on edge cases.  ',
          maxLength: 500,
        ),
        'Focus on edge cases.',
      );
      expect(
        RecoveryMilestone7Rules.validateNote('   ', maxLength: 500),
        isNull,
      );
      expect(
        RecoveryMilestone7Rules.validateNote(null, maxLength: 500),
        isNull,
      );
    });

    test('rejects control characters and oversized notes', () {
      expect(
        () =>
            RecoveryMilestone7Rules.validateNote('bad\x00note', maxLength: 500),
        throwsFormatException,
      );
      expect(
        () => RecoveryMilestone7Rules.validateNote('a' * 501, maxLength: 500),
        throwsFormatException,
      );
      expect(
        () => RecoveryMilestone7Rules.validateNote('a' * 1001, maxLength: 1000),
        throwsFormatException,
      );
    });

    test('validates estimated minutes and pagination bounds', () {
      expect(RecoveryMilestone7Rules.validateEstimatedMinutes(5), 5);
      expect(RecoveryMilestone7Rules.validateEstimatedMinutes(180), 180);
      expect(
        () => RecoveryMilestone7Rules.validateEstimatedMinutes(4),
        throwsFormatException,
      );
      expect(
        () => RecoveryMilestone7Rules.validateEstimatedMinutes(181),
        throwsFormatException,
      );
      expect(
        RecoveryMilestone7Rules.validatePage(page: 2, pageSize: 20).offset,
        20,
      );
      expect(
        () => RecoveryMilestone7Rules.validatePage(page: 0, pageSize: 20),
        throwsFormatException,
      );
      expect(
        () => RecoveryMilestone7Rules.validatePage(page: 1, pageSize: 51),
        throwsFormatException,
      );
    });
  });

  group('RecoveryMilestone7Rules.canTransitionStatus', () {
    test('enforces all 16 status transition pairs strictly', () {
      const all = RecoveryTaskLifecycleStatus.values;
      for (final from in all) {
        for (final to in all) {
          final allowed = RecoveryMilestone7Rules.canTransitionStatus(
            from: from,
            to: to,
          );
          if (from == RecoveryTaskLifecycleStatus.completed && from != to) {
            expect(allowed, isFalse, reason: '$from -> $to must be rejected');
          } else {
            expect(allowed, isTrue, reason: '$from -> $to should be allowed');
          }
        }
      }
    });
  });

  group('RecoveryMilestone7Rules semantic preservation identity', () {
    test(
      'produces identical key regardless of title casing or extra whitespace',
      () {
        const a = ActivitySemanticIdentity(
          conceptId: 'c1',
          activityType: 'conceptReview',
          relatedDocumentId: 'doc-1',
          title: 'Revise   Loops  Basics',
        );
        const b = ActivitySemanticIdentity(
          conceptId: 'c1',
          activityType: 'conceptReview',
          relatedDocumentId: 'doc-1',
          title: 'revise loops basics',
        );
        final keyA = RecoveryMilestone7Rules.computePreservationKey(a);
        final keyB = RecoveryMilestone7Rules.computePreservationKey(b);
        expect(keyA, keyB);
        expect(
          RecoveryMilestone7Rules.matchesPreservedIdentity(
            existingKey: keyA,
            existingIdentity: a,
            candidateKey: keyB,
            candidateIdentity: b,
          ),
          isTrue,
        );
      },
    );

    test(
      'rejects match when title, chunk, or assessment differs even with same concept/type/doc',
      () {
        const a = ActivitySemanticIdentity(
          conceptId: 'c1',
          activityType: 'documentReading',
          relatedDocumentId: 'doc-1',
          relatedDocumentChunkId: 'chunk-1',
          title: 'Read page 2',
        );
        const b = ActivitySemanticIdentity(
          conceptId: 'c1',
          activityType: 'documentReading',
          relatedDocumentId: 'doc-1',
          relatedDocumentChunkId: 'chunk-2',
          title: 'Read page 2',
        );
        final keyA = RecoveryMilestone7Rules.computePreservationKey(a);
        final keyB = RecoveryMilestone7Rules.computePreservationKey(b);
        expect(keyA, isNot(keyB));
        expect(
          RecoveryMilestone7Rules.matchesPreservedIdentity(
            existingKey: keyA,
            existingIdentity: a,
            candidateKey: keyB,
            candidateIdentity: b,
          ),
          isFalse,
        );
        // Even if a forged/stale key matches, field-by-field check still rejects.
        expect(
          RecoveryMilestone7Rules.matchesPreservedIdentity(
            existingKey: keyA,
            existingIdentity: a,
            candidateKey: keyA,
            candidateIdentity: b,
          ),
          isFalse,
        );
        // Null existing key never matches.
        expect(
          RecoveryMilestone7Rules.matchesPreservedIdentity(
            existingKey: null,
            existingIdentity: a,
            candidateKey: keyA,
            candidateIdentity: a,
          ),
          isFalse,
        );
      },
    );
  });
}
