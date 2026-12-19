import '../mastery/mastery_calculation_engine.dart';

/// Pure Dart severity level matching generated `GapSeverity`.
enum DiagnosedGapSeverity { critical, high, medium, low }

/// Immutable approved concept input for [KnowledgeGapDiagnosisEngine].
class DiagnosisConceptInput {
  final String conceptId;
  final String name;
  final bool isApproved;

  const DiagnosisConceptInput({
    required this.conceptId,
    required this.name,
    this.isApproved = true,
  });
}

/// Immutable directed edge where [conceptId] depends on [prerequisiteConceptId].
class DiagnosisPrerequisiteEdge {
  final String? edgeId;
  final String conceptId;
  final String prerequisiteConceptId;

  const DiagnosisPrerequisiteEdge({
    this.edgeId,
    required this.conceptId,
    required this.prerequisiteConceptId,
  });
}

/// Immutable latest mastery snapshot input for a single concept.
class DiagnosisMasteryInput {
  final String snapshotId;
  final String conceptId;
  final double masteryPercent;
  final double confidence;
  final CalculatedMasteryBand band;
  final int evidenceCount;
  final DateTime computedAt;

  const DiagnosisMasteryInput({
    required this.snapshotId,
    required this.conceptId,
    required this.masteryPercent,
    required this.confidence,
    required this.band,
    required this.evidenceCount,
    required this.computedAt,
  });
}

/// Verified upstream weak prerequisite linked to a diagnosed concept gap.
class DiagnosedPrerequisiteLink {
  final String prerequisiteConceptId;
  final String prerequisiteConceptName;
  final String dependentConceptId;
  final String dependentConceptName;
  final String? edgeId;
  final CalculatedMasteryBand prerequisiteBand;
  final bool isDirect;
  final String reason;

  const DiagnosedPrerequisiteLink({
    required this.prerequisiteConceptId,
    required this.prerequisiteConceptName,
    required this.dependentConceptId,
    required this.dependentConceptName,
    this.edgeId,
    required this.prerequisiteBand,
    required this.isDirect,
    required this.reason,
  });
}

/// Diagnosed active knowledge gap produced deterministically for one concept.
class DiagnosedGap {
  final String conceptId;
  final String conceptName;
  final String snapshotId;
  final double masteryPercent;
  final double confidence;
  final CalculatedMasteryBand band;
  final DiagnosedGapSeverity severity;
  final String diagnosisReason;
  final bool isPrerequisiteRelated;
  final int evidenceCount;
  final int downstreamDependentCount;
  final DateTime evidenceTimestamp;
  final List<DiagnosedPrerequisiteLink> prerequisiteLinks;

  const DiagnosedGap({
    required this.conceptId,
    required this.conceptName,
    required this.snapshotId,
    required this.masteryPercent,
    required this.confidence,
    required this.band,
    required this.severity,
    required this.diagnosisReason,
    required this.isPrerequisiteRelated,
    required this.evidenceCount,
    required this.downstreamDependentCount,
    required this.evidenceTimestamp,
    required this.prerequisiteLinks,
  });
}

/// Approved concept lacking mastery evidence (not classified as a failed gap).
class UnassessedConceptDiagnosis {
  final String conceptId;
  final String conceptName;
  final String reason;

  const UnassessedConceptDiagnosis({
    required this.conceptId,
    required this.conceptName,
    required this.reason,
  });
}

/// Complete deterministic diagnosis result for a student in one course.
class KnowledgeGapDiagnosisResult {
  final String algorithmVersion;
  final List<DiagnosedGap> activeGaps;
  final List<UnassessedConceptDiagnosis> unassessedConcepts;
  final Set<String> resolvedConceptIds;

  const KnowledgeGapDiagnosisResult({
    required this.algorithmVersion,
    required this.activeGaps,
    required this.unassessedConcepts,
    required this.resolvedConceptIds,
  });
}

/// Pure Dart, deterministic knowledge gap diagnosis engine (version `1.0.0`).
///
/// Uses only approved course concepts, verified prerequisite DAG edges, and
/// persisted mastery snapshots. Never invents mastery scores or presents
/// possible prerequisite influence as proven causation.
abstract final class KnowledgeGapDiagnosisEngine {
  static const String algorithmVersion = '1.0.0';
  static const double lowConfidenceThreshold = 0.60;
  static const double criticalConfidenceUpgradeThreshold = 0.40;
  static const String unassessedReason =
      'There is not enough assessment evidence to determine mastery.';

