import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'mastery_calculation_engine.dart';

/// Outcome returned for a single concept recomputation.
class ConceptMasteryUpdate {
  final MasterySnapshot snapshot;
  final double? previousMasteryPercent;
  final MasteryBand? previousBand;

  const ConceptMasteryUpdate({
    required this.snapshot,
    this.previousMasteryPercent,
    this.previousBand,
  });

  bool get genuinelyImproved =>
      previousMasteryPercent != null &&
      snapshot.masteryPercent > previousMasteryPercent!;
}

/// Service persisting deterministic, auditable concept mastery snapshots and
/// exact per-item evidence weights inside a database transaction.
abstract final class MasteryService {
  /// Recomputes mastery snapshots for [conceptIds] belonging to [courseId]
  /// from all submitted & graded attempt evidence of [studentAuthUserId].
  static Future<List<ConceptMasteryUpdate>> recomputeForConcepts(
    Session session, {
    required Transaction transaction,
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
    required Set<UuidValue> conceptIds,
    required DateTime asOf,
  }) async {
    if (conceptIds.isEmpty) return const [];

    final assessments = await Assessment.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
      transaction: transaction,
    );
    if (assessments.isEmpty) return const [];
    final assessmentById = {for (final a in assessments) a.id!: a};

    final attempts = await AssessmentAttempt.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.assessmentId.inSet(assessmentById.keys.toSet()) &
          t.status.equals(AttemptStatus.submitted) &
          t.gradingStatus.equals(GradingStatus.graded),
      transaction: transaction,
    );
    if (attempts.isEmpty) return const [];
    final attemptById = {for (final att in attempts) att.id!: att};
    final attemptIds = attemptById.keys.toSet();

    final questions = await Question.db.find(
      session,
      where: (t) => t.courseId.equals(courseId) & t.conceptId.inSet(conceptIds),
      transaction: transaction,
    );
    if (questions.isEmpty) return const [];
    final questionById = {for (final q in questions) q.id!: q};
    final questionIds = questionById.keys.toSet();

    final links = await AssessmentQuestion.db.find(
      session,
      where: (t) =>
          t.assessmentId.inSet(assessmentById.keys.toSet()) &
          t.questionId.inSet(questionIds),
      transaction: transaction,
    );
    final marksByAssessmentAndQ = <String, double>{
      for (final l in links) '${l.assessmentId}:${l.questionId}': l.marks,
    };

    final answers = await AttemptAnswer.db.find(
      session,
      where: (t) =>
          t.attemptId.inSet(attemptIds) & t.questionId.inSet(questionIds),
      transaction: transaction,
    );

    final evidenceByConcept = <UuidValue, List<RawMasteryEvidence>>{};
    for (final ans in answers) {
      final q = questionById[ans.questionId];
      final conceptId = q?.conceptId;
      final attempt = attemptById[ans.attemptId];
      if (q == null || conceptId == null || attempt == null) continue;
      final assessment = assessmentById[attempt.assessmentId];
      if (assessment == null) continue;

      final maxMarks =
          marksByAssessmentAndQ['${assessment.id}:${q.id}'] ?? q.marks;
      evidenceByConcept
          .putIfAbsent(conceptId, () => <RawMasteryEvidence>[])
          .add(
            RawMasteryEvidence(
              attemptAnswerId: ans.id!.toString(),
              attemptId: attempt.id!.toString(),
              questionId: q.id!.toString(),
              awardedMarks: ans.awardedMarks ?? 0.0,
              maxMarks: maxMarks,
              difficulty: q.difficulty.name,
              assessmentType: assessment.type.name,
              evidenceTimestamp: attempt.submittedAt ?? asOf,
            ),
          );
    }

    final updates = <ConceptMasteryUpdate>[];
    for (final conceptId in conceptIds) {
      final conceptEvidence = evidenceByConcept[conceptId] ?? const [];
      if (conceptEvidence.isEmpty) continue;

      final result = MasteryCalculationEngine.calculate(
        evidence: conceptEvidence,
        asOf: asOf,
      );

      final previous = await MasterySnapshot.db.findFirstRow(
        session,
        where: (t) =>
            t.studentAuthUserId.equals(studentAuthUserId) &
            t.conceptId.equals(conceptId) &
            t.isLatest.equals(true),
        transaction: transaction,
      );

      if (previous != null) {
        await MasterySnapshot.db.updateRow(
          session,
          previous.copyWith(isLatest: false),
          transaction: transaction,
        );
      }

      final snapshot = await MasterySnapshot.db.insertRow(
        session,
        MasterySnapshot(
          studentAuthUserId: studentAuthUserId,
          courseId: courseId,
          conceptId: conceptId,
          masteryPercent: result.masteryPercent,
          confidence: result.confidence,
          band: _toMasteryBand(result.band),
          evidenceCount: result.evidenceCount,
          totalEvidenceWeight: result.totalEvidenceWeight,
          formulaVersion: result.formulaVersion,
          isLatest: true,
          computedAt: asOf,
        ),
        transaction: transaction,
      );

      if (result.weightedEvidence.isNotEmpty) {
        await MasteryEvidenceInput.db.insert(
          session,
          result.weightedEvidence
              .map(
                (w) => MasteryEvidenceInput(
                  snapshotId: snapshot.id!,
                  attemptAnswerId: UuidValue.fromString(w.raw.attemptAnswerId),
                  attemptId: UuidValue.fromString(w.raw.attemptId),
                  questionId: UuidValue.fromString(w.raw.questionId),
                  normalizedScore: w.normalizedScore,
                  difficultyWeight: w.difficultyWeight,
                  assessmentTypeWeight: w.assessmentTypeWeight,
                  recencyWeight: w.recencyWeight,
                  finalWeight: w.finalWeight,
                  evidenceTimestamp: w.raw.evidenceTimestamp,
                ),
              )
              .toList(),
          transaction: transaction,
        );
      }

      updates.add(
        ConceptMasteryUpdate(
          snapshot: snapshot,
          previousMasteryPercent: previous?.masteryPercent,
          previousBand: previous?.band,
        ),
      );
    }

    return updates;
  }

  /// Maps pure Dart [CalculatedMasteryBand] to generated [MasteryBand].
  static MasteryBand toMasteryBand(CalculatedMasteryBand band) =>
      _toMasteryBand(band);

  static MasteryBand _toMasteryBand(CalculatedMasteryBand band) =>
      switch (band) {
        CalculatedMasteryBand.mastered => MasteryBand.mastered,
        CalculatedMasteryBand.proficient => MasteryBand.proficient,
        CalculatedMasteryBand.developing => MasteryBand.developing,
        CalculatedMasteryBand.critical => MasteryBand.critical,
        CalculatedMasteryBand.unassessed => MasteryBand.unassessed,
      };
}
