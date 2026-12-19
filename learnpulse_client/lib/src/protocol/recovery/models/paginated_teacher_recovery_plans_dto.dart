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
import '../../recovery/models/teacher_cohort_recovery_plan_item_dto.dart'
    as _ifqyivz2;

/// Paginated cohort recovery plan list for a teacher-owned course.
abstract class PaginatedTeacherRecoveryPlansDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PaginatedTeacherRecoveryPlansDto._({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.hasMore,
  });

  factory PaginatedTeacherRecoveryPlansDto({
    required List<_ifqyivz2.TeacherCohortRecoveryPlanItemDto> items,
    required int page,
    required int pageSize,
    required int totalCount,
    required bool hasMore,
  }) = _PaginatedTeacherRecoveryPlansDtoImpl;

  factory PaginatedTeacherRecoveryPlansDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PaginatedTeacherRecoveryPlansDto(
      items: _ii81frjq.Protocol()
          .deserialize<List<_ifqyivz2.TeacherCohortRecoveryPlanItemDto>>(
            jsonSerialization['items'],
          ),
      page: jsonSerialization['page'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      totalCount: jsonSerialization['totalCount'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_ifqyivz2.TeacherCohortRecoveryPlanItemDto> items;

  int page;

  int pageSize;

  int totalCount;

  bool hasMore;

  /// Returns a shallow copy of this [PaginatedTeacherRecoveryPlansDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PaginatedTeacherRecoveryPlansDto copyWith({
    List<_ifqyivz2.TeacherCohortRecoveryPlanItemDto>? items,
    int? page,
    int? pageSize,
    int? totalCount,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaginatedTeacherRecoveryPlansDto',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'page': page,
      'pageSize': pageSize,
      'totalCount': totalCount,
      'hasMore': hasMore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PaginatedTeacherRecoveryPlansDto',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'page': page,
      'pageSize': pageSize,
      'totalCount': totalCount,
      'hasMore': hasMore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PaginatedTeacherRecoveryPlansDtoImpl
    extends PaginatedTeacherRecoveryPlansDto {
  _PaginatedTeacherRecoveryPlansDtoImpl({
    required List<_ifqyivz2.TeacherCohortRecoveryPlanItemDto> items,
    required int page,
    required int pageSize,
    required int totalCount,
    required bool hasMore,
  }) : super._(
         items: items,
         page: page,
         pageSize: pageSize,
         totalCount: totalCount,
         hasMore: hasMore,
       );

  /// Returns a shallow copy of this [PaginatedTeacherRecoveryPlansDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PaginatedTeacherRecoveryPlansDto copyWith({
    List<_ifqyivz2.TeacherCohortRecoveryPlanItemDto>? items,
    int? page,
    int? pageSize,
    int? totalCount,
    bool? hasMore,
  }) {
    return PaginatedTeacherRecoveryPlansDto(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      totalCount: totalCount ?? this.totalCount,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