  static KnowledgeGapDiagnosisResult diagnose({
    required List<DiagnosisConceptInput> concepts,
    required List<DiagnosisPrerequisiteEdge> edges,
    required List<DiagnosisMasteryInput> latestSnapshots,
  }) {
    final approvedConcepts = {
      for (final c in concepts)
        if (c.isApproved) c.conceptId: c,
    };

    final snapshotByConcept = <String, DiagnosisMasteryInput>{};
    for (final s in latestSnapshots) {
      if (approvedConcepts.containsKey(s.conceptId)) {
        snapshotByConcept[s.conceptId] = s;
      }
    }

    // Build adjacency maps strictly over approved concepts.
    final prereqEdgesByConcept = <String, List<DiagnosisPrerequisiteEdge>>{};
    final dependentsByPrereq = <String, Set<String>>{};
    for (final edge in edges) {
      if (!approvedConcepts.containsKey(edge.conceptId) ||
          !approvedConcepts.containsKey(edge.prerequisiteConceptId)) {
        continue;
      }
      if (edge.conceptId == edge.prerequisiteConceptId) continue;
      prereqEdgesByConcept
          .putIfAbsent(edge.conceptId, () => <DiagnosisPrerequisiteEdge>[])
          .add(edge);
      dependentsByPrereq
          .putIfAbsent(edge.prerequisiteConceptId, () => <String>{})
          .add(edge.conceptId);
    }

    final activeGaps = <DiagnosedGap>[];
    final unassessed = <UnassessedConceptDiagnosis>[];
    final resolved = <String>{};

    for (final concept in approvedConcepts.values) {
      final snap = snapshotByConcept[concept.conceptId];
      if (snap == null ||
          snap.band == CalculatedMasteryBand.unassessed ||
          snap.evidenceCount <= 0) {
        unassessed.add(
          UnassessedConceptDiagnosis(
            conceptId: concept.conceptId,
            conceptName: concept.name,
            reason: unassessedReason,
          ),
        );
        continue;
      }

      final weakPrereqs = _collectUpstreamWeakPrerequisites(
        conceptId: concept.conceptId,
        conceptName: concept.name,
        approvedConcepts: approvedConcepts,
        prereqEdgesByConcept: prereqEdgesByConcept,
        snapshotByConcept: snapshotByConcept,
      );
      final downstreamCount = _countDownstreamDependents(
        concept.conceptId,
        dependentsByPrereq,
      );
      final hasWeakPrereq = weakPrereqs.isNotEmpty;
      final isLowConfidence = snap.confidence < lowConfidenceThreshold;

      switch (snap.band) {
        case CalculatedMasteryBand.mastered:
          resolved.add(concept.conceptId);
          break;
        case CalculatedMasteryBand.proficient:
          if (!hasWeakPrereq) {
            resolved.add(concept.conceptId);
            break;
          }
          final reason = _buildReason(
            band: snap.band,
            isLowConfidence: isLowConfidence,
            weakPrereqs: weakPrereqs,
            downstreamCount: downstreamCount,
          );
          activeGaps.add(
            DiagnosedGap(
              conceptId: concept.conceptId,
              conceptName: concept.name,
              snapshotId: snap.snapshotId,
              masteryPercent: snap.masteryPercent,
              confidence: snap.confidence,
              band: snap.band,
              severity: DiagnosedGapSeverity.low,
              diagnosisReason: reason,
              isPrerequisiteRelated: true,
              evidenceCount: snap.evidenceCount,
              downstreamDependentCount: downstreamCount,
              evidenceTimestamp: snap.computedAt,
              prerequisiteLinks: weakPrereqs,
            ),
          );
          break;
        case CalculatedMasteryBand.developing:
          final severity = downstreamCount > 0
              ? DiagnosedGapSeverity.high
              : DiagnosedGapSeverity.medium;
          final reason = _buildReason(
            band: snap.band,
            isLowConfidence: isLowConfidence,
            weakPrereqs: weakPrereqs,
            downstreamCount: downstreamCount,
          );
          activeGaps.add(
            DiagnosedGap(
              conceptId: concept.conceptId,
              conceptName: concept.name,
              snapshotId: snap.snapshotId,
              masteryPercent: snap.masteryPercent,
              confidence: snap.confidence,
              band: snap.band,
              severity: severity,
              diagnosisReason: reason,
              isPrerequisiteRelated: hasWeakPrereq,
              evidenceCount: snap.evidenceCount,
              downstreamDependentCount: downstreamCount,
              evidenceTimestamp: snap.computedAt,
              prerequisiteLinks: weakPrereqs,
            ),
          );
          break;
        case CalculatedMasteryBand.critical:
          final severity =
              (snap.confidence >= criticalConfidenceUpgradeThreshold ||
                  downstreamCount > 0)
              ? DiagnosedGapSeverity.critical
              : DiagnosedGapSeverity.high;
          final reason = _buildReason(
            band: snap.band,
            isLowConfidence: isLowConfidence,
            weakPrereqs: weakPrereqs,
            downstreamCount: downstreamCount,
          );
          activeGaps.add(
            DiagnosedGap(
              conceptId: concept.conceptId,
              conceptName: concept.name,
              snapshotId: snap.snapshotId,
              masteryPercent: snap.masteryPercent,
              confidence: snap.confidence,
              band: snap.band,
              severity: severity,
              diagnosisReason: reason,
              isPrerequisiteRelated: hasWeakPrereq,
              evidenceCount: snap.evidenceCount,
              downstreamDependentCount: downstreamCount,
              evidenceTimestamp: snap.computedAt,
              prerequisiteLinks: weakPrereqs,
            ),
          );
          break;
        case CalculatedMasteryBand.unassessed:
          unassessed.add(
            UnassessedConceptDiagnosis(
              conceptId: concept.conceptId,
              conceptName: concept.name,
              reason: unassessedReason,
            ),
          );
          break;
      }
    }

    activeGaps.sort((a, b) {
      final sevCompare = _severityRank(a.severity).compareTo(
        _severityRank(b.severity),
      );
      if (sevCompare != 0) return sevCompare;
      // Foundational bottlenecks before leaf concepts at equal severity.
      final depCompare = b.downstreamDependentCount.compareTo(
        a.downstreamDependentCount,
      );
      if (depCompare != 0) return depCompare;
      final masteryCompare = a.masteryPercent.compareTo(b.masteryPercent);
      if (masteryCompare != 0) return masteryCompare;
      return a.conceptName.compareTo(b.conceptName);
    });

    unassessed.sort((a, b) => a.conceptName.compareTo(b.conceptName));

    return KnowledgeGapDiagnosisResult(
      algorithmVersion: algorithmVersion,
      activeGaps: activeGaps,
      unassessedConcepts: unassessed,
      resolvedConceptIds: resolved,
    );
  }

