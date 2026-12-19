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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Client-safe view of a student's daily recovery study budget preference.
abstract class StudentStudyBudgetDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentStudyBudgetDto._({
    required this.dailyStudyBudgetMinutes,
    this.updatedAt,
  });

  factory StudentStudyBudgetDto({
    required int dailyStudyBudgetMinutes,
    DateTime? updatedAt,
  }) = _StudentStudyBudgetDtoImpl;

  factory StudentStudyBudgetDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StudentStudyBudgetDto(
      dailyStudyBudgetMinutes:
          jsonSerialization['dailyStudyBudgetMinutes'] as int,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  int dailyStudyBudgetMinutes;

  DateTime? updatedAt;

  /// Returns a shallow copy of this [StudentStudyBudgetDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentStudyBudgetDto copyWith({
    int? dailyStudyBudgetMinutes,
    DateTime? updatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentStudyBudgetDto',
      'dailyStudyBudgetMinutes': dailyStudyBudgetMinutes,
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentStudyBudgetDto',
      'dailyStudyBudgetMinutes': dailyStudyBudgetMinutes,
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StudentStudyBudgetDtoImpl extends StudentStudyBudgetDto {
  _StudentStudyBudgetDtoImpl({
    required int dailyStudyBudgetMinutes,
    DateTime? updatedAt,
  }) : super._(
         dailyStudyBudgetMinutes: dailyStudyBudgetMinutes,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentStudyBudgetDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentStudyBudgetDto copyWith({
    int? dailyStudyBudgetMinutes,
    DateTime? updatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return StudentStudyBudgetDto(
      dailyStudyBudgetMinutes:
          dailyStudyBudgetMinutes ?? this.dailyStudyBudgetMinutes,
      updatedAt: updatedAt is _isc.UndefinedSentinel
          ? this.updatedAt
          : updatedAt,
    );
  }
}
