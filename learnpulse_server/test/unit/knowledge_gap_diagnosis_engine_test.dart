import 'package:learnpulse_server/src/diagnosis/knowledge_gap_diagnosis_engine.dart';
import 'package:learnpulse_server/src/mastery/mastery_calculation_engine.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 19, 12, 0);

  DiagnosisMasteryInput snap(
    String conceptId,
    double mastery,
    double confidence,
    CalculatedMasteryBand band, {
    int evidenceCount = 3,
  }) => DiagnosisMasteryInput(
    snapshotId: 'snap-$conceptId',
    conceptId: conceptId,
    masteryPercent: mastery,
    confidence: confidence,
    band: band,
    evidenceCount: evidenceCount,
    computedAt: now,
  );

  group('KnowledgeGapDiagnosisEngine', () {
    test(
      'classifies unassessed concepts without treating them as failed gaps',
      () {
        final result = KnowledgeGapDiagnosisEngine.diagnose(
          concepts: const [
            DiagnosisConceptInput(conceptId: 'c1', name: 'Variables'),
            DiagnosisConceptInput(
              conceptId: 'c2',
              name: 'Draft Topic',
              isApproved: false,
            ),
          ],
          edges: const [],
          latestSnapshots: const [],
        );

        expect(result.activeGaps, isEmpty);
        expect(result.resolvedConceptIds, isEmpty);
        expect(result.unassessedConcepts, hasLength(1));
        expect(result.unassessedConcepts.first.conceptId, 'c1');
        expect(
          result.unassessedConcepts.first.reason,
          contains('not enough assessment evidence'),
        );
      },
    );

    test(
      'distinguishes critical, developing, proficient, and mastered bands',
      () {
        final result = KnowledgeGapDiagnosisEngine.diagnose(
          concepts: const [
            DiagnosisConceptInput(conceptId: 'c-crit', name: 'Recursion'),
            DiagnosisConceptInput(conceptId: 'c-dev', name: 'Loops'),
            DiagnosisConceptInput(conceptId: 'c-prof', name: 'Functions'),
            DiagnosisConceptInput(conceptId: 'c-mast', name: 'Variables'),
          ],
          edges: const [],
          latestSnapshots: [
            snap('c-crit', 25.0, 0.70, CalculatedMasteryBand.critical),
            snap('c-dev', 55.0, 0.70, CalculatedMasteryBand.developing),
            snap('c-prof', 78.0, 0.70, CalculatedMasteryBand.proficient),
            snap('c-mast', 92.0, 0.80, CalculatedMasteryBand.mastered),
          ],
        );

        expect(result.activeGaps.map((g) => g.conceptId).toList(), [
          'c-crit',
          'c-dev',
        ]);
        expect(result.activeGaps[0].severity, DiagnosedGapSeverity.critical);
        expect(result.activeGaps[1].severity, DiagnosedGapSeverity.medium);
        expect(result.resolvedConceptIds, containsAll(['c-prof', 'c-mast']));
      },
    );

    test(
      'low-confidence critical leaf concept gets high severity and caveat',
      () {
        final result = KnowledgeGapDiagnosisEngine.diagnose(
          concepts: const [
            DiagnosisConceptInput(conceptId: 'c1', name: 'Graphs'),
          ],
          edges: const [],
          latestSnapshots: [
            snap(
              'c1',
              20.0,
              0.25,
              CalculatedMasteryBand.critical,
              evidenceCount: 1,
            ),
          ],
        );

        final gap = result.activeGaps.single;
        expect(gap.severity, DiagnosedGapSeverity.high);
        expect(gap.diagnosisReason, contains('confidence is currently low'));
      },
    );

    test(
      'detects direct and indirect weak prerequisites without double counting or proven-cause claims',
      () {
        // Variables -> Data Types -> Conditionals -> Loops
        final result = KnowledgeGapDiagnosisEngine.diagnose(
          concepts: const [
            DiagnosisConceptInput(conceptId: 'var', name: 'Variables'),
            DiagnosisConceptInput(conceptId: 'types', name: 'Data Types'),
            DiagnosisConceptInput(conceptId: 'cond', name: 'Conditionals'),
            DiagnosisConceptInput(conceptId: 'loops', name: 'Loops'),
          ],
          edges: const [
            DiagnosisPrerequisiteEdge(
              edgeId: 'e1',
              conceptId: 'types',
              prerequisiteConceptId: 'var',
            ),
            DiagnosisPrerequisiteEdge(
              edgeId: 'e2',
              conceptId: 'cond',
              prerequisiteConceptId: 'types',
            ),
            DiagnosisPrerequisiteEdge(
              edgeId: 'e3',
              conceptId: 'loops',
              prerequisiteConceptId: 'cond',
            ),
            // Alternate longer path from Loops to Variables (diamond check)
            DiagnosisPrerequisiteEdge(
              edgeId: 'e4',
              conceptId: 'loops',
              prerequisiteConceptId: 'types',
            ),
          ],
          latestSnapshots: [
            snap('var', 30.0, 0.65, CalculatedMasteryBand.critical),
            snap('types', 72.0, 0.65, CalculatedMasteryBand.proficient),
            snap('cond', 50.0, 0.65, CalculatedMasteryBand.developing),
            snap('loops', 32.0, 0.65, CalculatedMasteryBand.critical),
          ],
        );

        final loopsGap = result.activeGaps.firstWhere(
          (g) => g.conceptId == 'loops',
        );
        expect(loopsGap.isPrerequisiteRelated, isTrue);
        // Reports Conditionals (direct) and Variables (indirect) exactly once.
        expect(
          loopsGap.prerequisiteLinks
              .map((l) => l.prerequisiteConceptId)
              .toList(),
          ['cond', 'var'],
        );
        expect(loopsGap.prerequisiteLinks.first.isDirect, isTrue);
        expect(loopsGap.prerequisiteLinks.last.isDirect, isFalse);
        expect(loopsGap.diagnosisReason, contains('may also be affected'));

        // Proficient Data Types gets advisory low gap because its prerequisite is critical.
        final typesGap = result.activeGaps.firstWhere(
          (g) => g.conceptId == 'types',
        );
        expect(typesGap.severity, DiagnosedGapSeverity.low);
        expect(typesGap.isPrerequisiteRelated, isTrue);

        // Foundational developing Conditionals has downstream dependent -> high severity.
        final condGap = result.activeGaps.firstWhere(
          (g) => g.conceptId == 'cond',
        );
        expect(condGap.severity, DiagnosedGapSeverity.high);
      },
    );

    test('handles cycles defensively without infinite recursion', () {
      final result = KnowledgeGapDiagnosisEngine.diagnose(
        concepts: const [
          DiagnosisConceptInput(conceptId: 'a', name: 'A'),
          DiagnosisConceptInput(conceptId: 'b', name: 'B'),
        ],
        edges: const [
          DiagnosisPrerequisiteEdge(conceptId: 'a', prerequisiteConceptId: 'b'),
          DiagnosisPrerequisiteEdge(conceptId: 'b', prerequisiteConceptId: 'a'),
        ],
        latestSnapshots: [
          snap('a', 30.0, 0.70, CalculatedMasteryBand.critical),
          snap('b', 45.0, 0.70, CalculatedMasteryBand.developing),
        ],
      );

      expect(result.activeGaps, hasLength(2));
    });

    test(
      'is deterministic across repeated calls and excludes unapproved concepts',
      () {
        final concepts = const [
          DiagnosisConceptInput(conceptId: 'c1', name: 'Arrays'),
          DiagnosisConceptInput(
            conceptId: 'c2',
            name: 'Unapproved',
            isApproved: false,
          ),
        ];
        final snapshots = [
          snap('c1', 35.0, 0.70, CalculatedMasteryBand.critical),
          snap('c2', 10.0, 0.90, CalculatedMasteryBand.critical),
        ];

        final r1 = KnowledgeGapDiagnosisEngine.diagnose(
          concepts: concepts,
          edges: const [],
          latestSnapshots: snapshots,
        );
        final r2 = KnowledgeGapDiagnosisEngine.diagnose(
          concepts: concepts,
          edges: const [],
          latestSnapshots: snapshots,
        );

        expect(r1.activeGaps.map((g) => g.conceptId).toList(), ['c1']);
        expect(r2.activeGaps.map((g) => g.conceptId).toList(), ['c1']);
        expect(
          r1.activeGaps.single.diagnosisReason,
          r2.activeGaps.single.diagnosisReason,
        );
      },
    );
  });
}
