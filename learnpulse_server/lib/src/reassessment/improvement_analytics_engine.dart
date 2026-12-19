import '../mastery/mastery_calculation_engine.dart';

/// Pure Dart classification matching generated `ImprovementCategory`.
enum CalculatedImprovementCategory {
  improved,
  unchanged,
  declined,
  insufficientEvidence,
}

/// Immutable snapshot pair compared for one student, course, and concept.
class ImprovementEvidencePair {
  final String studentId;
  final String courseId;
  final String conceptId;
  final String? baselineStudentId;
  final String? baselineCourseId;
  final String? baselineConceptId;
  final double? baselineMasteryPercent;
  final CalculatedMasteryBand baselineBand;
  final DateTime? baselineComputedAt;
  final String? reassessmentStudentId;
  final String? reassessmentCourseId;
  final String? reassessmentConceptId;
  final double? reassessmentMasteryPercent;
  final CalculatedMasteryBand reassessmentBand;
  final DateTime? reassessmentComputedAt;

  const ImprovementEvidencePair({
    required this.studentId,
    required this.courseId,
    required this.conceptId,
    this.baselineStudentId,
    this.baselineCourseId,
    this.baselineConceptId,
    this.baselineMasteryPercent,
    this.baselineBand = CalculatedMasteryBand.unassessed,
    this.baselineComputedAt,
    this.reassessmentStudentId,
    this.reassessmentCourseId,
    this.reassessmentConceptId,
    this.reassessmentMasteryPercent,
    this.reassessmentBand = CalculatedMasteryBand.unassessed,
    this.reassessmentComputedAt,
  });
}

/// Deterministic output produced by [ImprovementAnalyticsEngine].
class ImprovementCalculationResult {
  final String algorithmVersion;
  final double? baselineMasteryPercent;
  final double? reassessmentMasteryPercent;
  final double? improvementDelta;
  final CalculatedMasteryBand baselineBand;
  final CalculatedMasteryBand reassessmentBand;
  final CalculatedImprovementCategory category;

  const ImprovementCalculationResult({
    required this.algorithmVersion,
    this.baselineMasteryPercent,
    this.reassessmentMasteryPercent,
    this.improvementDelta,
    required this.baselineBand,
    required this.reassessmentBand,
    required this.category,
  });
}

/// Pure Dart, deterministic improvement analytics engine (version `1.0.0`).
///
/// Compares valid persisted baseline and reassessment mastery snapshots for
/// the exact same student, course, and concept in chronological order. Never
/// inflates scores or assumes every reassessment resulted in improvement.
abstract final class ImprovementAnalyticsEngine {
  static const String algorithmVersion = '1.0.0';

  /// Minimum percentage-point mastery shift required to classify a change as
  /// `improved` (`>= +2.0`) or `declined` (`<= -2.0`).
  static const double minMeaningfulDelta = 2.0;

  static ImprovementCalculationResult evaluate(ImprovementEvidencePair pair) {
    final baselineValid =
        pair.baselineMasteryPercent != null &&
        pair.baselineBand != CalculatedMasteryBand.unassessed &&
        pair.baselineComputedAt != null &&
        (pair.baselineStudentId == null ||
            pair.baselineStudentId == pair.studentId) &&
        (pair.baselineCourseId == null ||
            pair.baselineCourseId == pair.courseId) &&
        (pair.baselineConceptId == null ||
            pair.baselineConceptId == pair.conceptId);

    final reassessmentValid =
        pair.reassessmentMasteryPercent != null &&
        pair.reassessmentBand != CalculatedMasteryBand.unassessed &&
        pair.reassessmentComputedAt != null &&
        (pair.reassessmentStudentId == null ||
            pair.reassessmentStudentId == pair.studentId) &&
        (pair.reassessmentCourseId == null ||
            pair.reassessmentCourseId == pair.courseId) &&
        (pair.reassessmentConceptId == null ||
            pair.reassessmentConceptId == pair.conceptId);

    if (!baselineValid || !reassessmentValid) {
      return ImprovementCalculationResult(
        algorithmVersion: algorithmVersion,
        baselineMasteryPercent: baselineValid
            ? _round2(pair.baselineMasteryPercent!)
            : null,
        reassessmentMasteryPercent: reassessmentValid
            ? _round2(pair.reassessmentMasteryPercent!)
            : null,
        improvementDelta: null,
        baselineBand: baselineValid
            ? pair.baselineBand
            : CalculatedMasteryBand.unassessed,
        reassessmentBand: reassessmentValid
            ? pair.reassessmentBand
            : CalculatedMasteryBand.unassessed,
        category: CalculatedImprovementCategory.insufficientEvidence,
      );
    }

    // Reject inverted chronological comparisons (reassessment before baseline).
    if (pair.reassessmentComputedAt!.toUtc().isBefore(
      pair.baselineComputedAt!.toUtc(),
    )) {
      return ImprovementCalculationResult(
        algorithmVersion: algorithmVersion,
        baselineMasteryPercent: _round2(pair.baselineMasteryPercent!),
        reassessmentMasteryPercent: _round2(pair.reassessmentMasteryPercent!),
        improvementDelta: null,
        baselineBand: pair.baselineBand,
        reassessmentBand: pair.reassessmentBand,
        category: CalculatedImprovementCategory.insufficientEvidence,
      );
    }

    final delta = _round2(
      pair.reassessmentMasteryPercent! - pair.baselineMasteryPercent!,
    );
    final category = classifyDelta(delta);

    return ImprovementCalculationResult(
      algorithmVersion: algorithmVersion,
      baselineMasteryPercent: _round2(pair.baselineMasteryPercent!),
      reassessmentMasteryPercent: _round2(pair.reassessmentMasteryPercent!),
      improvementDelta: delta,
      baselineBand: pair.baselineBand,
      reassessmentBand: pair.reassessmentBand,
      category: category,
    );
  }

  static CalculatedImprovementCategory classifyDelta(double? delta) {
    if (delta == null) {
      return CalculatedImprovementCategory.insufficientEvidence;
    }
    if (delta >= minMeaningfulDelta) {
      return CalculatedImprovementCategory.improved;
    }
    if (delta <= -minMeaningfulDelta) {
      return CalculatedImprovementCategory.declined;
    }
    return CalculatedImprovementCategory.unchanged;
  }

  static double _round2(double value) => (value * 100.0).round() / 100.0;
}
