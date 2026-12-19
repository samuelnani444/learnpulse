/// Validated pagination parameters for chronological dashboard lists.
class ValidatedPagination {
  final int limit;
  final int offset;

  const ValidatedPagination({
    required this.limit,
    required this.offset,
  });
}

/// Pure Dart pagination and truthful-default helpers for the Student Dashboard.
abstract final class DashboardHelpers {
  static const int defaultActivityLimit = 20;
  static const int minActivityLimit = 1;
  static const int maxActivityLimit = 50;
  static const int defaultDashboardActivityLimit = 10;

  /// Validates [limit] (`1..50`) and [offset] (`>= 0`).
  static ValidatedPagination validatePagination({
    required int limit,
    required int offset,
  }) {
    if (limit < minActivityLimit || limit > maxActivityLimit) {
      throw const FormatException('Limit must be between 1 and 50.');
    }
    if (offset < 0) {
      throw const FormatException('Offset must be zero or greater.');
    }
    return ValidatedPagination(limit: limit, offset: offset);
  }

  /// Computes whether more records exist beyond the returned page.
  static bool hasMorePages({
    required int offset,
    required int returnedCount,
    required int totalCount,
  }) {
    return offset + returnedCount < totalCount;
  }

  /// Canonical empty band distribution keyed by `MasteryBand.name`.
  static Map<String, int> emptyBandDistribution() => {
    'mastered': 0,
    'proficient': 0,
    'developing': 0,
    'critical': 0,
    'unassessed': 0,
  };
}
