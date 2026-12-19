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
import '../../dashboard/models/learning_activity_dto.dart' as _ijxhto33;

/// Paginated response for student learning activity history.
abstract class PaginatedActivitiesDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PaginatedActivitiesDto._({
    required this.items,
    required this.limit,
    required this.offset,
    required this.totalCount,
    required this.hasMore,
  });

  factory PaginatedActivitiesDto({
    required List<_ijxhto33.LearningActivityDto> items,
    required int limit,
    required int offset,
    required int totalCount,
    required bool hasMore,
  }) = _PaginatedActivitiesDtoImpl;

  factory PaginatedActivitiesDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PaginatedActivitiesDto(
      items: _ii81frjq.Protocol()
          .deserialize<List<_ijxhto33.LearningActivityDto>>(
            jsonSerialization['items'],
          ),
      limit: jsonSerialization['limit'] as int,
      offset: jsonSerialization['offset'] as int,
      totalCount: jsonSerialization['totalCount'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_ijxhto33.LearningActivityDto> items;

  int limit;

  int offset;

  int totalCount;

  bool hasMore;

  /// Returns a shallow copy of this [PaginatedActivitiesDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PaginatedActivitiesDto copyWith({
    List<_ijxhto33.LearningActivityDto>? items,
    int? limit,
    int? offset,
    int? totalCount,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaginatedActivitiesDto',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'limit': limit,
      'offset': offset,
      'totalCount': totalCount,
      'hasMore': hasMore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PaginatedActivitiesDto',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'limit': limit,
      'offset': offset,
      'totalCount': totalCount,
      'hasMore': hasMore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PaginatedActivitiesDtoImpl extends PaginatedActivitiesDto {
  _PaginatedActivitiesDtoImpl({
    required List<_ijxhto33.LearningActivityDto> items,
    required int limit,
    required int offset,
    required int totalCount,
    required bool hasMore,
  }) : super._(
         items: items,
         limit: limit,
         offset: offset,
         totalCount: totalCount,
         hasMore: hasMore,
       );

  /// Returns a shallow copy of this [PaginatedActivitiesDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PaginatedActivitiesDto copyWith({
    List<_ijxhto33.LearningActivityDto>? items,
    int? limit,
    int? offset,
    int? totalCount,
    bool? hasMore,
  }) {
    return PaginatedActivitiesDto(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
      totalCount: totalCount ?? this.totalCount,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
