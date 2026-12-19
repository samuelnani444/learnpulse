import 'package:learnpulse_server/src/diagnosis/knowledge_gap_diagnosis_engine.dart';
import 'package:learnpulse_server/src/mastery/mastery_calculation_engine.dart';
import 'package:learnpulse_server/src/recovery/recovery_guidance_service.dart';
import 'package:learnpulse_server/src/recovery/recovery_planning_engine.dart';
import 'package:test/test.dart';

void main() {
  group('RecoveryPlanningEngine', () {
    test(
      'returns empty activities when there are no active knowledge gaps',
      () {
        final plan = RecoveryPlanningEngine.buildPlan(
          courseCode: 'CS101',
          diagnosisVersion: '1.0.0',
          activeGaps: const [],
          prerequisiteEdges: const [],
          sourceRefs: const [],
          practiceAssessments: const [],
        );

        expect(plan.activities, isEmpty);
        expect(plan.orderedConceptIds, isEmpty);
        expect(plan.description, contains('No active knowledge gaps'));
      },
    );

    test(
      'orders weak foundational prerequisites ahead of dependent concepts',
      () {
        final gaps = const [
          RecoveryGapInput(
            gapId: 'g-loops',
            conceptId: 'loops',
            conceptName: 'Loops',
            masteryPercent: 20.0,
            band: CalculatedMasteryBand.critical,
            severity: DiagnosedGapSeverity.critical,
            diagnosisReason: 'Critical mastery in loops.',
            isPrerequisiteRelated: true,
            weakPrerequisiteConceptIds: ['cond', 'var'],
          ),
          RecoveryGapInput(
            gapId: 'g-cond',
            conceptId: 'cond',
            conceptName: 'Conditionals',
            masteryPercent: 48.0,
            band: CalculatedMasteryBand.developing,
            severity: DiagnosedGapSeverity.high,
            diagnosisReason: 'Developing mastery in conditionals.',
            isPrerequisiteRelated: true,
            weakPrerequisiteConceptIds: ['var'],
          ),
          RecoveryGapInput(
            gapId: 'g-var',
            conceptId: 'var',
            conceptName: 'Variables',
            masteryPercent: 30.0,
            band: CalculatedMasteryBand.critical,
            severity: DiagnosedGapSeverity.critical,
            diagnosisReason: 'Critical foundational mastery.',
            isPrerequisiteRelated: false,
          ),
        ];

        final plan = RecoveryPlanningEngine.buildPlan(
          courseCode: 'CS101',
          diagnosisVersion: '1.0.0',
          activeGaps: gaps,
          prerequisiteEdges: const [
            RecoveryPrerequisiteEdge(
              conceptId: 'cond',
              prerequisiteConceptId: 'var',
            ),
            RecoveryPrerequisiteEdge(
              conceptId: 'loops',
              prerequisiteConceptId: 'cond',
            ),
          ],
          sourceRefs: const [
            RecoverySourceRefInput(
              conceptId: 'var',
              documentId: 'doc-1',
              documentName: 'intro.pdf',
              chunkId: 'chunk-1',
              pageNumber: 3,
            ),
          ],
          practiceAssessments: const [
            RecoveryAssessmentInput(
              assessmentId: 'ass-1',
              title: 'Variables Practice',
              conceptIds: {'var'},
            ),
          ],
        );

        expect(plan.orderedConceptIds, ['var', 'cond', 'loops']);
        expect(plan.activities.first.conceptId, 'var');
        expect(
          plan.activities.first.activityType,
          PlannedActivityType.prerequisiteRecovery,
        );
        expect(
          plan.activities.any(
            (a) =>
                a.conceptId == 'var' &&
                a.activityType == PlannedActivityType.documentReading &&
                a.relatedDocumentId == 'doc-1' &&
                a.relatedDocumentChunkId == 'chunk-1' &&
                a.pageReference == 3,
          ),
          isTrue,
        );
        expect(
          plan.activities.any(
            (a) =>
                a.conceptId == 'var' &&
                a.activityType == PlannedActivityType.practiceQuiz &&
                a.relatedAssessmentId == 'ass-1',
          ),
          isTrue,
        );
        // Missing docs / assessments for loops produce honest fallbacks with null IDs.
        final loopsReview = plan.activities.firstWhere(
          (a) =>
              a.conceptId == 'loops' &&
              a.activityType == PlannedActivityType.conceptReview,
        );
        expect(loopsReview.relatedDocumentId, isNull);
        expect(loopsReview.description, contains('No course PDF excerpt'));
        final loopsPrep = plan.activities.firstWhere(
          (a) =>
              a.conceptId == 'loops' &&
              a.activityType == PlannedActivityType.assessmentPreparation,
        );
        expect(loopsPrep.relatedAssessmentId, isNull);
        expect(
          loopsPrep.description,
          contains('No published practice assessment'),
        );
      },
    );

    test(
      'produces identical diagnosis fingerprints regardless of input order',
      () {
        const g1 = RecoveryGapInput(
          gapId: 'g1',
          conceptId: 'a',
          conceptName: 'A',
          masteryPercent: 30.0,
          band: CalculatedMasteryBand.critical,
          severity: DiagnosedGapSeverity.critical,
          diagnosisReason: 'r1',
          isPrerequisiteRelated: false,
        );
        const g2 = RecoveryGapInput(
          gapId: 'g2',
          conceptId: 'b',
          conceptName: 'B',
          masteryPercent: 55.0,
          band: CalculatedMasteryBand.developing,
          severity: DiagnosedGapSeverity.medium,
          diagnosisReason: 'r2',
          isPrerequisiteRelated: false,
        );

        final fp1 = RecoveryPlanningEngine.computeDiagnosisFingerprint(
          diagnosisVersion: '1.0.0',
          gaps: const [g1, g2],
        );
        final fp2 = RecoveryPlanningEngine.computeDiagnosisFingerprint(
          diagnosisVersion: '1.0.0',
          gaps: const [g2, g1],
        );
        expect(fp1, fp2);
      },
    );
  });

  group('RecoveryGuidanceService.validateGuidanceJson', () {
    test('accepts valid grounded items and drops unknown concept IDs', () {
      final parsed = RecoveryGuidanceService.validateGuidanceJson(
        rawJson: '''
        {
          "guidance": [
            {
              "conceptId": "c1",
              "explanation": "Variables store named values in memory.",
              "instructions": "Practice declaring and reassigning three variables."
            },
            {
              "conceptId": "invented-id",
              "explanation": "Should be ignored.",
              "instructions": "Should be ignored."
            }
          ]
        }
        ''',
        allowedConceptIds: {'c1'},
      );

      expect(parsed.keys, ['c1']);
      expect(parsed['c1']!.explanation, contains('named values'));
    });

    test('throws on malformed JSON or missing guidance array', () {
      expect(
        () => RecoveryGuidanceService.validateGuidanceJson(
          rawJson: '{bad json',
          allowedConceptIds: {'c1'},
        ),
        throwsFormatException,
      );
      expect(
        () => RecoveryGuidanceService.validateGuidanceJson(
          rawJson: '{"items": []}',
          allowedConceptIds: {'c1'},
        ),
        throwsFormatException,
      );
    });

    test('drops oversized AI guidance strings', () {
      final huge = 'x' * (RecoveryGuidanceService.maxExplanationChars + 50);
      final parsed = RecoveryGuidanceService.validateGuidanceJson(
        rawJson:
            '{"guidance":[{"conceptId":"c1","explanation":"$huge","instructions":"ok"}]}',
        allowedConceptIds: {'c1'},
      );
      expect(parsed, isEmpty);
    });
  });
}
