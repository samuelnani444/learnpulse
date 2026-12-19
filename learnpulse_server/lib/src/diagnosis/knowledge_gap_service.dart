import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../generated/protocol.dart';
import '../mastery/mastery_calculation_engine.dart';
import 'knowledge_gap_diagnosis_engine.dart';

/// Persists and queries deterministic knowledge gap diagnoses while enforcing
/// strict role, enrollment, and teacher course-ownership authorization.
abstract final class KnowledgeGapService {
  static Future<void> _requireStudent(
    Session session,
    UuidValue authUserId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, authUserId);
    if (role != AppRole.student) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.forbidden,
        message: 'This operation is restricted to student accounts.',
      );
    }
  }

  static Future<Course> _requireStudentEnrolledCourse(
    Session session,
    UuidValue studentAuthUserId,
    UuidValue courseId,
  ) async {
    await _requireStudent(session, studentAuthUserId);
    final course = await Course.db.findById(session, courseId);
    if (course == null || !course.isPublished) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    final enrollment = await CourseEnrollment.db.findFirstRow(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(EnrollmentStatus.active),
    );
    if (enrollment == null) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.notEnrolled,
        message: 'You are not actively enrolled in this course.',
      );
    }
    return course;
  }

  static Future<Course> _requireTeacherOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, teacherAuthUserId);
    if (role != AppRole.teacher) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.forbidden,
        message: 'This operation is restricted to teacher accounts.',
      );
    }
    final course = await Course.db.findById(session, courseId);
    if (course == null) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    if (course.instructorAuthUserId != teacherAuthUserId) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.forbidden,
        message: 'You do not own this course.',
      );
    }
    return course;
  }

  /// Runs deterministic knowledge gap diagnosis for [studentAuthUserId] in
  /// [courseId], updating existing active/recovering gaps idempotently and
  /// resolving gaps supported by new mastery evidence without deleting history.
  static Future<DiagnosisSummaryDto> diagnoseMyCourse(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    final now = DateTime.now().toUtc();

    await session.db.transaction((tx) async {
      await _recomputeInTransaction(
        session,
        transaction: tx,
        studentAuthUserId: studentAuthUserId,
        courseId: courseId,
        asOf: now,
      );
    });

    return _buildSummary(session, studentAuthUserId, course);
  }

  /// Internal helper allowing callers (e.g. assessment grading) to refresh
  /// diagnosis atomically inside an existing transaction.
  static Future<void> recomputeInTransaction(
    Session session, {
    required Transaction transaction,
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
    required DateTime asOf,
  }) => _recomputeInTransaction(
    session,
    transaction: transaction,
    studentAuthUserId: studentAuthUserId,
    courseId: courseId,
    asOf: asOf,
  );

  static Future<void> _recomputeInTransaction(
    Session session, {
    required Transaction transaction,
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
    required DateTime asOf,
  }) async {
    final concepts = await Concept.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) & t.status.equals(ConceptStatus.approved),
      transaction: transaction,
    );
    final conceptById = {for (final c in concepts) c.id!: c};
    final conceptIds = conceptById.keys.toSet();

    final edges = conceptIds.isEmpty
        ? const <ConceptPrerequisite>[]
        : await ConceptPrerequisite.db.find(
            session,
            where: (t) => t.courseId.equals(courseId),
            transaction: transaction,
          );

    final snapshots = conceptIds.isEmpty
        ? const <MasterySnapshot>[]
        : await MasterySnapshot.db.find(
            session,
            where: (t) =>
                t.studentAuthUserId.equals(studentAuthUserId) &
                t.courseId.equals(courseId) &
                t.isLatest.equals(true),
            transaction: transaction,
          );
    final snapshotByConcept = {for (final s in snapshots) s.conceptId: s};

    final result = KnowledgeGapDiagnosisEngine.diagnose(
      concepts: concepts
          .map(
            (c) => DiagnosisConceptInput(
              conceptId: c.id!.toString(),
              name: c.normalizedName,
              isApproved: c.status == ConceptStatus.approved,
            ),
          )
          .toList(),
      edges: edges
          .map(
            (e) => DiagnosisPrerequisiteEdge(
              edgeId: e.id?.toString(),
              conceptId: e.conceptId.toString(),
              prerequisiteConceptId: e.prerequisiteConceptId.toString(),
            ),
          )
          .toList(),
      latestSnapshots: snapshots
          .map(
            (s) => DiagnosisMasteryInput(
              snapshotId: s.id!.toString(),
              conceptId: s.conceptId.toString(),
              masteryPercent: s.masteryPercent,
              confidence: s.confidence,
              band: _toCalculatedBand(s.band),
              evidenceCount: s.evidenceCount,
              computedAt: s.computedAt,
            ),
          )
          .toList(),
    );

    final existingOpenGaps = await KnowledgeGap.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          (t.status.equals(GapStatus.active) |
              t.status.equals(GapStatus.recovering)),
      transaction: transaction,
    );
    final openByConcept = <UuidValue, KnowledgeGap>{};
    for (final gap in existingOpenGaps) {
      openByConcept.putIfAbsent(gap.conceptId, () => gap);
    }

    // 1. Upsert active gaps without duplicating open rows for the same concept.
    for (final diag in result.activeGaps) {
      final conceptId = UuidValue.fromString(diag.conceptId);
      final severity = _toGapSeverity(diag.severity);
      final band = _toMasteryBand(diag.band);
      final existing = openByConcept.remove(conceptId);

      final KnowledgeGap persistedGap;
      if (existing != null) {
        persistedGap = await KnowledgeGap.db.updateRow(
          session,
          existing.copyWith(
            masteryPercent: diag.masteryPercent,
            confidence: diag.confidence,
            band: band,
            severity: severity,
            diagnosisReason: diag.diagnosisReason,
            isPrerequisiteRelated: diag.isPrerequisiteRelated,
            isUnassessed: false,
            evidenceCount: diag.evidenceCount,
            algorithmVersion: result.algorithmVersion,
            updatedAt: asOf,
          ),
          transaction: transaction,
        );
        // Replace derived links & evidence for the active record idempotently.
        await KnowledgeGapRelationship.db.deleteWhere(
          session,
          where: (t) => t.knowledgeGapId.equals(persistedGap.id!),
          transaction: transaction,
        );
        await KnowledgeGapEvidence.db.deleteWhere(
          session,
          where: (t) => t.knowledgeGapId.equals(persistedGap.id!),
          transaction: transaction,
        );
      } else {
        persistedGap = await KnowledgeGap.db.insertRow(
          session,
          KnowledgeGap(
            studentAuthUserId: studentAuthUserId,
            courseId: courseId,
            conceptId: conceptId,
            masteryPercent: diag.masteryPercent,
            confidence: diag.confidence,
            band: band,
            severity: severity,
            diagnosisReason: diag.diagnosisReason,
            isPrerequisiteRelated: diag.isPrerequisiteRelated,
            isUnassessed: false,
            status: GapStatus.active,
            evidenceCount: diag.evidenceCount,
            algorithmVersion: result.algorithmVersion,
            createdAt: asOf,
            updatedAt: asOf,
          ),
          transaction: transaction,
        );
      }

      // Persist primary mastery snapshot evidence.
      final snapshotId = UuidValue.fromString(diag.snapshotId);
      final attemptId = await _findLatestAttemptIdForSnapshot(
        session,
        snapshotId: snapshotId,
        transaction: transaction,
      );
      await KnowledgeGapEvidence.db.insertRow(
        session,
        KnowledgeGapEvidence(
          knowledgeGapId: persistedGap.id!,
          masterySnapshotId: snapshotId,
          relatedAttemptId: attemptId,
          conceptId: conceptId,
          evidenceType: GapEvidenceType.masterySnapshot,
          description:
              'Mastery at ${diag.masteryPercent.toStringAsFixed(1)}% '
              '(${diag.band.name}, confidence ${(diag.confidence * 100).toStringAsFixed(0)}%) '
              'from ${diag.evidenceCount} item(s).',
          evidenceTimestamp: diag.evidenceTimestamp,
          createdAt: asOf,
        ),
        transaction: transaction,
      );

      // Persist verified prerequisite weakness relationships & evidence.
      for (final link in diag.prerequisiteLinks) {
        final prereqId = UuidValue.fromString(link.prerequisiteConceptId);
        final prereqSnap = snapshotByConcept[prereqId];
        await KnowledgeGapRelationship.db.insertRow(
          session,
          KnowledgeGapRelationship(
            knowledgeGapId: persistedGap.id!,
            prerequisiteConceptId: prereqId,
            dependentConceptId: conceptId,
            prerequisiteEdgeId: link.edgeId == null
                ? null
                : UuidValue.fromString(link.edgeId!),
            prerequisiteBand: _toMasteryBand(link.prerequisiteBand),
            isDirect: link.isDirect,
            reason: link.reason,
            createdAt: asOf,
          ),
          transaction: transaction,
        );
        await KnowledgeGapEvidence.db.insertRow(
          session,
          KnowledgeGapEvidence(
            knowledgeGapId: persistedGap.id!,
            masterySnapshotId: prereqSnap?.id,
            conceptId: prereqId,
            evidenceType: GapEvidenceType.prerequisiteWeakness,
            description: link.reason,
            evidenceTimestamp: prereqSnap?.computedAt ?? asOf,
            createdAt: asOf,
          ),
          transaction: transaction,
        );
      }
    }

    // 2. Resolve open gaps whose concepts now have sufficient mastery.
    for (final resolvedIdStr in result.resolvedConceptIds) {
      final conceptId = UuidValue.fromString(resolvedIdStr);
      final openGap = openByConcept.remove(conceptId);
      if (openGap == null) continue;
      final snap = snapshotByConcept[conceptId];
      await KnowledgeGap.db.updateRow(
        session,
        openGap.copyWith(
          masteryPercent: snap?.masteryPercent ?? openGap.masteryPercent,
          confidence: snap?.confidence ?? openGap.confidence,
          band: snap?.band ?? openGap.band,
          status: GapStatus.resolved,
          diagnosisReason:
              'Resolved based on updated mastery evidence '
              '(${(snap?.masteryPercent ?? openGap.masteryPercent).toStringAsFixed(1)}%, '
              '${(snap?.band ?? openGap.band).name}).',
          evidenceCount: snap?.evidenceCount ?? openGap.evidenceCount,
          algorithmVersion: result.algorithmVersion,
          updatedAt: asOf,
          resolvedAt: asOf,
        ),
        transaction: transaction,
      );
      if (snap != null) {
        await KnowledgeGapEvidence.db.insertRow(
          session,
          KnowledgeGapEvidence(
            knowledgeGapId: openGap.id!,
            masterySnapshotId: snap.id,
            conceptId: conceptId,
            evidenceType: GapEvidenceType.resolvedByMastery,
            description:
                'Gap resolved with ${snap.masteryPercent.toStringAsFixed(1)}% mastery (${snap.band.name}).',
            evidenceTimestamp: snap.computedAt,
            createdAt: asOf,
          ),
          transaction: transaction,
        );
      }
    }
  }

  static Future<UuidValue?> _findLatestAttemptIdForSnapshot(
    Session session, {
    required UuidValue snapshotId,
    required Transaction transaction,
  }) async {
    final ev = await MasteryEvidenceInput.db.findFirstRow(
      session,
      where: (t) => t.snapshotId.equals(snapshotId),
      orderBy: (t) => t.evidenceTimestamp.desc(),
      transaction: transaction,
    );
    return ev?.attemptId;
  }

  static Future<List<KnowledgeGapDto>> getMyKnowledgeGaps(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    return _loadStudentGapDtos(session, studentAuthUserId, course);
  }

  static Future<KnowledgeGapDto> getMyConceptDiagnosis(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
    required UuidValue conceptId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    final concept = await Concept.db.findById(session, conceptId);
    if (concept == null ||
        concept.courseId != courseId ||
        concept.status != ConceptStatus.approved) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.notFound,
        message: 'Approved concept not found in this course.',
      );
    }

    final gap = await KnowledgeGap.db.findFirstRow(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.conceptId.equals(conceptId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    if (gap != null) {
      final dtos = await _hydrateGapDtos(session, [gap], course);
      return dtos.first;
    }

    final snapshot = await MasterySnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.conceptId.equals(conceptId) &
          t.isLatest.equals(true),
    );
    if (snapshot == null || snapshot.band == MasteryBand.unassessed) {
      return KnowledgeGapDto(
        courseId: courseId.toString(),
        courseCode: course.code,
        conceptId: conceptId.toString(),
        conceptName: concept.normalizedName,
        masteryPercent: 0.0,
        confidencePercent: 0.0,
        band: MasteryBand.unassessed,
        severity: GapSeverity.low,
        diagnosisReason: KnowledgeGapDiagnosisEngine.unassessedReason,
        isPrerequisiteRelated: false,
        isUnassessed: true,
        status: GapStatus.active,
        evidenceCount: 0,
        algorithmVersion: KnowledgeGapDiagnosisEngine.algorithmVersion,
        prerequisiteLinks: const [],
        evidences: const [],
        updatedAt: DateTime.now().toUtc(),
      );
    }

    return KnowledgeGapDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      conceptId: conceptId.toString(),
      conceptName: concept.normalizedName,
      masteryPercent: snapshot.masteryPercent,
      confidencePercent: (snapshot.confidence * 10000.0).round() / 100.0,
      band: snapshot.band,
      severity: GapSeverity.low,
      diagnosisReason:
          'No active learning gap identified at ${snapshot.masteryPercent.toStringAsFixed(1)}% mastery (${snapshot.band.name}).',
      isPrerequisiteRelated: false,
      isUnassessed: false,
      status: GapStatus.resolved,
      evidenceCount: snapshot.evidenceCount,
      algorithmVersion: KnowledgeGapDiagnosisEngine.algorithmVersion,
      prerequisiteLinks: const [],
      evidences: [
        KnowledgeGapEvidenceDto(
          evidenceType: GapEvidenceType.masterySnapshot,
          description:
              'Latest mastery snapshot: ${snapshot.masteryPercent.toStringAsFixed(1)}% (${snapshot.band.name}).',
          evidenceTimestamp: snapshot.computedAt,
          hasMasterySnapshot: true,
          hasAttemptEvidence: false,
        ),
      ],
      updatedAt: snapshot.computedAt,
      resolvedAt: snapshot.computedAt,
    );
  }

  static Future<DiagnosisSummaryDto> getMyDiagnosisSummary(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    return _buildSummary(session, studentAuthUserId, course);
  }

  static Future<TeacherCourseGapSummaryDto> getTeacherCourseGapSummary(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireTeacherOwnedCourse(
      session,
      teacherAuthUserId,
      courseId,
    );

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(EnrollmentStatus.active),
    );
    final enrolledStudentIds = enrollments
        .map((e) => e.studentAuthUserId)
        .toSet();

    final openGaps = enrolledStudentIds.isEmpty
        ? const <KnowledgeGap>[]
        : await KnowledgeGap.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.studentAuthUserId.inSet(enrolledStudentIds) &
                (t.status.equals(GapStatus.active) |
                    t.status.equals(GapStatus.recovering)),
          );

    final diagnosedStudents = openGaps.map((g) => g.studentAuthUserId).toSet();
    final conceptIds = openGaps.map((g) => g.conceptId).toSet();
    final concepts = conceptIds.isEmpty
        ? const <Concept>[]
        : await Concept.db.find(
            session,
            where: (t) =>
                t.id.inSet(conceptIds) &
                t.status.equals(ConceptStatus.approved),
          );
    final conceptById = {for (final c in concepts) c.id!: c};

    final grouped = <UuidValue, List<KnowledgeGap>>{};
    DateTime? lastUpdatedAt;
    for (final gap in openGaps) {
      if (!conceptById.containsKey(gap.conceptId)) continue;
      grouped.putIfAbsent(gap.conceptId, () => <KnowledgeGap>[]).add(gap);
      if (lastUpdatedAt == null || gap.updatedAt.isAfter(lastUpdatedAt)) {
        lastUpdatedAt = gap.updatedAt;
      }
    }

    final stats =
        grouped.entries.map((entry) {
          final list = entry.value;
          final affectedStudents = list.map((g) => g.studentAuthUserId).toSet();
          return TeacherConceptGapStatDto(
            conceptId: entry.key.toString(),
            conceptName: conceptById[entry.key]!.normalizedName,
            affectedStudentCount: affectedStudents.length,
            criticalCount: list
                .where((g) => g.severity == GapSeverity.critical)
                .length,
            highCount: list.where((g) => g.severity == GapSeverity.high).length,
            mediumCount: list
                .where((g) => g.severity == GapSeverity.medium)
                .length,
            lowCount: list.where((g) => g.severity == GapSeverity.low).length,
            prerequisiteRelatedCount: list
                .where((g) => g.isPrerequisiteRelated)
                .length,
          );
        }).toList()..sort((a, b) {
          final affected = b.affectedStudentCount.compareTo(
            a.affectedStudentCount,
          );
          if (affected != 0) return affected;
          final crit = b.criticalCount.compareTo(a.criticalCount);
          if (crit != 0) return crit;
          return a.conceptName.compareTo(b.conceptName);
        });

    return TeacherCourseGapSummaryDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      enrolledStudentCount: enrolledStudentIds.length,
      diagnosedStudentCount: diagnosedStudents.length,
      totalActiveGaps: openGaps.length,
      conceptStats: stats,
      lastUpdatedAt: lastUpdatedAt,
    );
  }

  /// Returns active/historical gaps for a specific student enrolled in the
  /// owning teacher's course. Uses [studentEnrollmentId] so raw `authUserId`
  /// is never exposed to clients.
  static Future<List<KnowledgeGapDto>> getTeacherStudentGaps(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
    required UuidValue studentEnrollmentId,
  }) async {
    final course = await _requireTeacherOwnedCourse(
      session,
      teacherAuthUserId,
      courseId,
    );
    final enrollment = await CourseEnrollment.db.findById(
      session,
      studentEnrollmentId,
    );
    if (enrollment == null || enrollment.courseId != courseId) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.notFound,
        message: 'Student enrollment not found in this course.',
      );
    }
    return _loadStudentGapDtos(
      session,
      enrollment.studentAuthUserId,
      course,
    );
  }

  static Future<DiagnosisSummaryDto> _buildSummary(
    Session session,
    UuidValue studentAuthUserId,
    Course course,
  ) async {
    final courseId = course.id!;
    final totalApproved = await Concept.db.count(
      session,
      where: (t) =>
          t.courseId.equals(courseId) & t.status.equals(ConceptStatus.approved),
    );
    final assessed = await MasterySnapshot.db.count(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.isLatest.equals(true),
    );
    final gaps = await KnowledgeGap.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId),
    );
    final openGaps =
        gaps
            .where(
              (g) =>
                  g.status == GapStatus.active ||
                  g.status == GapStatus.recovering,
            )
            .toList()
          ..sort((a, b) {
            final sev = _severityOrder(a.severity).compareTo(
              _severityOrder(b.severity),
            );
            if (sev != 0) return sev;
            return a.masteryPercent.compareTo(b.masteryPercent);
          });
    final resolvedCount = gaps
        .where((g) => g.status == GapStatus.resolved)
        .length;

    final topIds = openGaps.take(5).map((g) => g.conceptId).toSet();
    final topConcepts = topIds.isEmpty
        ? const <Concept>[]
        : await Concept.db.find(
            session,
            where: (t) =>
                t.id.inSet(topIds) & t.status.equals(ConceptStatus.approved),
          );
    final conceptNameById = {
      for (final c in topConcepts) c.id!: c.normalizedName,
    };

    DateTime? lastDiagnosedAt;
    for (final g in gaps) {
      if (lastDiagnosedAt == null || g.updatedAt.isAfter(lastDiagnosedAt)) {
        lastDiagnosedAt = g.updatedAt;
      }
    }

    final unassessedCount = (totalApproved - assessed).clamp(0, totalApproved);
    return DiagnosisSummaryDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      algorithmVersion: KnowledgeGapDiagnosisEngine.algorithmVersion,
      totalApprovedConcepts: totalApproved,
      assessedConceptCount: assessed,
      unassessedConceptCount: unassessedCount,
      activeGapCount: openGaps.length,
      criticalCount: openGaps
          .where((g) => g.severity == GapSeverity.critical)
          .length,
      highCount: openGaps.where((g) => g.severity == GapSeverity.high).length,
      mediumCount: openGaps
          .where((g) => g.severity == GapSeverity.medium)
          .length,
      lowCount: openGaps.where((g) => g.severity == GapSeverity.low).length,
      prerequisiteRelatedCount: openGaps
          .where((g) => g.isPrerequisiteRelated)
          .length,
      resolvedGapCount: resolvedCount,
      topPriorityConceptNames: openGaps
          .take(5)
          .map((g) => conceptNameById[g.conceptId])
          .whereType<String>()
          .toList(),
      lastDiagnosedAt: lastDiagnosedAt,
    );
  }

  static Future<List<KnowledgeGapDto>> _loadStudentGapDtos(
    Session session,
    UuidValue studentAuthUserId,
    Course course,
  ) async {
    final gaps = await KnowledgeGap.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(course.id!),
      orderBy: (t) => t.updatedAt.desc(),
    );
    if (gaps.isEmpty) return const [];
    final dtos = await _hydrateGapDtos(session, gaps, course);
    dtos.sort((a, b) {
      final aOpen =
          a.status == GapStatus.active || a.status == GapStatus.recovering;
      final bOpen =
          b.status == GapStatus.active || b.status == GapStatus.recovering;
      if (aOpen != bOpen) return aOpen ? -1 : 1;
      final sev = _severityOrder(a.severity).compareTo(
        _severityOrder(b.severity),
      );
      if (sev != 0) return sev;
      return a.masteryPercent.compareTo(b.masteryPercent);
    });
    return dtos;
  }

  /// Hydrates [KnowledgeGapDto]s in batched queries (no N+1).
  static Future<List<KnowledgeGapDto>> _hydrateGapDtos(
    Session session,
    List<KnowledgeGap> gaps,
    Course course,
  ) async {
    final gapIds = gaps.map((g) => g.id!).toSet();
    final relationships = await KnowledgeGapRelationship.db.find(
      session,
      where: (t) => t.knowledgeGapId.inSet(gapIds),
    );
    final evidences = await KnowledgeGapEvidence.db.find(
      session,
      where: (t) => t.knowledgeGapId.inSet(gapIds),
      orderBy: (t) => t.evidenceTimestamp.desc(),
    );

    final conceptIds = <UuidValue>{
      for (final g in gaps) g.conceptId,
      for (final r in relationships) r.prerequisiteConceptId,
      for (final r in relationships) r.dependentConceptId,
    };
    final concepts = await Concept.db.find(
      session,
      where: (t) => t.id.inSet(conceptIds),
    );
    final conceptById = {for (final c in concepts) c.id!: c};

    final relsByGap = <UuidValue, List<PrerequisiteGapLinkDto>>{};
    for (final r in relationships) {
      final prereq = conceptById[r.prerequisiteConceptId];
      final dep = conceptById[r.dependentConceptId];
      if (prereq == null || dep == null) continue;
      relsByGap
          .putIfAbsent(r.knowledgeGapId, () => <PrerequisiteGapLinkDto>[])
          .add(
            PrerequisiteGapLinkDto(
              prerequisiteConceptId: prereq.id!.toString(),
              prerequisiteConceptName: prereq.normalizedName,
              dependentConceptId: dep.id!.toString(),
              dependentConceptName: dep.normalizedName,
              prerequisiteBand: r.prerequisiteBand,
              isDirect: r.isDirect,
              reason: r.reason,
            ),
          );
    }

    final evsByGap = <UuidValue, List<KnowledgeGapEvidenceDto>>{};
    for (final e in evidences) {
      evsByGap
          .putIfAbsent(e.knowledgeGapId, () => <KnowledgeGapEvidenceDto>[])
          .add(
            KnowledgeGapEvidenceDto(
              evidenceType: e.evidenceType,
              description: e.description,
              evidenceTimestamp: e.evidenceTimestamp,
              hasMasterySnapshot: e.masterySnapshotId != null,
              hasAttemptEvidence: e.relatedAttemptId != null,
            ),
          );
    }

    final items = <KnowledgeGapDto>[];
    for (final g in gaps) {
      final concept = conceptById[g.conceptId];
      if (concept == null || concept.status != ConceptStatus.approved) {
        continue;
      }
      items.add(
        KnowledgeGapDto(
          gapId: g.id!.toString(),
          courseId: course.id!.toString(),
          courseCode: course.code,
          conceptId: concept.id!.toString(),
          conceptName: concept.normalizedName,
          masteryPercent: g.masteryPercent,
          confidencePercent: (g.confidence * 10000.0).round() / 100.0,
          band: g.band,
          severity: g.severity,
          diagnosisReason: g.diagnosisReason,
          isPrerequisiteRelated: g.isPrerequisiteRelated,
          isUnassessed: g.isUnassessed,
          status: g.status,
          evidenceCount: g.evidenceCount,
          algorithmVersion: g.algorithmVersion,
          prerequisiteLinks: relsByGap[g.id!] ?? const [],
          evidences: evsByGap[g.id!] ?? const [],
          updatedAt: g.updatedAt,
          resolvedAt: g.resolvedAt,
        ),
      );
    }
    return items;
  }

  static int _severityOrder(GapSeverity severity) => switch (severity) {
    GapSeverity.critical => 0,
    GapSeverity.high => 1,
    GapSeverity.medium => 2,
    GapSeverity.low => 3,
  };

  static GapSeverity _toGapSeverity(DiagnosedGapSeverity severity) =>
      switch (severity) {
        DiagnosedGapSeverity.critical => GapSeverity.critical,
        DiagnosedGapSeverity.high => GapSeverity.high,
        DiagnosedGapSeverity.medium => GapSeverity.medium,
        DiagnosedGapSeverity.low => GapSeverity.low,
      };

  static CalculatedMasteryBand _toCalculatedBand(MasteryBand band) =>
      switch (band) {
        MasteryBand.mastered => CalculatedMasteryBand.mastered,
        MasteryBand.proficient => CalculatedMasteryBand.proficient,
        MasteryBand.developing => CalculatedMasteryBand.developing,
        MasteryBand.critical => CalculatedMasteryBand.critical,
        MasteryBand.unassessed => CalculatedMasteryBand.unassessed,
      };

  static MasteryBand _toMasteryBand(CalculatedMasteryBand band) =>
      switch (band) {
        CalculatedMasteryBand.mastered => MasteryBand.mastered,
        CalculatedMasteryBand.proficient => MasteryBand.proficient,
        CalculatedMasteryBand.developing => MasteryBand.developing,
        CalculatedMasteryBand.critical => MasteryBand.critical,
        CalculatedMasteryBand.unassessed => MasteryBand.unassessed,
      };
}
