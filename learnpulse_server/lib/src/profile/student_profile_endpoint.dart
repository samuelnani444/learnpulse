import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../auth/role_service.dart';
import '../generated/protocol.dart';
import 'profile_validator.dart';

/// Authenticated endpoint for the current user's role/onboarding state and
/// self-service student profile management.
///
/// Ownership is always derived from `session.authenticated.authUserId`. No
/// method accepts a target user ID or role field.
class StudentProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the authenticated caller's server-controlled role, onboarding
  /// status, and student profile (if created).
  ///
  /// Does not expose `authUserId`.
  Future<CurrentUserState> getCurrentUser(Session session) async {
    final authUserId = _requireAuthUserId(session);
    final appUser = await RoleService.getOrProvisionAppUser(
      session,
      authUserId,
    );
    final profile = await StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    return CurrentUserState(
      role: appUser.role,
      studentProfile: profile == null ? null : _toDto(profile),
      onboardingComplete: profile != null,
    );
  }

  /// Returns the authenticated student's own profile.
  Future<StudentProfileDto> getMyProfile(Session session) async {
    final authUserId = _requireAuthUserId(session);
    await RoleService.requireStudentRole(session, authUserId);

    final profile = await StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw ProfileException(
        reason: ProfileErrorReason.notFound,
        message: 'Student profile has not been created yet.',
      );
    }
    return _toDto(profile);
  }

  /// Creates the authenticated student's profile during onboarding.
  ///
  /// Restricted to users with [AppRole.student]. Fails with
  /// [ProfileErrorReason.alreadyExists] if a profile already exists.
  Future<StudentProfileDto> completeProfile(
    Session session,
    StudentProfileRequest request,
  ) async {
    final authUserId = _requireAuthUserId(session);
    final validated = _validateOrThrow(request);

    final profile = await session.db.transaction((tx) async {
      await RoleService.requireStudentRole(
        session,
        authUserId,
        transaction: tx,
      );

      final existing = await StudentProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        transaction: tx,
      );
      if (existing != null) {
        throw ProfileException(
          reason: ProfileErrorReason.alreadyExists,
          message: 'Student profile already exists.',
        );
      }

      final now = DateTime.now().toUtc();
      try {
        return await StudentProfile.db.insertRow(
          session,
          StudentProfile(
            authUserId: authUserId,
            displayName: validated.displayName,
            institution: validated.institution,
            program: validated.program,
            yearOfStudy: validated.yearOfStudy,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } on DatabaseQueryException catch (e) {
        if (e.code == PgErrorCode.uniqueViolation) {
          throw ProfileException(
            reason: ProfileErrorReason.alreadyExists,
            message: 'Student profile already exists.',
          );
        }
        rethrow;
      }
    });

    return _toDto(profile);
  }

  /// Updates only the permitted academic fields on the authenticated student's
  /// own profile.
  ///
  /// Restricted to users with [AppRole.student]. Never alters `authUserId`,
  /// `createdAt`, `app_user.role`, or authentication scopes.
  Future<StudentProfileDto> updateMyProfile(
    Session session,
    StudentProfileRequest request,
  ) async {
    final authUserId = _requireAuthUserId(session);
    final validated = _validateOrThrow(request);

    final updated = await session.db.transaction((tx) async {
      await RoleService.requireStudentRole(
        session,
        authUserId,
        transaction: tx,
      );

      final existing = await StudentProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        transaction: tx,
      );
      if (existing == null) {
        throw ProfileException(
          reason: ProfileErrorReason.notFound,
          message: 'Student profile has not been created yet.',
        );
      }

      return await StudentProfile.db.updateRow(
        session,
        existing.copyWith(
          displayName: validated.displayName,
          institution: validated.institution,
          program: validated.program,
          yearOfStudy: validated.yearOfStudy,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });

    return _toDto(updated);
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw ProfileException(
        reason: ProfileErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  ValidatedStudentProfileInput _validateOrThrow(StudentProfileRequest request) {
    try {
      return ProfileValidator.validate(
        displayName: request.displayName,
        institution: request.institution,
        program: request.program,
        yearOfStudy: request.yearOfStudy,
      );
    } on FormatException catch (e) {
      throw ProfileException(
        reason: ProfileErrorReason.invalidInput,
        message: e.message,
      );
    }
  }

  StudentProfileDto _toDto(StudentProfile profile) {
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
