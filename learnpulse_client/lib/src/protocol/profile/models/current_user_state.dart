/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:learnpulse_client/src/protocol/protocol.dart' as _ii81frjq;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../auth/models/app_role.dart' as _idtzlp0q;
import '../../profile/models/student_profile_dto.dart' as _i9ik1wrp;

/// Authenticated caller's role and onboarding status.
///
/// Intentionally omits `authUserId` to minimize client-exposed identifiers.
abstract class CurrentUserState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CurrentUserState._({
    required this.role,
    this.studentProfile,
    required this.onboardingComplete,
  });

  factory CurrentUserState({
    required _idtzlp0q.AppRole role,
    _i9ik1wrp.StudentProfileDto? studentProfile,
    required bool onboardingComplete,
  }) = _CurrentUserStateImpl;

  factory CurrentUserState.fromJson(Map<String, dynamic> jsonSerialization) {
    return CurrentUserState(
      role: _idtzlp0q.AppRole.fromJson((jsonSerialization['role'] as String)),
      studentProfile: jsonSerialization['studentProfile'] == null
          ? null
          : _ii81frjq.Protocol().deserialize<_i9ik1wrp.StudentProfileDto>(
              jsonSerialization['studentProfile'],
            ),
      onboardingComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['onboardingComplete'],
      ),
    );
  }

  _idtzlp0q.AppRole role;

  _i9ik1wrp.StudentProfileDto? studentProfile;

  bool onboardingComplete;

  /// Returns a shallow copy of this [CurrentUserState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CurrentUserState copyWith({
    _idtzlp0q.AppRole? role,
    _i9ik1wrp.StudentProfileDto? studentProfile =
        const _UndefinedCurrentUserState$studentProfile(),
    bool? onboardingComplete,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CurrentUserState',
      'role': role.toJson(),
      if (studentProfile != null) 'studentProfile': studentProfile?.toJson(),
      'onboardingComplete': onboardingComplete,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CurrentUserState',
      'role': role.toJson(),
      if (studentProfile != null)
        'studentProfile': studentProfile?.toJsonForProtocol(),
      'onboardingComplete': onboardingComplete,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCurrentUserState$studentProfile extends _isc.UndefinedSentinel
    implements _i9ik1wrp.StudentProfileDto {
  const _UndefinedCurrentUserState$studentProfile();
}

class _CurrentUserStateImpl extends CurrentUserState {
  _CurrentUserStateImpl({
    required _idtzlp0q.AppRole role,
    _i9ik1wrp.StudentProfileDto? studentProfile,
    required bool onboardingComplete,
  }) : super._(
         role: role,
         studentProfile: studentProfile,
         onboardingComplete: onboardingComplete,
       );

  /// Returns a shallow copy of this [CurrentUserState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CurrentUserState copyWith({
    _idtzlp0q.AppRole? role,
    _i9ik1wrp.StudentProfileDto? studentProfile =
        const _UndefinedCurrentUserState$studentProfile(),
    bool? onboardingComplete,
  }) {
    return CurrentUserState(
      role: role ?? this.role,
      studentProfile: studentProfile is _isc.UndefinedSentinel
          ? this.studentProfile?.copyWith()
          : studentProfile,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    );
  }
}