  /// Safe cycle-guarded BFS over upstream prerequisite edges. Each weak
  /// upstream concept is reported at most once (preferring direct edge depth).
  static List<DiagnosedPrerequisiteLink> _collectUpstreamWeakPrerequisites({
    required String conceptId,
    required String conceptName,
    required Map<String, DiagnosisConceptInput> approvedConcepts,
    required Map<String, List<DiagnosisPrerequisiteEdge>> prereqEdgesByConcept,
    required Map<String, DiagnosisMasteryInput> snapshotByConcept,
  }) {
    final visited = <String>{conceptId};
    final reported = <String>{};
    final queue = <({String id, int depth, String? edgeId})>[];

    for (final edge in prereqEdgesByConcept[conceptId] ?? const []) {
      if (visited.add(edge.prerequisiteConceptId)) {
        queue.add((
          id: edge.prerequisiteConceptId,
          depth: 1,
          edgeId: edge.edgeId,
        ));
      }
    }

    final links = <DiagnosedPrerequisiteLink>[];
    var head = 0;
    while (head < queue.length) {
      final current = queue[head++];
      final prereqConcept = approvedConcepts[current.id];
      final prereqSnap = snapshotByConcept[current.id];

      if (prereqConcept != null &&
          prereqSnap != null &&
          (prereqSnap.band == CalculatedMasteryBand.critical ||
              prereqSnap.band == CalculatedMasteryBand.developing) &&
          reported.add(current.id)) {
        final isDirect = current.depth == 1;
        final bandLabel = prereqSnap.band == CalculatedMasteryBand.critical
            ? 'critical'
            : 'developing';
        final scopeLabel = isDirect
            ? 'direct prerequisite'
            : 'foundational prerequisite';
        links.add(
          DiagnosedPrerequisiteLink(
            prerequisiteConceptId: prereqConcept.conceptId,
            prerequisiteConceptName: prereqConcept.name,
            dependentConceptId: conceptId,
            dependentConceptName: conceptName,
            edgeId: isDirect ? current.edgeId : null,
            prerequisiteBand: prereqSnap.band,
            isDirect: isDirect,
            reason:
                '$conceptName may be affected because $scopeLabel '
                '${prereqConcept.name} has $bandLabel mastery.',
          ),
        );
      }

      for (final upstream in prereqEdgesByConcept[current.id] ?? const []) {
        if (visited.add(upstream.prerequisiteConceptId)) {
          queue.add((
            id: upstream.prerequisiteConceptId,
            depth: current.depth + 1,
            edgeId: upstream.edgeId,
          ));
        }
      }
    }

    links.sort((a, b) {
      if (a.isDirect != b.isDirect) return a.isDirect ? -1 : 1;
      return a.prerequisiteConceptName.compareTo(b.prerequisiteConceptName);
    });
    return links;
  }

