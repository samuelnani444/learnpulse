import 'dart:math' as math;

import 'package:learnpulse_server/src/mastery/mastery_calculation_engine.dart';
import 'package:test/test.dart';

void main() {
  final asOf = DateTime.utc(2026, 12, 19, 12);

  RawMasteryEvidence item({
    required String id,
    double awarded = 1.0,
    double max = 1.0,
    String difficulty = 'medium',
    String type = 'diagnostic',
    Duration age = Duration.zero,
  }) => RawMasteryEvidence(
    attemptAnswerId: 'ans-$id',
    attemptId: 'att-1',
    questionId: 'q-$id',
    awardedMarks: awarded,
    maxMarks: max,
    difficulty: difficulty,
    assessmentType: type,
    evidenceTimestamp: asOf.subtract(age),
  );

  group('MasteryCalculationEngine (formula 1.0.0)', () {
    test(
      'returns unassessed with zero score/confidence when no evidence exists',
      () {
        final result = MasteryCalculationEngine.calculate(
          evidence: const [],
          asOf: asOf,
        );
        expect(result.formulaVersion, '1.0.0');
        expect(result.band, CalculatedMasteryBand.unassessed);
        expect(result.masteryPercent, 0.0);
        expect(result.confidence, 0.0);
        expect(result.evidenceCount, 0);
        expect(result.totalEvidenceWeight, 0.0);
      },
    );

    test(
      'applies difficulty and assessment-type weights deterministically',
      () {
        final evidence = [
          item(
            id: '1',
            awarded: 1,
            max: 1,
            difficulty: 'hard',
            type: 'reassessment',
          ), // w = 1.25 * 1.25 = 1.5625
          item(
            id: '2',
            awarded: 0,
            max: 1,
            difficulty: 'easy',
            type: 'practice',
          ), // w = 0.85 * 0.70 = 0.595
        ];
        final run1 = MasteryCalculationEngine.calculate(
          evidence: evidence,
          asOf: asOf,
        );
        final run2 = MasteryCalculationEngine.calculate(
          evidence: evidence,
          asOf: asOf,
        );

        const expectedWeight = (1.25 * 1.25) + (0.85 * 0.70);
        const expectedMastery = ((1.25 * 1.25) / expectedWeight) * 100.0;
        expect(run1.masteryPercent, closeTo(expectedMastery, 0.001));
        expect(run1.totalEvidenceWeight, closeTo(expectedWeight, 0.001));
        expect(
          run1.confidence,
          closeTo(1.0 - math.exp(-expectedWeight / 4.0), 0.001),
        );
        // Strict reproducibility.
        expect(run2.masteryPercent, run1.masteryPercent);
        expect(run2.confidence, run1.confidence);
        expect(run2.band, run1.band);
      },
    );

    test('applies 30-day exponential half-life recency decay', () {
      final freshWeight = MasteryCalculationEngine.recencyWeightFor(
        evidenceTimestamp: asOf,
        asOf: asOf,
      );
      final halfLifeWeight = MasteryCalculationEngine.recencyWeightFor(
        evidenceTimestamp: asOf.subtract(const Duration(days: 30)),
        asOf: asOf,
      );
      final twoHalfLives = MasteryCalculationEngine.recencyWeightFor(
        evidenceTimestamp: asOf.subtract(const Duration(days: 60)),
        asOf: asOf,
      );

      expect(freshWeight, closeTo(1.0, 0.0001));
      expect(halfLifeWeight, closeTo(0.5, 0.0001));
      expect(twoHalfLives, closeTo(0.25, 0.0001));

      // Old wrong answer counts half as much as fresh correct answer.
      final result = MasteryCalculationEngine.calculate(
        evidence: [
          item(id: 'old', awarded: 0, max: 1, age: const Duration(days: 30)),
          item(id: 'new', awarded: 1, max: 1, age: Duration.zero),
        ],
        asOf: asOf,
      );
      expect(result.masteryPercent, closeTo((1.0 / 1.5) * 100.0, 0.01));
    });

    test(
      'handles partial marks, unanswered (0.0), and future timestamps safely',
      () {
        final result = MasteryCalculationEngine.calculate(
          evidence: [
            item(id: 'partial', awarded: 1.5, max: 3.0),
            item(id: 'unanswered', awarded: 0.0, max: 2.0),
            item(id: 'zero-max', awarded: 5.0, max: 0.0),
          ],
          asOf: asOf,
        );
        expect(
          result.masteryPercent,
          closeTo(((0.5 + 0.0 + 0.0) / 3.0) * 100.0, 0.01),
        );
        expect(
          MasteryCalculationEngine.recencyWeightFor(
            evidenceTimestamp: asOf.add(const Duration(days: 10)),
            asOf: asOf,
          ),
          1.0,
        );
      },
    );

    test(
      'enforces exact mastery band thresholds including confidence >= 0.60 gate',
      () {
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 0,
            masteryPercent: 100,
            confidence: 1,
          ),
          CalculatedMasteryBand.unassessed,
        );
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 1,
            masteryPercent: 39.99,
            confidence: 0.9,
          ),
          CalculatedMasteryBand.critical,
        );
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 1,
            masteryPercent: 40.0,
            confidence: 0.9,
          ),
          CalculatedMasteryBand.developing,
        );
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 1,
            masteryPercent: 64.99,
            confidence: 0.9,
          ),
          CalculatedMasteryBand.developing,
        );
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 1,
            masteryPercent: 65.0,
            confidence: 0.9,
          ),
          CalculatedMasteryBand.proficient,
        );
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 1,
            masteryPercent: 84.99,
            confidence: 0.9,
          ),
          CalculatedMasteryBand.proficient,
        );
        // >= 85% with low confidence MUST be capped at proficient!
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 1,
            masteryPercent: 95.0,
            confidence: 0.59,
          ),
          CalculatedMasteryBand.proficient,
        );
        expect(
          MasteryCalculationEngine.classifyBand(
            evidenceCount: 4,
            masteryPercent: 85.0,
            confidence: 0.60,
          ),
          CalculatedMasteryBand.mastered,
        );
      },
    );
  });
}
