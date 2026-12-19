import 'package:learnpulse_server/src/auth/teacher_invite_crypto.dart';
import 'package:test/test.dart';

void main() {
  group('TeacherInviteCrypto', () {
    test('generateRawToken returns unique URL-safe high-entropy tokens', () {
      final first = TeacherInviteCrypto.generateRawToken();
      final second = TeacherInviteCrypto.generateRawToken();

      expect(first, isNot(equals(second)));
      expect(first.length, greaterThanOrEqualTo(43));
      expect(first, isNot(contains('=')));
      expect(TeacherInviteCrypto.validateRawToken(first), equals(first));
    });

    test('hashToken returns deterministic lowercase SHA-256 hex digest', () {
      final raw = TeacherInviteCrypto.generateRawToken();
      final hash1 = TeacherInviteCrypto.hashToken(raw);
      final hash2 = TeacherInviteCrypto.hashToken('  $raw  ');

      expect(hash1, equals(hash2));
      expect(hash1.length, equals(64));
      expect(hash1, isNot(equals(raw)));
      expect(RegExp(r'^[0-9a-f]{64}$').hasMatch(hash1), isTrue);
    });

    test('constantTimeEquals compares equal and unequal strings safely', () {
      expect(
        TeacherInviteCrypto.constantTimeEquals('abc123', 'abc123'),
        isTrue,
      );
      expect(
        TeacherInviteCrypto.constantTimeEquals('abc123', 'abc124'),
        isFalse,
      );
      expect(
        TeacherInviteCrypto.constantTimeEquals('abc123', 'abc12'),
        isFalse,
      );
      expect(TeacherInviteCrypto.constantTimeEquals('', ''), isTrue);
    });

    test(
      'normalizeAndValidateEmail trims, lowercases, and rejects invalid inputs',
      () {
        expect(
          TeacherInviteCrypto.normalizeAndValidateEmail(
            '  Faculty@Example.EDU  ',
          ),
          equals('faculty@example.edu'),
        );

        for (final invalid in [
          '',
          '   ',
          'not-an-email',
          'missing@domain',
          'bad\nemail@example.edu',
          '${'a' * 245}@example.edu',
        ]) {
          expect(
            () => TeacherInviteCrypto.normalizeAndValidateEmail(invalid),
            throwsFormatException,
            reason: 'Expected "$invalid" to be rejected',
          );
        }
      },
    );

    test(
      'validateRawToken rejects short, oversized, and illegal characters',
      () {
        expect(
          () => TeacherInviteCrypto.validateRawToken('too-short'),
          throwsFormatException,
        );
        expect(
          () => TeacherInviteCrypto.validateRawToken('a' * 129),
          throwsFormatException,
        );
        expect(
          () => TeacherInviteCrypto.validateRawToken('${'a' * 40} bad!'),
          throwsFormatException,
        );
      },
    );

    test('validateExpiresInHours enforces bounds and default', () {
      expect(TeacherInviteCrypto.validateExpiresInHours(null), equals(72));
      expect(TeacherInviteCrypto.validateExpiresInHours(1), equals(1));
      expect(TeacherInviteCrypto.validateExpiresInHours(168), equals(168));
      expect(
        () => TeacherInviteCrypto.validateExpiresInHours(0),
        throwsFormatException,
      );
      expect(
        () => TeacherInviteCrypto.validateExpiresInHours(169),
        throwsFormatException,
      );
    });

    test(
      'validateNote normalizes blanks and rejects control chars or long text',
      () {
        expect(TeacherInviteCrypto.validateNote(null), isNull);
        expect(TeacherInviteCrypto.validateNote('   '), isNull);
        expect(
          TeacherInviteCrypto.validateNote('  Test invite note  '),
          equals('Test invite note'),
        );
        expect(
          () => TeacherInviteCrypto.validateNote('bad\x00note'),
          throwsFormatException,
        );
        expect(
          () => TeacherInviteCrypto.validateNote('n' * 241),
          throwsFormatException,
        );
      },
    );

    group('evaluateAcceptanceEligibility', () {
      final now = DateTime.utc(2026, 12, 20, 12, 0);
      final future = now.add(const Duration(hours: 24));
      final past = now.subtract(const Duration(seconds: 1));

      test('allows pending unexpired invite matching normalized email', () {
        expect(
          TeacherInviteCrypto.evaluateAcceptanceEligibility(
            statusName: 'pending',
            expiresAtUtc: future,
            boundEmailNormalized: 'teacher@example.edu',
            authenticatedEmail: '  TEACHER@Example.edu ',
            nowUtc: now,
          ),
          isNull,
        );
      });

      test(
        'rejects revoked, accepted, expired, mismatched, and invalid states',
        () {
          expect(
            TeacherInviteCrypto.evaluateAcceptanceEligibility(
              statusName: 'revoked',
              expiresAtUtc: future,
              boundEmailNormalized: 'teacher@example.edu',
              authenticatedEmail: 'teacher@example.edu',
              nowUtc: now,
            ),
            equals('revoked'),
          );
          expect(
            TeacherInviteCrypto.evaluateAcceptanceEligibility(
              statusName: 'accepted',
              expiresAtUtc: future,
              boundEmailNormalized: 'teacher@example.edu',
              authenticatedEmail: 'teacher@example.edu',
              nowUtc: now,
            ),
            equals('alreadyAccepted'),
          );
          expect(
            TeacherInviteCrypto.evaluateAcceptanceEligibility(
              statusName: 'pending',
              expiresAtUtc: past,
              boundEmailNormalized: 'teacher@example.edu',
              authenticatedEmail: 'teacher@example.edu',
              nowUtc: now,
            ),
            equals('expired'),
          );
          expect(
            TeacherInviteCrypto.evaluateAcceptanceEligibility(
              statusName: 'pending',
              expiresAtUtc: now,
              boundEmailNormalized: 'teacher@example.edu',
              authenticatedEmail: 'teacher@example.edu',
              nowUtc: now,
            ),
            equals('expired'),
          );
          expect(
            TeacherInviteCrypto.evaluateAcceptanceEligibility(
              statusName: 'pending',
              expiresAtUtc: future,
              boundEmailNormalized: 'teacher@example.edu',
              authenticatedEmail: 'other@example.edu',
              nowUtc: now,
            ),
            equals('emailMismatch'),
          );
          expect(
            TeacherInviteCrypto.evaluateAcceptanceEligibility(
              statusName: 'unknown',
              expiresAtUtc: future,
              boundEmailNormalized: 'teacher@example.edu',
              authenticatedEmail: 'teacher@example.edu',
              nowUtc: now,
            ),
            equals('invalidState'),
          );
        },
      );
    });
  });
}
