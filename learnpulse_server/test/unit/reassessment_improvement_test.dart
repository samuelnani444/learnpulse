import 'package:learnpulse_server/src/assessments/question_generation_validator.dart';
import 'package:learnpulse_server/src/mastery/mastery_calculation_engine.dart';
import 'package:learnpulse_server/src/reassessment/improvement_analytics_engine.dart';
import 'package:learnpulse_server/src/reassessment/reassessment_planning_engine.dart';
import 'package:test/test.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 19, 10, 0);
  final t1 = DateTime.utc(2026, 12, 19, 14, 0);

  group('ReassessmentPlanningEngine', () {
    test(
      'excludes concepts without baseline evidence and prioritizes recovered prerequisites first',
      () {
        final draft = ReassessmentPlanningEngine.plan(
          recoveryPlanId: 'plan-1',
          candidates: const [
            ReassessmentCandidate(
              conceptId: 'unassessed',
              conceptName: 'Trees',
              hasBaselineEvidence: false,
              isWeakConcept: true,
            ),
            ReassessmentCandidate(
              conceptId: 'loops',
              conceptName: 'Loops',
              hasBaselineEvidence: true,
              baselineMasteryPercent: 30.0,
              baselineSnapshotId: 's-loops',
              isInRecoveryPlan: true,
              hasCompletedRecoveryActivity: true,
              isWeakConcept: true,
            ),
            ReassessmentCandidate(
              conceptId: 'cond',
              conceptName: 'Conditionals',
              hasBaselineEvidence: true,
              baselineMasteryPercent: 45.0,
              baselineSnapshotId: 's-cond',
              isInRecoveryPlan: true,
              hasCompletedRecoveryActivity: false,
              isWeakConcept: true,
            ),
            ReassessmentCandidate(
              conceptId: 'weak-only',
              conceptName: 'Sorting',
              hasBaselineEvidence: true,
              baselineMasteryPercent: 25.0,
              baselineSnapshotId: 's-sort',
              isWeakConcept: true,
            ),
          ],
          prerequisiteEdges: const [
            ReassessmentPrerequisiteEdge(
              conceptId: 'loops',
              prerequisiteConceptId: 'cond',
            ),
          ],
        );

        expect(draft.orderedTargets.map((c) => c.conceptId).toList(), [
          'cond',
          'loops',
          'weak-only',
        ]);
        expect(
          draft.orderedTargets.any((c) => c.conceptId == 'unassessed'),
          isFalse,
        );
      },
    );

    test(
      'produces deterministic conceptSetFingerprint regardless of input order',
      () {
        final fp1 = ReassessmentPlanningEngine.computeConceptSetFingerprint(
          recoveryPlanId: 'p1',
          conceptIds: const ['b', 'a'],
        );
        final fp2 = ReassessmentPlanningEngine.computeConceptSetFingerprint(
          recoveryPlanId: 'p1',
          conceptIds: const ['a', 'b'],
        );
        expect(fp1, fp2);
      },
    );

    test(
      'QuestionGenerationValidator fingerprint distinguishes different fresh questions',
      () {
        final fpA = QuestionGenerationValidator.computeFingerprint(
          type: 'trueFalse',
          questionText: 'If statements evaluate a boolean condition.',
        );
        final fpB = QuestionGenerationValidator.computeFingerprint(
          type: 'trueFalse',
          questionText: '  if   statements evaluate a boolean condition. ',
        );
        final fpC = QuestionGenerationValidator.computeFingerprint(
          type: 'trueFalse',
          questionText: 'Loops repeat code while a condition remains true.',
        );
        expect(fpA, fpB);
        expect(fpA, isNot(fpC));
      },
    );
  });

  group('ImprovementAnalyticsEngine', () {
    test('classifies improved, unchanged, and declined deterministically', () {
      final improved = ImprovementAnalyticsEngine.evaluate(
        ImprovementEvidencePair(
          studentId: 's1',
          courseId: 'c1',
          conceptId: 'k1',
          baselineMasteryPercent: 40.0,
          baselineBand: CalculatedMasteryBand.developing,
          baselineComputedAt: t0,
          reassessmentMasteryPercent: 72.5,
          reassessmentBand: CalculatedMasteryBand.proficient,
          reassessmentComputedAt: t1,
        ),
      );
      expect(improved.category, CalculatedImprovementCategory.improved);
      expect(improved.improvementDelta, 32.5);

      final unchanged = ImprovementAnalyticsEngine.evaluate(
        ImprovementEvidencePair(
          studentId: 's1',
          courseId: 'c1',
          conceptId: 'k1',
          baselineMasteryPercent: 50.0,
          baselineBand: CalculatedMasteryBand.developing,
          baselineComputedAt: t0,
          reassessmentMasteryPercent: 51.0,
          reassessmentBand: CalculatedMasteryBand.developing,
          reassessmentComputedAt: t1,
        ),
      );
      expect(unchanged.category, CalculatedImprovementCategory.unchanged);
      expect(unchanged.improvementDelta, 1.0);

      final declined = ImprovementAnalyticsEngine.evaluate(
        ImprovementEvidencePair(
          studentId: 's1',
          courseId: 'c1',
          conceptId: 'k1',
          baselineMasteryPercent: 60.0,
          baselineBand: CalculatedMasteryBand.developing,
          baselineComputedAt: t0,
          reassessmentMasteryPercent: 45.0,
          reassessmentBand: CalculatedMasteryBand.developing,
          reassessmentComputedAt: t1,
        ),
      );
      expect(declined.category, CalculatedImprovementCategory.declined);
      expect(declined.improvementDelta, -15.0);
    });

    test(
      'returns insufficientEvidence for missing baseline, mismatched identity, or inverted timestamps',
      () {
        final missing = ImprovementAnalyticsEngine.evaluate(
          ImprovementEvidencePair(
            studentId: 's1',
            courseId: 'c1',
            conceptId: 'k1',
            reassessmentMasteryPercent: 80.0,
            reassessmentBand: CalculatedMasteryBand.proficient,
            reassessmentComputedAt: t1,
          ),
        );
        expect(
          missing.category,
          CalculatedImprovementCategory.insufficientEvidence,
        );
        expect(missing.improvementDelta, isNull);

        final mismatchedStudent = ImprovementAnalyticsEngine.evaluate(
          ImprovementEvidencePair(
            studentId: 's1',
            courseId: 'c1',
            conceptId: 'k1',
            baselineStudentId: 's2',
            baselineMasteryPercent: 30.0,
            baselineBand: CalculatedMasteryBand.critical,
            baselineComputedAt: t0,
            reassessmentStudentId: 's1',
            reassessmentMasteryPercent: 80.0,
            reassessmentBand: CalculatedMasteryBand.proficient,
            reassessmentComputedAt: t1,
          ),
        );
        expect(
          mismatchedStudent.category,
          CalculatedImprovementCategory.insufficientEvidence,
        );

        final inverted = ImprovementAnalyticsEngine.evaluate(
          ImprovementEvidencePair(
            studentId: 's1',
            courseId: 'c1',
            conceptId: 'k1',
            baselineMasteryPercent: 30.0,
            baselineBand: CalculatedMasteryBand.critical,
            baselineComputedAt: t1,
            reassessmentMasteryPercent: 80.0,
            reassessmentBand: CalculatedMasteryBand.proficient,
            reassessmentComputedAt: t0,
          ),
        );
        expect(
          inverted.category,
          CalculatedImprovementCategory.insufficientEvidence,
        );
        expect(inverted.improvementDelta, isNull);
      },
    );
  });
}
