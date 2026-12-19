/// Pure Dart aggregation and pagination helpers for teacher analytics.
///
/// Guarantees unassessed students are never coerced into `0.0` mastery.
abstract final class TeacherAnalyticsMath {
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;
  static const int defaultActivityLimit = 20;
  static const int maxActivityLimit = 50;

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

  static ({int limit, int offset}) validateLimitOffset({
    required int limit,
    required int offset,
  }) {
    if (limit < 1 || limit > maxActivityLimit) {
      throw FormatException('Limit must be between 1 and $maxActivityLimit.');
    }
    if (offset < 0) {
      throw const FormatException('Offset must be non-negative.');
    }
    return (limit: limit, offset: offset);
  }

  /// Returns `null` when [values] is empty so missing evidence is never
  /// misrepresented as `0.0`.
  static double? averageOrNull(Iterable<double> values) {
    var sum = 0.0;
    var count = 0;
    for (final v in values) {
      sum += v;
      count++;
    }
    if (count == 0) return null;
    return ((sum / count) * 100.0).round() / 100.0;
  }

  static double percentage(int part, int total) {
    if (total <= 0 || part <= 0) return 0.0;
    return (((part / total) * 100.0).clamp(0.0, 100.0) * 100.0).round() / 100.0;
  }

  static Map<String, int> emptyBandDistribution() => <String, int>{
    'mastered': 0,
    'proficient': 0,
    'developing': 0,
    'critical': 0,
    'unassessed': 0,
  };
}
