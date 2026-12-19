import 'package:learnpulse_server/src/teacher_analytics/teacher_analytics_math.dart';
import 'package:test/test.dart';

void main() {
  group('TeacherAnalyticsMath', () {
    test('returns null average for empty evidence instead of 0.0', () {
      expect(TeacherAnalyticsMath.averageOrNull(const []), isNull);
      expect(TeacherAnalyticsMath.averageOrNull(const [50.0, 100.0]), 75.0);
    });

    test('computes safe percentages without divide-by-zero', () {
      expect(TeacherAnalyticsMath.percentage(0, 0), 0.0);
      expect(TeacherAnalyticsMath.percentage(3, 4), 75.0);
      expect(TeacherAnalyticsMath.percentage(5, 4), 100.0);
    });

    test('validates pagination bounds strictly', () {
      final p = TeacherAnalyticsMath.validatePage(page: 2, pageSize: 20);
      expect(p.offset, 20);
      expect(
        () => TeacherAnalyticsMath.validatePage(page: 0, pageSize: 20),
        throwsFormatException,
      );
      expect(
        () => TeacherAnalyticsMath.validatePage(
          page: 1,
          pageSize: TeacherAnalyticsMath.maxPageSize + 1,
        ),
        throwsFormatException,
      );
      expect(
        () => TeacherAnalyticsMath.validateLimitOffset(limit: 0, offset: 0),
        throwsFormatException,
      );
      expect(
        () => TeacherAnalyticsMath.validateLimitOffset(limit: 10, offset: -1),
        throwsFormatException,
      );
    });
  });
}