  /// Counts unique downstream approved concepts reachable from [conceptId].
  static int _countDownstreamDependents(
    String conceptId,
    Map<String, Set<String>> dependentsByPrereq,
  ) {
    final visited = <String>{conceptId};
    final stack = <String>[conceptId];
    var count = 0;

    while (stack.isNotEmpty) {
      final current = stack.removeLast();
      for (final dep in dependentsByPrereq[current] ?? const <String>{}) {
        if (visited.add(dep)) {
          count++;
          stack.add(dep);
        }
      }
    }
    return count;
  }

  static String _buildReason({
    required CalculatedMasteryBand band,
    required bool isLowConfidence,
    required List<DiagnosedPrerequisiteLink> weakPrereqs,
    required int downstreamCount,
  }) {
    final buffer = StringBuffer();
    switch (band) {
      case CalculatedMasteryBand.critical:
        buffer.write(
          'This concept has a critical mastery level based on recent assessment evidence.',
        );
        break;
      case CalculatedMasteryBand.developing:
        buffer.write(
          'This concept has developing mastery and is a strong candidate for targeted recovery.',
        );
        break;
      case CalculatedMasteryBand.proficient:
        buffer.write(
          'This concept is currently proficient, but may require revision because one or more prerequisites show weak mastery.',
        );
        break;
      case CalculatedMasteryBand.mastered:
      case CalculatedMasteryBand.unassessed:
        buffer.write(unassessedReason);
        break;
    }

    if (weakPrereqs.isNotEmpty && band != CalculatedMasteryBand.proficient) {
      final first = weakPrereqs.first;
      final scope = first.isDirect
          ? 'prerequisite'
          : 'foundational prerequisite';
      final prereqBand =
          first.prerequisiteBand == CalculatedMasteryBand.critical
          ? 'critical'
          : 'developing';
      if (weakPrereqs.length == 1) {
        buffer.write(
          ' It may also be affected because $scope ${first.prerequisiteConceptName} has $prereqBand mastery.',
        );
      } else {
        buffer.write(
          ' It may also be affected because ${weakPrereqs.length} prerequisites (including ${first.prerequisiteConceptName}) show weak mastery.',
        );
      }
    }

    if (downstreamCount > 0 &&
        (band == CalculatedMasteryBand.critical ||
            band == CalculatedMasteryBand.developing)) {
      final noun = downstreamCount == 1 ? 'concept depends' : 'concepts depend';
      buffer.write(
        ' Strengthening this foundation supports $downstreamCount downstream $noun on it.',
      );
    }

    if (isLowConfidence) {
      buffer.write(
        ' Evidence confidence is currently low; additional practice or assessment is recommended.',
      );
    }

    return buffer.toString();
  }

  static int _severityRank(DiagnosedGapSeverity severity) => switch (severity) {
    DiagnosedGapSeverity.critical => 0,
    DiagnosedGapSeverity.high => 1,
    DiagnosedGapSeverity.medium => 2,
    DiagnosedGapSeverity.low => 3,
  };
}
