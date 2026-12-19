import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Global deadlock-free row-locking hierarchy for all recovery mutations.
///
/// Always acquires locks in this strict order inside a database transaction:
/// 1. Student's active `course_enrollment` row (`LockMode.forUpdate`).
/// 2. Affected `recovery_plan` row(s) ordered by `id ASC` (`LockMode.forUpdate`).
abstract final class RecoveryLockHelper {
  /// Locks the student's active enrollment row for `(courseId, studentAuthUserId)`.
  ///
  /// Returns `null` if no active enrollment exists.
  static Future<CourseEnrollment?> lockActiveEnrollment(
    Session session, {
    required Transaction transaction,
    required UuidValue courseId,
    required UuidValue studentAuthUserId,
  }) {
    return CourseEnrollment.db.findFirstRow(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(EnrollmentStatus.active),
      transaction: transaction,
      lockMode: LockMode.forUpdate,
      lockBehavior: LockBehavior.wait,
    );
  }

  /// Locks all active `recovery_plan` rows for `(courseId, studentAuthUserId)`
  /// in deterministic `id ASC` order to prevent deadlocks.
  static Future<List<RecoveryPlan>> lockActivePlans(
    Session session, {
    required Transaction transaction,
    required UuidValue courseId,
    required UuidValue studentAuthUserId,
  }) {
    return RecoveryPlan.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.status.equals(RecoveryPlanStatus.active),
      orderBy: (t) => t.id,
      transaction: transaction,
      lockMode: LockMode.forUpdate,
      lockBehavior: LockBehavior.wait,
    );
  }

  /// Locks a specific `recovery_plan` row by [planId] after enrollment lock.
  static Future<RecoveryPlan?> lockPlanById(
    Session session, {
    required Transaction transaction,
    required UuidValue planId,
  }) {
    return RecoveryPlan.db.findFirstRow(
      session,
      where: (t) => t.id.equals(planId),
      orderBy: (t) => t.id,
      transaction: transaction,
      lockMode: LockMode.forUpdate,
      lockBehavior: LockBehavior.wait,
    );
  }
}
