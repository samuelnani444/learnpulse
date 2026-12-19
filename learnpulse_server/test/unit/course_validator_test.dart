import 'package:learnpulse_server/src/courses/course_validator.dart';
import 'package:test/test.dart';

void main() {
  group('CourseValidator.validateUuid', () {
    test('normalizes valid UUID to lowercase', () {
      const raw = '  550E8400-E29B-41D4-A716-446655440000  ';
      expect(
        CourseValidator.validateUuid(raw, fieldName: 'Course ID'),
        '550e8400-e29b-41d4-a716-446655440000',
      );
    });

    test('rejects malformed UUID strings', () {
      for (final bad in ['', 'not-a-uuid', '550e8400-e29b-41d4-a716']) {
        expect(
          () => CourseValidator.validateUuid(bad, fieldName: 'Course ID'),
          throwsA(isA<FormatException>()),
        );
      }
    });
  });

  group('CourseValidator.validateCourse', () {
    test('normalizes code to uppercase and trims fields', () {
      final result = CourseValidator.validateCourse(
        code: '  cs-101  ',
        title: '  Intro to Algorithms  ',
        description: '  Line 1\nLine 2  ',
        instructorDisplayName: '  Dr. Patel  ',
      );

      expect(result.code, 'CS-101');
      expect(result.title, 'Intro to Algorithms');
      expect(result.description, 'Line 1\nLine 2');
      expect(result.instructorDisplayName, 'Dr. Patel');
    });

    test('normalizes blank optional fields to null', () {
      final result = CourseValidator.validateCourse(
        code: 'math201',
        title: 'Linear Algebra',
        description: '   ',
        instructorDisplayName: '',
      );

      expect(result.code, 'MATH201');
      expect(result.description, isNull);
      expect(result.instructorDisplayName, isNull);
    });

    test('rejects invalid course codes', () {
      for (final bad in ['A', 'A' * 25, '-CS101', 'CS 101', 'CS@101']) {
        expect(
          () => CourseValidator.validateCourse(code: bad, title: 'Valid Title'),
          throwsA(isA<FormatException>()),
        );
      }
    });

    test('rejects invalid titles, descriptions, and instructor names', () {
      expect(
        () => CourseValidator.validateCourse(code: 'CS101', title: 'Hi'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => CourseValidator.validateCourse(code: 'CS101', title: 'T' * 121),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => CourseValidator.validateCourse(
          code: 'CS101',
          title: 'Bad\nTitle',
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => CourseValidator.validateCourse(
          code: 'CS101',
          title: 'Valid Title',
          description: 'D' * 1001,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => CourseValidator.validateCourse(
          code: 'CS101',
          title: 'Valid Title',
          description: 'Bad\x00Desc',
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => CourseValidator.validateCourse(
          code: 'CS101',
          title: 'Valid Title',
          instructorDisplayName: 'X',
        ),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('CourseValidator.validateSubject', () {
    test('normalizes subject fields and allows valid sortOrder bounds', () {
      final low = CourseValidator.validateSubject(
        code: ' mod_1 ',
        title: '  Graphs  ',
        description: '  BFS and DFS  ',
        sortOrder: 0,
      );
      expect(low.code, 'MOD_1');
      expect(low.title, 'Graphs');
      expect(low.description, 'BFS and DFS');
      expect(low.sortOrder, 0);

      final high = CourseValidator.validateSubject(
        code: 'MOD_2',
        title: 'DP',
        sortOrder: 1000,
      );
      expect(high.sortOrder, 1000);
    });

    test('rejects invalid sortOrder values', () {
      for (final bad in [-1, 1001]) {
        expect(
          () => CourseValidator.validateSubject(
            code: 'MOD1',
            title: 'Valid Subject',
            sortOrder: bad,
          ),
          throwsA(isA<FormatException>()),
        );
      }
    });
  });
}
