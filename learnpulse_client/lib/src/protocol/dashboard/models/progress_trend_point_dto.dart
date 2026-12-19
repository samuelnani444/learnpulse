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

/// Single longitudinal mastery and completion snapshot.
abstract class ProgressTrendPointDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProgressTrendPointDto._({
    required this.label,
    required this.recordedAt,
    required this.masteryPercent,
    required this.completionPercent,
  });

  factory ProgressTrendPointDto({
    required String label,
    required DateTime recordedAt,
    required double masteryPercent,
    required double completionPercent,
  }) = _ProgressTrendPointDtoImpl;

  factory ProgressTrendPointDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ProgressTrendPointDto(
      label: jsonSerialization['label'] as String,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      masteryPercent: (jsonSerialization['masteryPercent'] as num).toDouble(),
      completionPercent: (jsonSerialization['completionPercent'] as num)
          .toDouble(),
    );
  }

  String label;

  DateTime recordedAt;

  double masteryPercent;

  double completionPercent;

  /// Returns a shallow copy of this [ProgressTrendPointDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProgressTrendPointDto copyWith({
    String? label,
    DateTime? recordedAt,
    double? masteryPercent,
    double? completionPercent,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProgressTrendPointDto',
      'label': label,
      'recordedAt': recordedAt.toJson(),
      'masteryPercent': masteryPercent,
      'completionPercent': completionPercent,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProgressTrendPointDto',
      'label': label,
      'recordedAt': recordedAt.toJson(),
      'masteryPercent': masteryPercent,
      'completionPercent': completionPercent,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProgressTrendPointDtoImpl extends ProgressTrendPointDto {
  _ProgressTrendPointDtoImpl({
    required String label,
    required DateTime recordedAt,
    required double masteryPercent,
    required double completionPercent,
  }) : super._(
         label: label,
         recordedAt: recordedAt,
         masteryPercent: masteryPercent,
         completionPercent: completionPercent,
       );

  /// Returns a shallow copy of this [ProgressTrendPointDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProgressTrendPointDto copyWith({
    String? label,
    DateTime? recordedAt,
    double? masteryPercent,
    double? completionPercent,
  }) {
    return ProgressTrendPointDto(
      label: label ?? this.label,
      recordedAt: recordedAt ?? this.recordedAt,
      masteryPercent: masteryPercent ?? this.masteryPercent,
      completionPercent: completionPercent ?? this.completionPercent,
    );
  }
}
