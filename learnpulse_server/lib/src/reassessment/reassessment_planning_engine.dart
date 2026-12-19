import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Candidate concept considered by [ReassessmentPlanningEngine].
class ReassessmentCandidate {
  final String conceptId;
  final String conceptName;
  final bool hasBaselineEvidence;
  final double? baselineMasteryPercent;
  final String? baselineSnapshotId;
  final bool isInRecoveryPlan;
  final bool hasCompletedRecoveryActivity;
  final bool isWeakConcept;

  const ReassessmentCandidate({
    required this.conceptId,
    required this.conceptName,
    required this.hasBaselineEvidence,
    this.baselineMasteryPercent,
    this.baselineSnapshotId,
    this.isInRecoveryPlan = false,
    this.hasCompletedRecoveryActivity = false,
    this.isWeakConcept = false,
  });
}

/// Directed prerequisite edge where [conceptId] depends on [prerequisiteConceptId].
class ReassessmentPrerequisiteEdge {
  final String conceptId;
  final String prerequisiteConceptId;

  const ReassessmentPrerequisiteEdge({
    required this.conceptId,
    required this.prerequisiteConceptId,
  });
}

/// Output produced by [ReassessmentPlanningEngine].
class ReassessmentPlanDraft {
  final String planningVersion;
  final String conceptSetFingerprint;
  final List<ReassessmentCandidate> orderedTargets;

  const ReassessmentPlanDraft({
    required this.planningVersion,
    required this.conceptSetFingerprint,
    required this.orderedTargets,
  });
}

/// Pure Dart, deterministic reassessment planning engine (version `1.0.0`).
///
/// Only selects concepts with valid baseline mastery evidence, prioritizes
/// concepts that underwent recovery, respects prerequisite DAG ordering, and
/// emits a stable SHA-256 fingerprint to prevent duplicate active reassessments.
abstract final class ReassessmentPlanningEngine {
  static const String planningVersion = '1.0.0';
  static const int maxConceptsPerReassessment = 8;

  static String computeConceptSetFingerprint({
    String? recoveryPlanId,
    required List<String> conceptIds,
  }) {
    final sorted = [...conceptIds]..sort();
    final payload =
        '$planningVersion|${recoveryPlanId ?? 'none'}|${sorted.join(',')}';
    return sha256.convert(utf8.encode(payload)).toString();
  }

  static ReassessmentPlanDraft plan({
    String? recoveryPlanId,
    required List<ReassessmentCandidate> candidates,
    required List<ReassessmentPrerequisiteEdge> prerequisiteEdges,
    int maxConcepts = maxConceptsPerReassessment,
  }) {
    final eligible = candidates
        .where(
          (c) =>
              c.hasBaselineEvidence &&
              c.baselineSnapshotId != null &&
              (c.isInRecoveryPlan || c.isWeakConcept),
        )
        .toList();

    if (eligible.isEmpty) {
      return ReassessmentPlanDraft(
        planningVersion: planningVersion,
        conceptSetFingerprint: computeConceptSetFingerprint(
          recoveryPlanId: recoveryPlanId,
          conceptIds: const [],
        ),
        orderedTargets: const [],
      );
    }

    final byId = {for (final c in eligible) c.conceptId: c};
    final eligibleIds = byId.keys.toSet();

    final prereqsOf = <String, Set<String>>{
      for (final id in eligibleIds) id: <String>{},
    };
    final dependentsOf = <String, Set<String>>{
      for (final id in eligibleIds) id: <String>{},
    };
    for (final edge in prerequisiteEdges) {
      if (!eligibleIds.contains(edge.conceptId) ||
          !eligibleIds.contains(edge.prerequisiteConceptId)) {
        continue;
      }
      if (edge.conceptId == edge.prerequisiteConceptId) continue;
      prereqsOf[edge.conceptId]!.add(edge.prerequisiteConceptId);
      dependentsOf[edge.prerequisiteConceptId]!.add(edge.conceptId);
    }

    int priorityBucket(String id) {
      final c = byId[id]!;
      if (c.hasCompletedRecoveryActivity) return 0;
      if (c.isInRecoveryPlan) return 1;
      return 2;
    }

    int compare(String a, String b) {
      final bucketCmp = priorityBucket(a).compareTo(priorityBucket(b));
      if (bucketCmp != 0) return bucketCmp;
      final depCmp = dependentsOf[b]!.length.compareTo(dependentsOf[a]!.length);
      if (depCmp != 0) return depCmp;
      final masteryA = byId[a]!.baselineMasteryPercent ?? 100.0;
      final masteryB = byId[b]!.baselineMasteryPercent ?? 100.0;
      final mCmp = masteryA.compareTo(masteryB);
      if (mCmp != 0) return mCmp;
      return byId[a]!.conceptName.compareTo(byId[b]!.conceptName);
    }

    // Kahn topological ordering with deterministic priority tie-breaking.
    final inDegree = {
      for (final id in eligibleIds) id: prereqsOf[id]!.length,
    };
    final ready = inDegree.entries
        .where((e) => e.value == 0)
        .map((e) => e.key)
        .toList();
    final orderedIds = <String>[];
    final placed = <String>{};

    while (ready.isNotEmpty) {
      ready.sort(compare);
      final current = ready.removeAt(0);
      if (!placed.add(current)) continue;
      orderedIds.add(current);
      for (final dep in dependentsOf[current]!) {
        inDegree[dep] = (inDegree[dep] ?? 1) - 1;
        if (inDegree[dep]! <= 0 && !placed.contains(dep)) {
          ready.add(dep);
        }
      }
    }
    if (orderedIds.length < eligibleIds.length) {
      final remaining = eligibleIds.where((id) => !placed.contains(id)).toList()
        ..sort(compare);
      orderedIds.addAll(remaining);
    }

    final limited = orderedIds
        .take(maxConcepts.clamp(1, maxConceptsPerReassessment))
        .map((id) => byId[id]!)
        .toList();

    return ReassessmentPlanDraft(
      planningVersion: planningVersion,
      conceptSetFingerprint: computeConceptSetFingerprint(
        recoveryPlanId: recoveryPlanId,
        conceptIds: limited.map((c) => c.conceptId).toList(),
      ),
      orderedTargets: limited,
    );
  }
}
