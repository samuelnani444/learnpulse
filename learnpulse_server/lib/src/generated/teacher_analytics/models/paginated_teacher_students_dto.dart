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
import 'package:learnpulse_server/src/generated/protocol.dart' as _i8cyh6qv;
import 'package:serverpod/serverpod.dart' as _is;
import '../../teacher_analytics/models/teacher_student_row_dto.dart'
    as _ij1uclmc;

/// Paginated list of enrolled student progress summaries for a teacher course.
abstract class PaginatedTeacherStudentsDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PaginatedTeacherStudentsDto._({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.hasMore,
  });

  factory PaginatedTeacherStudentsDto({
    required List<_ij1uclmc.TeacherStudentRowDto> items,
    required int page,
    required int pageSize,
    required int totalCount,
    required bool hasMore,
  }) = _PaginatedTeacherStudentsDtoImpl;

  factory PaginatedTeacherStudentsDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PaginatedTeacherStudentsDto(
      items: _i8cyh6qv.Protocol()
          .deserialize<List<_ij1uclmc.TeacherStudentRowDto>>(
            jsonSerialization['items'],
          ),
      page: jsonSerialization['page'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      totalCount: jsonSerialization['totalCount'] as int,
      hasMore: _is.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_ij1uclmc.TeacherStudentRowDto> items;

  int page;

  int pageSize;

  int totalCount;

  bool hasMore;

  /// Returns a shallow copy of this [PaginatedTeacherStudentsDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PaginatedTeacherStudentsDto copyWith({
    List<_ij1uclmc.TeacherStudentRowDto>? items,
    int? page,
    int? pageSize,
    int? totalCount,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaginatedTeacherStudentsDto',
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
      '__className__': 'PaginatedTeacherStudentsDto',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'page': page,
      'pageSize': pageSize,
      'totalCount': totalCount,
      'hasMore': hasMore,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _PaginatedTeacherStudentsDtoImpl extends PaginatedTeacherStudentsDto {
  _PaginatedTeacherStudentsDtoImpl({
    required List<_ij1uclmc.TeacherStudentRowDto> items,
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

  /// Returns a shallow copy of this [PaginatedTeacherStudentsDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PaginatedTeacherStudentsDto copyWith({
    List<_ij1uclmc.TeacherStudentRowDto>? items,
    int? page,
    int? pageSize,
    int? totalCount,
    bool? hasMore,
  }) {
    return PaginatedTeacherStudentsDto(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      totalCount: totalCount ?? this.totalCount,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
