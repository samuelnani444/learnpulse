import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../courses/course_service.dart';
import '../generated/protocol.dart';
import '../mastery/mastery_calculation_engine.dart';
import '../mastery/mastery_service.dart';
import '../recovery/recovery_plan_service.dart';
import 'dashboard_helpers.dart';

/// Backend service aggregating real student dashboard and learning progress data.
///
/// Never fabricates mastery scores, assessments, weak concepts, or recovery
/// recommendations: until Milestones 3.6–3.9 persist real evidence, those
/// fields truthfully return `0.0`, `MasteryBand.unassessed`, or empty lists.
abstract final class StudentDashboardService {
  /// Ensures [authUserId] currently holds [AppRole.student] in PostgreSQL.
  static Future<void> requireStudent(
    Session session,
    UuidValue authUserId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, authUserId);
    if (role != AppRole.student) {
      throw DashboardException(
        reason: DashboardErrorReason.forbidden,
        message: 'Student dashboard access is restricted to student accounts.',
      );
    }
  }

  static Future<StudentDashboardDto> getDashboard(
    Session session,
    UuidValue studentAuthUserId,
  ) async {
    await requireStudent(session, studentAuthUserId);

    final profile = await StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(studentAuthUserId),
    );
    final enrolledCourses = await CourseService.getStudentCourses(
      session,
      studentAuthUserId,
    );
    final overview = await getLearningSummary(session, studentAuthUserId);
    final upcomingAssessments = await getUpcomingAssessments(
      session,
      studentAuthUserId,
    );
    final recent = await _fetchActivities(
      session,
      studentAuthUserId,
      limit: DashboardHelpers.defaultDashboardActivityLimit,
      offset: 0,
    );
    final weakConcepts = await getWeakConcepts(session, studentAuthUserId);
    final recommendations =
        await RecoveryPlanService.getDashboardRecommendations(
          session,
          studentAuthUserId,
        );
    final progressTrends = await getProgressTrends(session, studentAuthUserId);

    return StudentDashboardDto(
      profile: profile == null ? null : _toProfileDto(profile),
      overview: overview,
      enrolledCourses: enrolledCourses,
      upcomingAssessments: upcomingAssessments,
      recentActivities: recent.items,
      weakConcepts: weakConcepts,
      recommendations: recommendations,
      progressTrends: progressTrends,
    );
  }

  static Future<PaginatedActivitiesDto> getRecentActivities(
    Session session,
    UuidValue studentAuthUserId, {
    required int limit,
    required int offset,
  }) async {
    await requireStudent(session, studentAuthUserId);

    final ValidatedPagination pagination;
    try {
      pagination = DashboardHelpers.validatePagination(
        limit: limit,
        offset: offset,
      );
    } on FormatException catch (e) {
      throw DashboardException(
        reason: DashboardErrorReason.invalidInput,
        message: e.message,
      );
    }

    return _fetchActivities(
      session,
      studentAuthUserId,
      limit: pagination.limit,
      offset: pagination.offset,
    );
  }

  static Future<List<UpcomingAssessmentDto>> getUpcomingAssessments(
    Session session,
    UuidValue studentAuthUserId,
  ) async {
    await requireStudent(session, studentAuthUserId);

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(EnrollmentStatus.active),
    );
    if (enrollments.isEmpty) return const [];

    final courseIds = enrollments.map((e) => e.courseId).toSet();
    final courses = await Course.db.find(
      session,
      where: (t) => t.id.inSet(courseIds) & t.isPublished.equals(true),
    );
    if (courses.isEmpty) return const [];
    final courseById = {for (final c in courses) c.id!: c};

    final assessments = await Assessment.db.find(
      session,
      where: (t) =>
          t.courseId.inSet(courseById.keys.toSet()) &
          t.status.equals(AssessmentStatus.published),
      orderBy: (t) => t.dueAt,
    );
    if (assessments.isEmpty) return const [];

    final assessmentIds = assessments.map((a) => a.id!).toSet();
    final reassessmentIds = assessments
        .where((a) => a.type == AssessmentType.reassessment)
        .map((a) => a.id!)
        .toSet();
    final allowedReassessmentIds = reassessmentIds.isEmpty
        ? const <UuidValue>{}
        : (await ReassessmentSession.db.find(
            session,
            where: (t) =>
                t.studentAuthUserId.equals(studentAuthUserId) &
                t.assessmentId.inSet(reassessmentIds),
          )).map((s) => s.assessmentId).whereType<UuidValue>().toSet();
    final visibleAssessments = assessments
        .where(
          (a) =>
              a.type != AssessmentType.reassessment ||
              allowedReassessmentIds.contains(a.id!),
        )
        .toList();
    if (visibleAssessments.isEmpty) return const [];

    final attempts = await AssessmentAttempt.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.assessmentId.inSet(assessmentIds),
    );
    final statusByAssessment = <UuidValue, AttemptStatus>{};
    for (final att in attempts) {
      final prev = statusByAssessment[att.assessmentId];
      if (att.status == AttemptStatus.submitted) {
        statusByAssessment[att.assessmentId] = AttemptStatus.submitted;
      } else if (prev != AttemptStatus.submitted) {
        statusByAssessment[att.assessmentId] = AttemptStatus.inProgress;
      }
    }

    final now = DateTime.now().toUtc();
    return visibleAssessments.map((a) {
      final course = courseById[a.courseId]!;
      final attemptStatus = statusByAssessment[a.id!];
      final dueAt = a.dueAt ?? a.publishedAt ?? a.createdAt;
      final AssessmentScheduleStatus scheduleStatus;
      if (attemptStatus == AttemptStatus.submitted) {
        scheduleStatus = AssessmentScheduleStatus.completed;
      } else if (attemptStatus == AttemptStatus.inProgress) {
        scheduleStatus = AssessmentScheduleStatus.inProgress;
      } else if (a.dueAt != null &&
          a.dueAt!.difference(now) <= const Duration(hours: 72)) {
        scheduleStatus = AssessmentScheduleStatus.dueSoon;
      } else {
        scheduleStatus = AssessmentScheduleStatus.scheduled;
      }

      return UpcomingAssessmentDto(
        assessmentId: a.id!.toString(),
        title: a.title,
        courseId: course.id!.toString(),
        courseCode: course.code,
        courseTitle: course.title,
        dueAt: dueAt,
        status: scheduleStatus,
        questionCount: a.questionCount,
        estimatedMinutes:
            a.timeLimitMinutes ?? (a.questionCount * 2).clamp(5, 60),
      );
    }).toList();
  }

  static Future<LearningOverviewMetricsDto> getLearningSummary(
    Session session,
    UuidValue studentAuthUserId,
  ) async {
    await requireStudent(session, studentAuthUserId);
    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(EnrollmentStatus.active),
    );
    if (enrollments.isEmpty) {
      return _buildEmptyOverviewMetrics(0);
    }

    final courseIds = enrollments.map((e) => e.courseId).toSet();
    final approvedConcepts = await Concept.db.find(
      session,
      where: (t) =>
          t.courseId.inSet(courseIds) & t.status.equals(ConceptStatus.approved),
    );
    final latestSnapshots = await MasterySnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.inSet(courseIds) &
          t.isLatest.equals(true),
    );
    if (latestSnapshots.isEmpty) {
      final dist = DashboardHelpers.emptyBandDistribution();
      dist['unassessed'] = approvedConcepts.length;
      return LearningOverviewMetricsDto(
        enrolledCoursesCount: enrollments.length,
        overallProgressPercent: 0.0,
        averageMasteryPercent: 0.0,
        overallBand: MasteryBand.unassessed,
        masteryDeltaPercent: 0.0,
        bandDistribution: dist,
      );
    }

    final dist = DashboardHelpers.emptyBandDistribution();
    final assessedConceptIds = <UuidValue>{};
    var masterySum = 0.0;
    var confidenceSum = 0.0;
    for (final snap in latestSnapshots) {
      assessedConceptIds.add(snap.conceptId);
      dist[snap.band.name] = (dist[snap.band.name] ?? 0) + 1;
      masterySum += snap.masteryPercent;
      confidenceSum += snap.confidence;
    }

    final unassessedCount = approvedConcepts
        .where((c) => !assessedConceptIds.contains(c.id!))
        .length;
    dist['unassessed'] = unassessedCount;

    final avgMastery = masterySum / latestSnapshots.length;
    final avgConfidence = confidenceSum / latestSnapshots.length;
    final overallBand = MasteryService.toMasteryBand(
      MasteryCalculationEngine.classifyOverallBand(
        assessedConceptCount: latestSnapshots.length,
        averageMasteryPercent: avgMastery,
        averageConfidence: avgConfidence,
      ),
    );

    final totalTracked = approvedConcepts.length < assessedConceptIds.length
        ? assessedConceptIds.length
        : approvedConcepts.length;
    final progressPercent = totalTracked > 0
        ? ((assessedConceptIds.length / totalTracked) * 100.0).clamp(0.0, 100.0)
        : 0.0;

    // Compare latest snapshots against previous snapshots only when real prior
    // snapshots exist; otherwise delta stays truthfully 0.0.
    final priorSnapshots = await MasterySnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.inSet(courseIds) &
          t.isLatest.equals(false),
      orderBy: (t) => t.computedAt.desc(),
    );
    var delta = 0.0;
    if (priorSnapshots.isNotEmpty) {
      final latestPriorByConcept = <UuidValue, MasterySnapshot>{};
      for (final p in priorSnapshots) {
        latestPriorByConcept.putIfAbsent(p.conceptId, () => p);
      }
      var pairCount = 0;
      var deltaSum = 0.0;
      for (final curr in latestSnapshots) {
        final prev = latestPriorByConcept[curr.conceptId];
        if (prev != null) {
          deltaSum += curr.masteryPercent - prev.masteryPercent;
          pairCount++;
        }
      }
      if (pairCount > 0) {
        delta = ((deltaSum / pairCount) * 100.0).round() / 100.0;
      }
    }

    return LearningOverviewMetricsDto(
      enrolledCoursesCount: enrollments.length,
      overallProgressPercent: (progressPercent * 100.0).round() / 100.0,
      averageMasteryPercent: (avgMastery * 100.0).round() / 100.0,
      overallBand: overallBand,
      masteryDeltaPercent: delta,
      bandDistribution: dist,
    );
  }

  static Future<List<ProgressTrendPointDto>> getProgressTrends(
    Session session,
    UuidValue studentAuthUserId,
  ) async {
    await requireStudent(session, studentAuthUserId);
    final snapshots = await MasterySnapshot.db.find(
      session,
      where: (t) => t.studentAuthUserId.equals(studentAuthUserId),
      orderBy: (t) => t.computedAt,
    );
    if (snapshots.isEmpty) return const [];

    final byDay = <String, List<MasterySnapshot>>{};
    for (final s in snapshots) {
      final d = s.computedAt.toUtc();
      final key =
          '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
      byDay.putIfAbsent(key, () => <MasterySnapshot>[]).add(s);
    }

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(EnrollmentStatus.active),
    );
    final enrolledCourseIds = enrollments.map((e) => e.courseId).toSet();
    final totalApproved = enrolledCourseIds.isEmpty
        ? 0
        : await Concept.db.count(
            session,
            where: (t) =>
                t.courseId.inSet(enrolledCourseIds) &
                t.status.equals(ConceptStatus.approved),
          );

    final points = <ProgressTrendPointDto>[];
    final seenConcepts = <UuidValue>{};
    for (final entry in byDay.entries) {
      final avgMastery =
          entry.value.fold<double>(0.0, (sum, s) => sum + s.masteryPercent) /
          entry.value.length;
      seenConcepts.addAll(entry.value.map((s) => s.conceptId));
      final completion = totalApproved > 0
          ? ((seenConcepts.length / totalApproved) * 100.0).clamp(0.0, 100.0)
          : 0.0;
      points.add(
        ProgressTrendPointDto(
          label: entry.key,
          recordedAt: entry.value.last.computedAt,
          masteryPercent: (avgMastery * 100.0).round() / 100.0,
          completionPercent: (completion * 100.0).round() / 100.0,
        ),
      );
    }
    return points;
  }

  static Future<List<WeakConceptItemDto>> getWeakConcepts(
    Session session,
    UuidValue studentAuthUserId,
  ) async {
    await requireStudent(session, studentAuthUserId);
    final weakSnapshots = await MasterySnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.isLatest.equals(true) &
          (t.band.equals(MasteryBand.critical) |
              t.band.equals(MasteryBand.developing)),
      orderBy: (t) => t.masteryPercent,
    );
    final openGaps = await KnowledgeGap.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          (t.status.equals(GapStatus.active) |
              t.status.equals(GapStatus.recovering)),
    );
    if (weakSnapshots.isEmpty && openGaps.isEmpty) return const [];

    final gapByConcept = <UuidValue, KnowledgeGap>{};
    for (final gap in openGaps) {
      gapByConcept.putIfAbsent(gap.conceptId, () => gap);
    }

    final conceptIds = <UuidValue>{
      ...weakSnapshots.map((s) => s.conceptId),
      ...gapByConcept.keys,
    };
    final courseIds = <UuidValue>{
      ...weakSnapshots.map((s) => s.courseId),
      ...gapByConcept.values.map((g) => g.courseId),
    };
    final concepts = await Concept.db.find(
      session,
      where: (t) =>
          t.id.inSet(conceptIds) & t.status.equals(ConceptStatus.approved),
    );
    final courses = await Course.db.find(
      session,
      where: (t) => t.id.inSet(courseIds),
    );
    final conceptById = {for (final c in concepts) c.id!: c};
    final courseById = {for (final c in courses) c.id!: c};

    final snapshotByConcept = {for (final s in weakSnapshots) s.conceptId: s};
    final items = <WeakConceptItemDto>[];
    for (final conceptId in conceptIds) {
      final concept = conceptById[conceptId];
      if (concept == null) continue;
      final snap = snapshotByConcept[conceptId];
      final gap = gapByConcept[conceptId];
      final courseId = gap?.courseId ?? snap?.courseId;
      final course = courseId == null ? null : courseById[courseId];
      if (course == null) continue;

      final band = gap?.band ?? snap!.band;
      final masteryPercent = gap?.masteryPercent ?? snap!.masteryPercent;
      final confidence = gap?.confidence ?? snap!.confidence;
      final action =
          gap?.diagnosisReason ??
          (band == MasteryBand.critical
              ? 'Review source material and retake practice questions.'
              : 'Practice targeted questions to strengthen mastery.');

      items.add(
        WeakConceptItemDto(
          conceptId: concept.id!.toString(),
          title: concept.normalizedName,
          courseId: course.id!.toString(),
          courseCode: course.code,
          masteryPercent: masteryPercent,
          confidencePercent: (confidence * 10000.0).round() / 100.0,
          band: band,
          suggestedAction: action,
          targetRouteHint: 'recovery',
        ),
      );
    }

    int severitySort(UuidValue conceptId) {
      final sev = gapByConcept[conceptId]?.severity;
      return switch (sev) {
        GapSeverity.critical => 0,
        GapSeverity.high => 1,
        GapSeverity.medium => 2,
        GapSeverity.low => 3,
        null => 2,
      };
    }

    items.sort((a, b) {
      final sevA = severitySort(UuidValue.fromString(a.conceptId));
      final sevB = severitySort(UuidValue.fromString(b.conceptId));
      if (sevA != sevB) return sevA.compareTo(sevB);
      return a.masteryPercent.compareTo(b.masteryPercent);
    });
    return items;
  }

  static Future<PaginatedActivitiesDto> _fetchActivities(
    Session session,
    UuidValue studentAuthUserId, {
    required int limit,
    required int offset,
  }) async {
    final totalCount = await LearningActivity.db.count(
      session,
      where: (t) => t.studentAuthUserId.equals(studentAuthUserId),
    );
    final rows = await LearningActivity.db.find(
      session,
      where: (t) => t.studentAuthUserId.equals(studentAuthUserId),
      orderBy: (t) => t.occurredAt.desc(),
      limit: limit,
      offset: offset,
    );
    final items = rows.map(_toActivityDto).toList();

    return PaginatedActivitiesDto(
      items: items,
      limit: limit,
      offset: offset,
      totalCount: totalCount,
      hasMore: DashboardHelpers.hasMorePages(
        offset: offset,
        returnedCount: items.length,
        totalCount: totalCount,
      ),
    );
  }

  static LearningOverviewMetricsDto _buildEmptyOverviewMetrics(
    int enrolledCoursesCount,
  ) {
    return LearningOverviewMetricsDto(
      enrolledCoursesCount: enrolledCoursesCount,
      overallProgressPercent: 0.0,
      averageMasteryPercent: 0.0,
      overallBand: MasteryBand.unassessed,
      masteryDeltaPercent: 0.0,
      bandDistribution: DashboardHelpers.emptyBandDistribution(),
    );
  }

  static LearningActivityDto _toActivityDto(LearningActivity activity) {
    return LearningActivityDto(
      id: activity.id!.toString(),
      type: activity.type,
      title: activity.title,
      courseCode: activity.courseCode,
      occurredAt: activity.occurredAt,
      outcomeSummary: activity.outcomeSummary,
    );
  }

  static StudentProfileDto _toProfileDto(StudentProfile profile) {
    return StudentProfileDto(
      displayName: profile.displayName,
      institution: profile.institution,
      program: profile.program,
      yearOfStudy: profile.yearOfStudy,
      createdAt: profile.createdAt,
      updatedAt: profile.updatedAt,
    );
  }
}
