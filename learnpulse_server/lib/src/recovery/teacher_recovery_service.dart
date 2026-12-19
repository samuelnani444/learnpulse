import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../generated/protocol.dart';
import 'recovery_lock_helper.dart';
import 'recovery_milestone7_rules.dart';
import 'recovery_plan_service.dart';

/// Teacher-scoped recovery planning, cohort inspection, intervention
/// assignment, priority/pin overrides, and guidance notes.
///
/// Strictly enforces:
/// - Fresh DB `AppRole.teacher` check.
/// - Course ownership (`course.instructorAuthUserId == caller`).
/// - Active student `CourseEnrollment` in that exact course.
/// - Global lock hierarchy (`course_enrollment` -> `recovery_plan` by `id ASC`).
/// - Teachers can never mark student tasks `completed` or modify evidence/mastery.
abstract final class TeacherRecoveryService {
  static Future<Course> _requireTeacherOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, teacherAuthUserId);
    if (role != AppRole.teacher) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'This operation is restricted to teacher accounts.',
      );
    }
    final course = await Course.db.findById(session, courseId);
    if (course == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    if (course.instructorAuthUserId != teacherAuthUserId) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'You do not own this course.',
      );
    }
    return course;
  }

  static Future<PaginatedTeacherRecoveryPlansDto> getCohortRecoveryPlans(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
    required int page,
    required int pageSize,
    RecoveryPlanStatus? status,
    bool? hasPinnedOrAssigned,
  }) async {
    await _requireTeacherOwnedCourse(session, teacherAuthUserId, courseId);
    final paging = _validatePageOrThrow(page: page, pageSize: pageSize);
    final effectiveStatus = status ?? RecoveryPlanStatus.active;

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(EnrollmentStatus.active),
    );
    if (enrollments.isEmpty) {
      return PaginatedTeacherRecoveryPlansDto(
        items: const [],
        page: paging.page,
        pageSize: paging.pageSize,
        totalCount: 0,
        hasMore: false,
      );
    }
    final enrollmentByStudent = {
      for (final e in enrollments) e.studentAuthUserId: e,
    };

    final allPlans = await RecoveryPlan.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.inSet(enrollmentByStudent.keys.toSet()) &
          t.status.equals(effectiveStatus),
      orderBy: (t) => t.updatedAt.desc(),
    );
    if (allPlans.isEmpty) {
      return PaginatedTeacherRecoveryPlansDto(
        items: const [],
        page: paging.page,
        pageSize: paging.pageSize,
        totalCount: 0,
        hasMore: false,
      );
    }

    final planIds = allPlans.map((p) => p.id!).toSet();
    final activities = await RecoveryActivity.db.find(
      session,
      where: (t) => t.recoveryPlanId.inSet(planIds),
    );
    final statsByPlan = <UuidValue, ({int mins, int pinned, int assigned})>{};
    for (final a in activities) {
      final prev =
          statsByPlan[a.recoveryPlanId] ?? (mins: 0, pinned: 0, assigned: 0);
      statsByPlan[a.recoveryPlanId] = (
        mins: prev.mins + a.estimatedMinutes,
        pinned: prev.pinned + (a.isPinned ? 1 : 0),
        assigned: prev.assigned + (a.isTeacherAssigned ? 1 : 0),
      );
    }

    final filtered = hasPinnedOrAssigned == null
        ? allPlans
        : allPlans.where((p) {
            final s = statsByPlan[p.id!] ?? (mins: 0, pinned: 0, assigned: 0);
            final hasAny = s.pinned > 0 || s.assigned > 0;
            return hasPinnedOrAssigned ? hasAny : !hasAny;
          }).toList();

    // Stable tie-breaker sort: updatedAt DESC, id ASC.
    filtered.sort((a, b) {
      final cmp = b.updatedAt.compareTo(a.updatedAt);
      if (cmp != 0) return cmp;
      return a.id!.toString().compareTo(b.id!.toString());
    });

    final totalCount = filtered.length;
    final pagePlans = filtered
        .skip(paging.offset)
        .take(paging.pageSize)
        .toList();
    if (pagePlans.isEmpty) {
      return PaginatedTeacherRecoveryPlansDto(
        items: const [],
        page: paging.page,
        pageSize: paging.pageSize,
        totalCount: totalCount,
        hasMore: false,
      );
    }

    final studentIds = pagePlans.map((p) => p.studentAuthUserId).toSet();
    final profiles = await StudentProfile.db.find(
      session,
      where: (t) => t.authUserId.inSet(studentIds),
    );
    final profileByStudent = {for (final p in profiles) p.authUserId: p};

    final items = pagePlans.map((plan) {
      final enrollment = enrollmentByStudent[plan.studentAuthUserId]!;
      final profile = profileByStudent[plan.studentAuthUserId];
      final stat = statsByPlan[plan.id!] ?? (mins: 0, pinned: 0, assigned: 0);
      final percent = plan.totalActivityCount > 0
          ? (((plan.completedActivityCount / plan.totalActivityCount) * 100.0)
                            .clamp(0.0, 100.0) *
                        100.0)
                    .round() /
                100.0
          : 0.0;
      return TeacherCohortRecoveryPlanItemDto(
        planId: plan.id!.toString(),
        studentEnrollmentId: enrollment.id!.toString(),
        studentDisplayName: profile?.displayName ?? 'Enrolled Student',
        status: plan.status,
        totalActivityCount: plan.totalActivityCount,
        completedActivityCount: plan.completedActivityCount,
        progressPercent: percent,
        estimatedTotalMinutes: stat.mins,
        pinnedCount: stat.pinned,
        teacherAssignedCount: stat.assigned,
        hasTeacherNote:
            plan.teacherNote != null && plan.teacherNote!.trim().isNotEmpty,
        updatedAt: plan.updatedAt,
      );
    }).toList();

    return PaginatedTeacherRecoveryPlansDto(
      items: items,
      page: paging.page,
      pageSize: paging.pageSize,
      totalCount: totalCount,
      hasMore: paging.offset + items.length < totalCount,
    );
  }

  static Future<RecoveryPlanDetailDto?> getStudentRecoveryPlan(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
    required UuidValue studentEnrollmentId,
    UuidValue? planId,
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
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Student enrollment not found in this course.',
      );
    }

    final RecoveryPlan? plan;
    if (planId != null) {
      plan = await RecoveryPlan.db.findById(session, planId);
      if (plan == null ||
          plan.courseId != courseId ||
          plan.studentAuthUserId != enrollment.studentAuthUserId) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Recovery plan not found for this student in this course.',
        );
      }
    } else {
      plan = await RecoveryPlan.db.findFirstRow(
        session,
        where: (t) =>
            t.courseId.equals(courseId) &
            t.studentAuthUserId.equals(enrollment.studentAuthUserId) &
            t.status.equals(RecoveryPlanStatus.active),
        orderBy: (t) => t.createdAt.desc(),
      );
    }

    if (plan == null) return null;
    return RecoveryPlanService.buildPlanDetail(session, plan, course);
  }

  /// Assigns a pinned teacher intervention onto a student's existing `active`
  /// recovery plan. Never fabricates a recovery plan or artificial gap.
  static Future<RecoveryActivityDto> assignIntervention(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
    required UuidValue studentEnrollmentId,
    required AssignInterventionRequest request,
  }) async {
    final course = await _requireTeacherOwnedCourse(
      session,
      teacherAuthUserId,
      courseId,
    );

    final String title;
    final String description;
    final String instructions;
    final int estimatedMinutes;
    final String? teacherNote;
    final UuidValue conceptId;
    final UuidValue? relatedDocumentId;
    final UuidValue? relatedAssessmentId;
    try {
      title = RecoveryMilestone7Rules.validateRequiredText(
        request.title,
        fieldName: 'Title',
        minLength: RecoveryMilestone7Rules.minTitleLength,
        maxLength: RecoveryMilestone7Rules.maxTitleLength,
      );
      description = RecoveryMilestone7Rules.validateRequiredText(
        request.description,
        fieldName: 'Description',
        minLength: RecoveryMilestone7Rules.minDescriptionLength,
        maxLength: RecoveryMilestone7Rules.maxDescriptionLength,
      );
      instructions = RecoveryMilestone7Rules.validateRequiredText(
        request.instructions,
        fieldName: 'Instructions',
        minLength: RecoveryMilestone7Rules.minInstructionsLength,
        maxLength: RecoveryMilestone7Rules.maxInstructionsLength,
      );
      estimatedMinutes = RecoveryMilestone7Rules.validateEstimatedMinutes(
        request.estimatedMinutes,
      );
      teacherNote = RecoveryMilestone7Rules.validateNote(
        request.teacherNote,
        maxLength: RecoveryMilestone7Rules.maxActivityNoteLength,
      );
      conceptId = UuidValue.withValidation(request.conceptId.trim());
      relatedDocumentId = request.relatedDocumentId == null
          ? null
          : UuidValue.withValidation(request.relatedDocumentId!.trim());
      relatedAssessmentId = request.relatedAssessmentId == null
          ? null
          : UuidValue.withValidation(request.relatedAssessmentId!.trim());
    } on FormatException catch (e) {
      throw RecoveryException(
        reason: RecoveryErrorReason.invalidInput,
        message: e.message,
      );
    }

    final concept = await Concept.db.findById(session, conceptId);
    if (concept == null ||
        concept.courseId != courseId ||
        concept.status != ConceptStatus.approved) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Approved concept not found in this course.',
      );
    }

    if (relatedDocumentId != null) {
      final doc = await CourseDocument.db.findById(session, relatedDocumentId);
      if (doc == null ||
          doc.courseId != courseId ||
          doc.status != DocumentStatus.completed) {
        throw RecoveryException(
          reason: RecoveryErrorReason.invalidInput,
          message:
              'Linked document must belong to this course and be processed.',
        );
      }
    }
    if (relatedAssessmentId != null) {
      final assessment = await Assessment.db.findById(
        session,
        relatedAssessmentId,
      );
      if (assessment == null ||
          assessment.courseId != courseId ||
          assessment.status != AssessmentStatus.published) {
        throw RecoveryException(
          reason: RecoveryErrorReason.invalidInput,
          message:
              'Linked assessment must belong to this course and be published.',
        );
      }
    }

    final enrollmentLookup = await CourseEnrollment.db.findById(
      session,
      studentEnrollmentId,
    );
    if (enrollmentLookup == null || enrollmentLookup.courseId != courseId) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Student enrollment not found in this course.',
      );
    }
    final studentAuthUserId = enrollmentLookup.studentAuthUserId;

    final identity = ActivitySemanticIdentity(
      conceptId: conceptId.toString(),
      activityType: request.activityType.name,
      relatedDocumentId: relatedDocumentId?.toString(),
      relatedAssessmentId: relatedAssessmentId?.toString(),
      title: title,
    );
    final preservationKey = RecoveryMilestone7Rules.computePreservationKey(
      identity,
    );
    final now = DateTime.now().toUtc();

    final created = await session.db.transaction((tx) async {
      // Global lock order: 1) course_enrollment -> 2) recovery_plan(s) by id ASC.
      final lockedEnrollment = await RecoveryLockHelper.lockActiveEnrollment(
        session,
        transaction: tx,
        courseId: courseId,
        studentAuthUserId: studentAuthUserId,
      );
      if (lockedEnrollment == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notEnrolled,
          message: 'Student is not actively enrolled in this course.',
        );
      }

      final activePlans = await RecoveryLockHelper.lockActivePlans(
        session,
        transaction: tx,
        courseId: courseId,
        studentAuthUserId: studentAuthUserId,
      );
      if (activePlans.isEmpty) {
        throw RecoveryException(
          reason: RecoveryErrorReason.invalidState,
          message:
              'Student has no active recovery plan in this course. A diagnosis and recovery plan must exist before attaching an intervention.',
        );
      }
      final plan = activePlans.last;

      // Fast-path duplicate check under lock.
      final existingDuplicate = await RecoveryActivity.db.findFirstRow(
        session,
        where: (t) =>
            t.recoveryPlanId.equals(plan.id!) &
            t.preservationKey.equals(preservationKey),
        transaction: tx,
      );
      if (existingDuplicate != null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.alreadyExists,
          message:
              'An equivalent intervention activity already exists on this recovery plan.',
        );
      }

      final existingActivities = await RecoveryActivity.db.find(
        session,
        where: (t) => t.recoveryPlanId.equals(plan.id!),
        orderBy: (t) => t.activityOrder,
        transaction: tx,
      );
      final nextOrder = existingActivities.isEmpty
          ? 1
          : existingActivities.last.activityOrder + 1;

      final RecoveryActivity inserted;
      try {
        inserted = await RecoveryActivity.db.insertRow(
          session,
          RecoveryActivity(
            recoveryPlanId: plan.id!,
            conceptId: conceptId,
            activityType: request.activityType,
            title: title,
            description: description,
            instructions: instructions,
            rationale: 'Assigned by course instructor (${course.code}).',
            activityOrder: nextOrder,
            estimatedMinutes: estimatedMinutes,
            priority: request.priority,
            status: RecoveryActivityStatus.pending,
            relatedDocumentId: relatedDocumentId,
            relatedAssessmentId: relatedAssessmentId,
            aiGeneratedGuidance: false,
            isPinned: request.isPinned,
            isTeacherAssigned: true,
            assignedByTeacherAuthUserId: teacherAuthUserId,
            teacherNote: teacherNote,
            teacherNoteUpdatedAt: teacherNote == null ? null : now,
            preservationKey: preservationKey,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } on DatabaseQueryException catch (e) {
        if (e.code == PgErrorCode.uniqueViolation) {
          if (e.constraintName ==
              'recovery_activity_plan_preservation_unique_idx') {
            throw RecoveryException(
              reason: RecoveryErrorReason.alreadyExists,
              message:
                  'An equivalent intervention activity already exists on this recovery plan.',
            );
          }
          if (e.constraintName == 'recovery_activity_plan_order_unique_idx') {
            throw RecoveryException(
              reason: RecoveryErrorReason.invalidState,
              message: 'Concurrent plan update detected; please retry.',
            );
          }
        }
        rethrow;
      }

      await RecoveryPlan.db.updateRow(
        session,
        plan.copyWith(
          totalActivityCount: existingActivities.length + 1,
          updatedAt: now,
        ),
        transaction: tx,
      );

      return inserted;
    });

    return RecoveryPlanService.buildSingleActivityDto(session, created);
  }

  /// Strict 5-step authorization chain for teacher priority/pin/note overrides.
  /// Cannot alter `status`, `completedAt`, completion evidence, or mastery.
  static Future<RecoveryActivityDto> updateActivityOverride(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue activityId,
    required TeacherActivityOverrideRequest request,
  }) async {
    // 1. Fresh DB role check.
    final role = await RoleService.getVerifiedRole(session, teacherAuthUserId);
    if (role != AppRole.teacher) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'This operation is restricted to teacher accounts.',
      );
    }

    String? validatedNote;
    if (request.teacherNote != null) {
      try {
        validatedNote = RecoveryMilestone7Rules.validateNote(
          request.teacherNote,
          maxLength: RecoveryMilestone7Rules.maxActivityNoteLength,
        );
      } on FormatException catch (e) {
        throw RecoveryException(
          reason: RecoveryErrorReason.invalidInput,
          message: e.message,
        );
      }
    }

    // Resolve owning plan & course for lock ordering before transaction.
    final lookupActivity = await RecoveryActivity.db.findById(
      session,
      activityId,
    );
    if (lookupActivity == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Recovery activity not found.',
      );
    }
    final lookupPlan = await RecoveryPlan.db.findById(
      session,
      lookupActivity.recoveryPlanId,
    );
    if (lookupPlan == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Recovery plan not found.',
      );
    }

    final now = DateTime.now().toUtc();
    final updated = await session.db.transaction((tx) async {
      // 3. Course ownership check.
      final course = await Course.db.findById(
        session,
        lookupPlan.courseId,
        transaction: tx,
      );
      if (course == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Course not found.',
        );
      }
      if (course.instructorAuthUserId != teacherAuthUserId) {
        throw RecoveryException(
          reason: RecoveryErrorReason.forbidden,
          message: 'You do not own this course.',
        );
      }

      // Global lock order: 1) course_enrollment -> 2) recovery_plan.
      // 4. Verify active student enrollment.
      final lockedEnrollment = await RecoveryLockHelper.lockActiveEnrollment(
        session,
        transaction: tx,
        courseId: lookupPlan.courseId,
        studentAuthUserId: lookupPlan.studentAuthUserId,
      );
      if (lockedEnrollment == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notEnrolled,
          message: 'Student is not actively enrolled in this course.',
        );
      }

      final plan = await RecoveryLockHelper.lockPlanById(
        session,
        transaction: tx,
        planId: lookupPlan.id!,
      );
      if (plan == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Recovery plan not found.',
        );
      }

      // 5. Reject mutations on superseded or cancelled historical plans.
      if (plan.status == RecoveryPlanStatus.superseded ||
          plan.status == RecoveryPlanStatus.cancelled) {
        throw RecoveryException(
          reason: RecoveryErrorReason.invalidState,
          message: 'Cannot modify activities on a ${plan.status.name} plan.',
        );
      }

      final activity = await RecoveryActivity.db.findById(
        session,
        activityId,
        transaction: tx,
      );
      if (activity == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Recovery activity not found.',
        );
      }

      final nextPinned = request.isPinned ?? activity.isPinned;
      final nextNote = request.clearTeacherNote
          ? null
          : (request.teacherNote != null
                ? validatedNote
                : activity.teacherNote);
      final noteChanged =
          request.clearTeacherNote || request.teacherNote != null;

      // Ensure pinned activities always carry a deterministic preservationKey
      // so regeneration can match them strictly by semantic identity.
      String? nextKey = activity.preservationKey;
      if ((nextPinned || activity.isTeacherAssigned) && nextKey == null) {
        nextKey = RecoveryMilestone7Rules.computePreservationKey(
          ActivitySemanticIdentity(
            conceptId: activity.conceptId.toString(),
            activityType: activity.activityType.name,
            relatedDocumentId: activity.relatedDocumentId?.toString(),
            relatedDocumentChunkId: activity.relatedDocumentChunkId?.toString(),
            relatedAssessmentId: activity.relatedAssessmentId?.toString(),
            title: activity.title,
          ),
        );
      }

      final RecoveryActivity saved;
      try {
        saved = await RecoveryActivity.db.updateRow(
          session,
          activity.copyWith(
            priority: request.priority ?? activity.priority,
            isPinned: nextPinned,
            teacherNote: nextNote,
            teacherNoteUpdatedAt: noteChanged
                ? now
                : activity.teacherNoteUpdatedAt,
            preservationKey: nextKey,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } on DatabaseQueryException catch (e) {
        if (e.code == PgErrorCode.uniqueViolation &&
            e.constraintName ==
                'recovery_activity_plan_preservation_unique_idx') {
          throw RecoveryException(
            reason: RecoveryErrorReason.alreadyExists,
            message:
                'Another pinned activity with identical semantic identity already exists on this plan.',
          );
        }
        rethrow;
      }

      await RecoveryPlan.db.updateRow(
        session,
        plan.copyWith(updatedAt: now),
        transaction: tx,
      );
      return saved;
    });

    return RecoveryPlanService.buildSingleActivityDto(session, updated);
  }

  /// Strict 5-step authorization chain for teacher plan-level guidance notes.
  static Future<RecoveryPlanSummaryDto> updatePlanNote(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue planId,
    required TeacherPlanNoteRequest request,
  }) async {
    final role = await RoleService.getVerifiedRole(session, teacherAuthUserId);
    if (role != AppRole.teacher) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'This operation is restricted to teacher accounts.',
      );
    }

    final String? validatedNote;
    try {
      validatedNote = RecoveryMilestone7Rules.validateNote(
        request.teacherNote,
        maxLength: RecoveryMilestone7Rules.maxPlanNoteLength,
      );
    } on FormatException catch (e) {
      throw RecoveryException(
        reason: RecoveryErrorReason.invalidInput,
        message: e.message,
      );
    }

    final lookupPlan = await RecoveryPlan.db.findById(session, planId);
    if (lookupPlan == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Recovery plan not found.',
      );
    }

    final now = DateTime.now().toUtc();
    final updated = await session.db.transaction((tx) async {
      final course = await Course.db.findById(
        session,
        lookupPlan.courseId,
        transaction: tx,
      );
      if (course == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Course not found.',
        );
      }
      if (course.instructorAuthUserId != teacherAuthUserId) {
        throw RecoveryException(
          reason: RecoveryErrorReason.forbidden,
          message: 'You do not own this course.',
        );
      }

      final lockedEnrollment = await RecoveryLockHelper.lockActiveEnrollment(
        session,
        transaction: tx,
        courseId: lookupPlan.courseId,
        studentAuthUserId: lookupPlan.studentAuthUserId,
      );
      if (lockedEnrollment == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notEnrolled,
          message: 'Student is not actively enrolled in this course.',
        );
      }

      final plan = await RecoveryLockHelper.lockPlanById(
        session,
        transaction: tx,
        planId: planId,
      );
      if (plan == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Recovery plan not found.',
        );
      }
      if (plan.status == RecoveryPlanStatus.superseded ||
          plan.status == RecoveryPlanStatus.cancelled) {
        throw RecoveryException(
          reason: RecoveryErrorReason.invalidState,
          message: 'Cannot update note on a ${plan.status.name} plan.',
        );
      }

      return (
        plan: await RecoveryPlan.db.updateRow(
          session,
          plan.copyWith(
            teacherNote: validatedNote,
            teacherNoteUpdatedAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        ),
        course: course,
      );
    });

    final activities = await RecoveryActivity.db.find(
      session,
      where: (t) => t.recoveryPlanId.equals(updated.plan.id!),
    );
    final totalMinutes = activities.fold<int>(
      0,
      (sum, a) => sum + a.estimatedMinutes,
    );
    return RecoveryPlanService.toSummaryDto(
      updated.plan,
      courseCode: updated.course.code,
      estimatedTotalMinutes: totalMinutes,
    );
  }

  static ({int page, int pageSize, int offset}) _validatePageOrThrow({
    required int page,
    required int pageSize,
  }) {
    try {
      return RecoveryMilestone7Rules.validatePage(
        page: page,
        pageSize: pageSize,
      );
    } on FormatException catch (e) {
      throw RecoveryException(
        reason: RecoveryErrorReason.invalidInput,
        message: e.message,
      );
    }
  }
}
