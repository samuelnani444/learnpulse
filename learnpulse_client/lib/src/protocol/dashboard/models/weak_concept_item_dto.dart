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
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Concept-level weak mastery item ordered by recovery priority.
abstract class WeakConceptItemDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WeakConceptItemDto._({
    required this.conceptId,
    required this.title,
    required this.courseId,
    required this.courseCode,
    required this.masteryPercent,
    required this.confidencePercent,
    required this.band,
    required this.suggestedAction,
    required this.targetRouteHint,
  });

  factory WeakConceptItemDto({
    required String conceptId,
    required String title,
    required String courseId,
    required String courseCode,
    required double masteryPercent,
    required double confidencePercent,
    required _idnk340j.MasteryBand band,
    required String suggestedAction,
    required String targetRouteHint,
  }) = _WeakConceptItemDtoImpl;

  factory WeakConceptItemDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return WeakConceptItemDto(
      conceptId: jsonSerialization['conceptId'] as String,
      title: jsonSerialization['title'] as String,
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      masteryPercent: (jsonSerialization['masteryPercent'] as num).toDouble(),
      confidencePercent: (jsonSerialization['confidencePercent'] as num)
          .toDouble(),
      band: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['band'] as String),
      ),
      suggestedAction: jsonSerialization['suggestedAction'] as String,
      targetRouteHint: jsonSerialization['targetRouteHint'] as String,
    );
  }

  String conceptId;

  String title;

  String courseId;

  String courseCode;

  double masteryPercent;

  double confidencePercent;

  _idnk340j.MasteryBand band;

  String suggestedAction;

  String targetRouteHint;

  /// Returns a shallow copy of this [WeakConceptItemDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WeakConceptItemDto copyWith({
    String? conceptId,
    String? title,
    String? courseId,
    String? courseCode,
    double? masteryPercent,
    double? confidencePercent,
    _idnk340j.MasteryBand? band,
    String? suggestedAction,
    String? targetRouteHint,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WeakConceptItemDto',
      'conceptId': conceptId,
      'title': title,
      'courseId': courseId,
      'courseCode': courseCode,
      'masteryPercent': masteryPercent,
      'confidencePercent': confidencePercent,
      'band': band.toJson(),
      'suggestedAction': suggestedAction,
      'targetRouteHint': targetRouteHint,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WeakConceptItemDto',
      'conceptId': conceptId,
      'title': title,
      'courseId': courseId,
      'courseCode': courseCode,
      'masteryPercent': masteryPercent,
      'confidencePercent': confidencePercent,
      'band': band.toJson(),
      'suggestedAction': suggestedAction,
      'targetRouteHint': targetRouteHint,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WeakConceptItemDtoImpl extends WeakConceptItemDto {
  _WeakConceptItemDtoImpl({
    required String conceptId,
    required String title,
    required String courseId,
    required String courseCode,
    required double masteryPercent,
    required double confidencePercent,
    required _idnk340j.MasteryBand band,
    required String suggestedAction,
    required String targetRouteHint,
  }) : super._(
         conceptId: conceptId,
         title: title,
         courseId: courseId,
         courseCode: courseCode,
         masteryPercent: masteryPercent,
         confidencePercent: confidencePercent,
         band: band,
         suggestedAction: suggestedAction,
         targetRouteHint: targetRouteHint,
       );

  /// Returns a shallow copy of this [WeakConceptItemDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WeakConceptItemDto copyWith({
    String? conceptId,
    String? title,
    String? courseId,
    String? courseCode,
    double? masteryPercent,
    double? confidencePercent,
    _idnk340j.MasteryBand? band,
    String? suggestedAction,
    String? targetRouteHint,
  }) {
    return WeakConceptItemDto(
      conceptId: conceptId ?? this.conceptId,
      title: title ?? this.title,
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      masteryPercent: masteryPercent ?? this.masteryPercent,
      confidencePercent: confidencePercent ?? this.confidencePercent,
      band: band ?? this.band,
      suggestedAction: suggestedAction ?? this.suggestedAction,
      targetRouteHint: targetRouteHint ?? this.targetRouteHint,
    );
  }
}
