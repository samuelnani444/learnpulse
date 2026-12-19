import 'package:learnpulse_server/src/profile/profile_validator.dart';
import 'package:test/test.dart';

void main() {
  group('ProfileValidator', () {
    test('trims valid fields and preserves values', () {
      final result = ProfileValidator.validate(
        displayName: '  Asha Rao  ',
        institution: '  National Institute of Technology  ',
        program: '  B.Tech Computer Science  ',
        yearOfStudy: 3,
      );

      expect(result.displayName, 'Asha Rao');
      expect(result.institution, 'National Institute of Technology');
      expect(result.program, 'B.Tech Computer Science');
      expect(result.yearOfStudy, 3);
    });

    test('normalizes blank optional fields to null', () {
      final result = ProfileValidator.validate(
        displayName: 'Sam',
        institution: '   ',
        program: '',
      );

      expect(result.displayName, 'Sam');
      expect(result.institution, isNull);
      expect(result.program, isNull);
      expect(result.yearOfStudy, isNull);
    });

    test('accepts boundary lengths and year values', () {
      final result = ProfileValidator.validate(
        displayName: 'A' * ProfileValidator.minDisplayNameLength,
        institution: 'I' * ProfileValidator.maxInstitutionLength,
        program: 'P' * ProfileValidator.maxProgramLength,
        yearOfStudy: ProfileValidator.minYearOfStudy,
      );
      expect(result.displayName.length, 2);
      expect(result.institution!.length, 120);
      expect(result.program!.length, 120);
      expect(result.yearOfStudy, 1);

      final upper = ProfileValidator.validate(
        displayName: 'B' * ProfileValidator.maxDisplayNameLength,
        yearOfStudy: ProfileValidator.maxYearOfStudy,
      );
      expect(upper.displayName.length, 80);
      expect(upper.yearOfStudy, 10);
    });

    test('rejects display name shorter than 2 characters after trimming', () {
      expect(
        () => ProfileValidator.validate(displayName: ' A '),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => ProfileValidator.validate(displayName: '   '),
        throwsA(isA<FormatException>()),
      );
    });

    test('rejects display name longer than 80 characters', () {
      expect(
        () => ProfileValidator.validate(displayName: 'A' * 81),
        throwsA(isA<FormatException>()),
      );
    });

    test('rejects institution or program longer than 120 characters', () {
      expect(
        () => ProfileValidator.validate(
          displayName: 'Valid Name',
          institution: 'I' * 121,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => ProfileValidator.validate(
          displayName: 'Valid Name',
          program: 'P' * 121,
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('rejects control characters in text fields', () {
      expect(
        () => ProfileValidator.validate(displayName: 'Bad\nName'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => ProfileValidator.validate(
          displayName: 'Valid Name',
          institution: 'Bad\x00Org',
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => ProfileValidator.validate(
          displayName: 'Valid Name',
          program: 'Bad\x7FProgram',
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('rejects year of study outside 1..10', () {
      for (final invalid in [-1, 0, 11, 99]) {
        expect(
          () => ProfileValidator.validate(
            displayName: 'Valid Name',
            yearOfStudy: invalid,
          ),
          throwsA(isA<FormatException>()),
        );
      }
    });
  });
}
