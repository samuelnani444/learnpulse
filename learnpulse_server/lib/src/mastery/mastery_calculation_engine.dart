import 'dart:math' as math;

/// Pure Dart representation of mastery bands matching the generated `MasteryBand`
/// enum so the core calculation engine has zero generated dependencies.
enum CalculatedMasteryBand {
  mastered,
  proficient,
  developing,
  critical,
  unassessed,
}

/// Immutable single-item learning evidence supplied to [MasteryCalculationEngine].
class RawMasteryEvidence {
  final String attemptAnswerId;
  final String attemptId;
  final String questionId;
  final double awardedMarks;
  final double maxMarks;
  final String difficulty;
  final String assessmentType;
  final DateTime evidenceTimestamp;

  const RawMasteryEvidence({
    required this.attemptAnswerId,
    required this.attemptId,
    required this.questionId,
    required this.awardedMarks,
    required this.maxMarks,
    required this.difficulty,
    required this.assessmentType,
    required this.evidenceTimestamp,
  });
}

/// Auditable per-item weight breakdown persisted alongside a snapshot.
class WeightedMasteryEvidence {
  final RawMasteryEvidence raw;
  final double normalizedScore;
  final double difficultyWeight;
  final double assessmentTypeWeight;
  final double recencyWeight;
  final double finalWeight;

  const WeightedMasteryEvidence({
    required this.raw,
    required this.normalizedScore,
    required this.difficultyWeight,
    required this.assessmentTypeWeight,
    required this.recencyWeight,
    required this.finalWeight,
  });
}

/// Deterministic concept-level mastery calculation output.
class MasteryCalculationResult {
  final String formulaVersion;
  final double masteryPercent;
  final double confidence;
  final CalculatedMasteryBand band;
  final int evidenceCount;
  final double totalEvidenceWeight;
  final List<WeightedMasteryEvidence> weightedEvidence;

  const MasteryCalculationResult({
    required this.formulaVersion,
    required this.masteryPercent,
    required this.confidence,
    required this.band,
    required this.evidenceCount,
    required this.totalEvidenceWeight,
    required this.weightedEvidence,
  });
}

/// Pure Dart, deterministic, versioned concept mastery engine (formula `1.0.0`).
///
/// Never relies on client scores or AI judgment: identical evidence + `asOf`
/// timestamp always produces the exact same mastery score, confidence, and band.
abstract final class MasteryCalculationEngine {
  static const String formulaVersion = '1.0.0';
  static const double halfLifeDays = 30.0;
  static const double confidenceScale = 4.0;
  static const double masteredConfidenceThreshold = 0.60;

  static const double easyWeight = 0.85;
  static const double mediumWeight = 1.00;
  static const double hardWeight = 1.25;

  static const double practiceWeight = 0.70;
  static const double diagnosticWeight = 1.00;
  static const double reassessmentWeight = 1.25;

  static double difficultyWeightFor(String difficulty) =>
      switch (difficulty.trim().toLowerCase()) {
        'easy' => easyWeight,
        'hard' => hardWeight,
        _ => mediumWeight,
      };

  static double assessmentTypeWeightFor(String type) =>
      switch (type.trim().toLowerCase()) {
        'practice' => practiceWeight,
        'reassessment' => reassessmentWeight,
        _ => diagnosticWeight,
      };

  /// Exponential recency decay with a 30-day half-life (`0.5^(ageInDays/30)`).
  static double recencyWeightFor({
    required DateTime evidenceTimestamp,
    required DateTime asOf,
  }) {
    final diffSeconds = asOf
        .toUtc()
        .difference(evidenceTimestamp.toUtc())
        .inSeconds;
    final ageDays = diffSeconds <= 0 ? 0.0 : diffSeconds / 86400.0;
    return math.pow(0.5, ageDays / halfLifeDays).toDouble();
  }

  /// Classifies a concept mastery score + confidence into a mastery band.
  static CalculatedMasteryBand classifyBand({
    required int evidenceCount,
    required double masteryPercent,
    required double confidence,
  }) {
    if (evidenceCount <= 0) return CalculatedMasteryBand.unassessed;
    if (masteryPercent < 40.0) return CalculatedMasteryBand.critical;
    if (masteryPercent < 65.0) return CalculatedMasteryBand.developing;
    if (masteryPercent < 85.0) return CalculatedMasteryBand.proficient;
    return confidence >= masteredConfidenceThreshold
        ? CalculatedMasteryBand.mastered
        : CalculatedMasteryBand.proficient;
  }

  /// Computes mastery deterministically from immutable [evidence] as of [asOf].
  static MasteryCalculationResult calculate({
    required List<RawMasteryEvidence> evidence,
    required DateTime asOf,
  }) {
    if (evidence.isEmpty) {
      return const MasteryCalculationResult(
        formulaVersion: formulaVersion,
        masteryPercent: 0.0,
        confidence: 0.0,
        band: CalculatedMasteryBand.unassessed,
        evidenceCount: 0,
        totalEvidenceWeight: 0.0,
        weightedEvidence: [],
      );
    }

    final weightedItems = <WeightedMasteryEvidence>[];
    var weightedScoreSum = 0.0;
    var totalWeight = 0.0;

    for (final item in evidence) {
      final normalizedScore = item.maxMarks <= 0
          ? 0.0
          : (item.awardedMarks / item.maxMarks).clamp(0.0, 1.0);
      final diffW = difficultyWeightFor(item.difficulty);
      final typeW = assessmentTypeWeightFor(item.assessmentType);
      final recW = recencyWeightFor(
        evidenceTimestamp: item.evidenceTimestamp,
        asOf: asOf,
      );
      final finalW = diffW * typeW * recW;

      weightedScoreSum += normalizedScore * finalW;
      totalWeight += finalW;
      weightedItems.add(
        WeightedMasteryEvidence(
          raw: item,
          normalizedScore: normalizedScore,
          difficultyWeight: diffW,
          assessmentTypeWeight: typeW,
          recencyWeight: recW,
          finalWeight: finalW,
        ),
      );
    }

    final mastery = totalWeight <= 0
        ? 0.0
        : ((weightedScoreSum / totalWeight) * 100.0).clamp(0.0, 100.0);
    final confidence = (1.0 - math.exp(-totalWeight / confidenceScale)).clamp(
      0.0,
      1.0,
    );
    final band = classifyBand(
      evidenceCount: weightedItems.length,
      masteryPercent: mastery,
      confidence: confidence,
    );

    return MasteryCalculationResult(
      formulaVersion: formulaVersion,
      masteryPercent: _round4(mastery),
      confidence: _round4(confidence),
      band: band,
      evidenceCount: weightedItems.length,
      totalEvidenceWeight: _round4(totalWeight),
      weightedEvidence: weightedItems,
    );
  }

  /// Computes aggregate band across enrolled/tracked concepts from percentage
  /// + average confidence.
  static CalculatedMasteryBand classifyOverallBand({
    required int assessedConceptCount,
    required double averageMasteryPercent,
    required double averageConfidence,
  }) {
    return classifyBand(
      evidenceCount: assessedConceptCount,
      masteryPercent: averageMasteryPercent,
      confidence: averageConfidence,
    );
  }

  static double _round4(double value) => (value * 10000.0).round() / 10000.0;
}
