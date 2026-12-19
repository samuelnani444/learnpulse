import 'package:learnpulse_server/src/dashboard/dashboard_helpers.dart';
import 'package:test/test.dart';

void main() {
  group('DashboardHelpers.validatePagination', () {
    test('accepts valid bounds', () {
      final low = DashboardHelpers.validatePagination(limit: 1, offset: 0);
      expect(low.limit, 1);
      expect(low.offset, 0);

      final high = DashboardHelpers.validatePagination(limit: 50, offset: 100);
      expect(high.limit, 50);
      expect(high.offset, 100);
    });

    test('rejects invalid limit values', () {
      for (final bad in [-5, 0, 51, 200]) {
        expect(
          () => DashboardHelpers.validatePagination(limit: bad, offset: 0),
          throwsA(isA<FormatException>()),
        );
      }
    });

    test('rejects negative offset', () {
      expect(
        () => DashboardHelpers.validatePagination(limit: 10, offset: -1),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('DashboardHelpers.hasMorePages', () {
    test('computes next-page availability accurately', () {
      expect(
        DashboardHelpers.hasMorePages(
          offset: 0,
          returnedCount: 2,
          totalCount: 5,
        ),
        isTrue,
      );
      expect(
        DashboardHelpers.hasMorePages(
          offset: 3,
          returnedCount: 2,
          totalCount: 5,
        ),
        isFalse,
      );
      expect(
        DashboardHelpers.hasMorePages(
          offset: 0,
          returnedCount: 0,
          totalCount: 0,
        ),
        isFalse,
      );
    });
  });

  group('DashboardHelpers.emptyBandDistribution', () {
    test(
      'contains all five frontend mastery band keys initialized to zero',
      () {
        final map = DashboardHelpers.emptyBandDistribution();
        expect(map, {
          'mastered': 0,
          'proficient': 0,
          'developing': 0,
          'critical': 0,
          'unassessed': 0,
        });
      },
    );
  });
}
