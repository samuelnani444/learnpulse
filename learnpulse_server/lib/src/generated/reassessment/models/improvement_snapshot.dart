/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:learnpulse_server/src/generated/protocol.dart' as _i8cyh6qv;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import '../../concepts/models/concept.dart' as _iirfap5y;
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../mastery/models/mastery_band.dart' as _idnk340j;
import '../../mastery/models/mastery_snapshot.dart' as _ithwqw8e;
import '../../reassessment/models/improvement_category.dart' as _inatm9at;
import '../../reassessment/models/reassessment_session.dart' as _imkdn9rj;

/// Server-only auditable improvement record comparing real baseline and
/// reassessment [MasterySnapshot] evidence for the same student and concept.
abstract class ImprovementSnapshot
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ImprovementSnapshot._({
    this.id,
    required this.studentAuthUserId,
    this.studentAuthUser,
    required this.courseId,
    this.course,
    required this.conceptId,
    this.concept,
    this.reassessmentSessionId,
    this.reassessmentSession,
    this.baselineSnapshotId,
    this.baselineSnapshot,
    this.reassessmentSnapshotId,
    this.reassessmentSnapshot,
    this.baselineMasteryPercent,
    this.reassessmentMasteryPercent,
    this.improvementDelta,
    required this.baselineBand,
    required this.reassessmentBand,
    required this.category,
    required this.algorithmVersion,
    DateTime? computedAt,
  }) : computedAt = computedAt ?? DateTime.now();

  factory ImprovementSnapshot({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    _is.UuidValue? reassessmentSessionId,
    _imkdn9rj.ReassessmentSession? reassessmentSession,
    _is.UuidValue? baselineSnapshotId,
    _ithwqw8e.MasterySnapshot? baselineSnapshot,
    _is.UuidValue? reassessmentSnapshotId,
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot,
    double? baselineMasteryPercent,
    double? reassessmentMasteryPercent,
    double? improvementDelta,
    required _idnk340j.MasteryBand baselineBand,
    required _idnk340j.MasteryBand reassessmentBand,
    required _inatm9at.ImprovementCategory category,
    required String algorithmVersion,
    DateTime? computedAt,
  }) = _ImprovementSnapshotImpl;

  factory ImprovementSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImprovementSnapshot(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      studentAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentAuthUserId'],
      ),
      studentAuthUser: jsonSerialization['studentAuthUser'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['studentAuthUser'],
            ),
      courseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['courseId'],
      ),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      conceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['conceptId'],
      ),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
      reassessmentSessionId: jsonSerialization['reassessmentSessionId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['reassessmentSessionId'],
            ),
      reassessmentSession: jsonSerialization['reassessmentSession'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_imkdn9rj.ReassessmentSession>(
              jsonSerialization['reassessmentSession'],
            ),
      baselineSnapshotId: jsonSerialization['baselineSnapshotId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['baselineSnapshotId'],
            ),
      baselineSnapshot: jsonSerialization['baselineSnapshot'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ithwqw8e.MasterySnapshot>(
              jsonSerialization['baselineSnapshot'],
            ),
      reassessmentSnapshotId:
          jsonSerialization['reassessmentSnapshotId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['reassessmentSnapshotId'],
            ),
      reassessmentSnapshot: jsonSerialization['reassessmentSnapshot'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ithwqw8e.MasterySnapshot>(
              jsonSerialization['reassessmentSnapshot'],
            ),
      baselineMasteryPercent:
          (jsonSerialization['baselineMasteryPercent'] as num?)?.toDouble(),
      reassessmentMasteryPercent:
          (jsonSerialization['reassessmentMasteryPercent'] as num?)?.toDouble(),
      improvementDelta: (jsonSerialization['improvementDelta'] as num?)
          ?.toDouble(),
      baselineBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['baselineBand'] as String),
      ),
      reassessmentBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['reassessmentBand'] as String),
      ),
      category: _inatm9at.ImprovementCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      algorithmVersion: jsonSerialization['algorithmVersion'] as String,
      computedAt: jsonSerialization['computedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['computedAt']),
    );
  }

  static final t = ImprovementSnapshotTable();

  static const db = ImprovementSnapshotRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  _is.UuidValue? reassessmentSessionId;

  _imkdn9rj.ReassessmentSession? reassessmentSession;

  _is.UuidValue? baselineSnapshotId;

  _ithwqw8e.MasterySnapshot? baselineSnapshot;

  _is.UuidValue? reassessmentSnapshotId;

  _ithwqw8e.MasterySnapshot? reassessmentSnapshot;

  double? baselineMasteryPercent;

  double? reassessmentMasteryPercent;

  double? improvementDelta;

  _idnk340j.MasteryBand baselineBand;

  _idnk340j.MasteryBand reassessmentBand;

  _inatm9at.ImprovementCategory category;

  String algorithmVersion;

  DateTime computedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ImprovementSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ImprovementSnapshot copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedImprovementSnapshot$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedImprovementSnapshot$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedImprovementSnapshot$concept(),
    _is.UuidValue? reassessmentSessionId = const _is.$UndefinedUuidValue(),
    _imkdn9rj.ReassessmentSession? reassessmentSession =
        const _UndefinedImprovementSnapshot$reassessmentSession(),
    _is.UuidValue? baselineSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? baselineSnapshot =
        const _UndefinedImprovementSnapshot$baselineSnapshot(),
    _is.UuidValue? reassessmentSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot =
        const _UndefinedImprovementSnapshot$baselineSnapshot(),
    double? baselineMasteryPercent,
    double? reassessmentMasteryPercent,
    double? improvementDelta,
    _idnk340j.MasteryBand? baselineBand,
    _idnk340j.MasteryBand? reassessmentBand,
    _inatm9at.ImprovementCategory? category,
    String? algorithmVersion,
    DateTime? computedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ImprovementSnapshot',
      if (id != null) 'id': id?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      if (reassessmentSessionId != null)
        'reassessmentSessionId': reassessmentSessionId?.toJson(),
      if (reassessmentSession != null)
        'reassessmentSession': reassessmentSession?.toJson(),
      if (baselineSnapshotId != null)
        'baselineSnapshotId': baselineSnapshotId?.toJson(),
      if (baselineSnapshot != null)
        'baselineSnapshot': baselineSnapshot?.toJson(),
      if (reassessmentSnapshotId != null)
        'reassessmentSnapshotId': reassessmentSnapshotId?.toJson(),
      if (reassessmentSnapshot != null)
        'reassessmentSnapshot': reassessmentSnapshot?.toJson(),
      if (baselineMasteryPercent != null)
        'baselineMasteryPercent': baselineMasteryPercent,
      if (reassessmentMasteryPercent != null)
        'reassessmentMasteryPercent': reassessmentMasteryPercent,
      if (improvementDelta != null) 'improvementDelta': improvementDelta,
      'baselineBand': baselineBand.toJson(),
      'reassessmentBand': reassessmentBand.toJson(),
      'category': category.toJson(),
      'algorithmVersion': algorithmVersion,
      'computedAt': computedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ImprovementSnapshotInclude include({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
    _imkdn9rj.ReassessmentSessionInclude? reassessmentSession,
    _ithwqw8e.MasterySnapshotInclude? baselineSnapshot,
    _ithwqw8e.MasterySnapshotInclude? reassessmentSnapshot,
  }) {
    return ImprovementSnapshotInclude._(
      studentAuthUser: studentAuthUser,
      course: course,
      concept: concept,
      reassessmentSession: reassessmentSession,
      baselineSnapshot: baselineSnapshot,
      reassessmentSnapshot: reassessmentSnapshot,
    );
  }

  static ImprovementSnapshotIncludeList includeList({
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImprovementSnapshotTable>? orderBy,
    _is.OrderByListBuilder<ImprovementSnapshotTable>? orderByList,
    ImprovementSnapshotInclude? include,
  }) {
    return ImprovementSnapshotIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ImprovementSnapshot.t),
      orderByList: orderByList?.call(ImprovementSnapshot.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedImprovementSnapshot$studentAuthUser
    extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedImprovementSnapshot$studentAuthUser();
}

class _UndefinedImprovementSnapshot$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedImprovementSnapshot$course();
}

class _UndefinedImprovementSnapshot$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedImprovementSnapshot$concept();
}

class _UndefinedImprovementSnapshot$reassessmentSession
    extends _is.UndefinedSentinel
    implements _imkdn9rj.ReassessmentSession {
  const _UndefinedImprovementSnapshot$reassessmentSession();
}

class _UndefinedImprovementSnapshot$baselineSnapshot
    extends _is.UndefinedSentinel
    implements _ithwqw8e.MasterySnapshot {
  const _UndefinedImprovementSnapshot$baselineSnapshot();
}

class _ImprovementSnapshotImpl extends ImprovementSnapshot {
  _ImprovementSnapshotImpl({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    _is.UuidValue? reassessmentSessionId,
    _imkdn9rj.ReassessmentSession? reassessmentSession,
    _is.UuidValue? baselineSnapshotId,
    _ithwqw8e.MasterySnapshot? baselineSnapshot,
    _is.UuidValue? reassessmentSnapshotId,
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot,
    double? baselineMasteryPercent,
    double? reassessmentMasteryPercent,
    double? improvementDelta,
    required _idnk340j.MasteryBand baselineBand,
    required _idnk340j.MasteryBand reassessmentBand,
    required _inatm9at.ImprovementCategory category,
    required String algorithmVersion,
    DateTime? computedAt,
  }) : super._(
         id: id,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         courseId: courseId,
         course: course,
         conceptId: conceptId,
         concept: concept,
         reassessmentSessionId: reassessmentSessionId,
         reassessmentSession: reassessmentSession,
         baselineSnapshotId: baselineSnapshotId,
         baselineSnapshot: baselineSnapshot,
         reassessmentSnapshotId: reassessmentSnapshotId,
         reassessmentSnapshot: reassessmentSnapshot,
         baselineMasteryPercent: baselineMasteryPercent,
         reassessmentMasteryPercent: reassessmentMasteryPercent,
         improvementDelta: improvementDelta,
         baselineBand: baselineBand,
         reassessmentBand: reassessmentBand,
         category: category,
         algorithmVersion: algorithmVersion,
         computedAt: computedAt,
       );

  /// Returns a shallow copy of this [ImprovementSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ImprovementSnapshot copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedImprovementSnapshot$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedImprovementSnapshot$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedImprovementSnapshot$concept(),
    _is.UuidValue? reassessmentSessionId = const _is.$UndefinedUuidValue(),
    _imkdn9rj.ReassessmentSession? reassessmentSession =
        const _UndefinedImprovementSnapshot$reassessmentSession(),
    _is.UuidValue? baselineSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? baselineSnapshot =
        const _UndefinedImprovementSnapshot$baselineSnapshot(),
    _is.UuidValue? reassessmentSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot =
        const _UndefinedImprovementSnapshot$baselineSnapshot(),
    Object? baselineMasteryPercent = _Undefined,
    Object? reassessmentMasteryPercent = _Undefined,
    Object? improvementDelta = _Undefined,
    _idnk340j.MasteryBand? baselineBand,
    _idnk340j.MasteryBand? reassessmentBand,
    _inatm9at.ImprovementCategory? category,
    String? algorithmVersion,
    DateTime? computedAt,
  }) {
    return ImprovementSnapshot(
      id: id is _is.UndefinedSentinel ? this.id : id,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentAuthUser: studentAuthUser is _is.UndefinedSentinel
          ? this.studentAuthUser?.copyWith()
          : studentAuthUser,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      conceptId: conceptId ?? this.conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      reassessmentSessionId: reassessmentSessionId is _is.UndefinedSentinel
          ? this.reassessmentSessionId
          : reassessmentSessionId,
      reassessmentSession: reassessmentSession is _is.UndefinedSentinel
          ? this.reassessmentSession?.copyWith()
          : reassessmentSession,
      baselineSnapshotId: baselineSnapshotId is _is.UndefinedSentinel
          ? this.baselineSnapshotId
          : baselineSnapshotId,
      baselineSnapshot: baselineSnapshot is _is.UndefinedSentinel
          ? this.baselineSnapshot?.copyWith()
          : baselineSnapshot,
      reassessmentSnapshotId: reassessmentSnapshotId is _is.UndefinedSentinel
          ? this.reassessmentSnapshotId
          : reassessmentSnapshotId,
      reassessmentSnapshot: reassessmentSnapshot is _is.UndefinedSentinel
          ? this.reassessmentSnapshot?.copyWith()
          : reassessmentSnapshot,
      baselineMasteryPercent: baselineMasteryPercent is double?
          ? baselineMasteryPercent
          : this.baselineMasteryPercent,
      reassessmentMasteryPercent: reassessmentMasteryPercent is double?
          ? reassessmentMasteryPercent
          : this.reassessmentMasteryPercent,
      improvementDelta: improvementDelta is double?
          ? improvementDelta
          : this.improvementDelta,
      baselineBand: baselineBand ?? this.baselineBand,
      reassessmentBand: reassessmentBand ?? this.reassessmentBand,
      category: category ?? this.category,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      computedAt: computedAt ?? this.computedAt,
    );
  }
}

class ImprovementSnapshotUpdateTable
    extends _is.UpdateTable<ImprovementSnapshotTable> {
  ImprovementSnapshotUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> studentAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.studentAuthUserId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> reassessmentSessionId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.reassessmentSessionId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> baselineSnapshotId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.baselineSnapshotId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> reassessmentSnapshotId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.reassessmentSnapshotId,
    value,
  );

  _is.ColumnValue<double, double> baselineMasteryPercent(double? value) =>
      _is.ColumnValue(
        table.baselineMasteryPercent,
        value,
      );

  _is.ColumnValue<double, double> reassessmentMasteryPercent(double? value) =>
      _is.ColumnValue(
        table.reassessmentMasteryPercent,
        value,
      );

  _is.ColumnValue<double, double> improvementDelta(double? value) =>
      _is.ColumnValue(
        table.improvementDelta,
        value,
      );

  _is.ColumnValue<_idnk340j.MasteryBand, _idnk340j.MasteryBand> baselineBand(
    _idnk340j.MasteryBand value,
  ) => _is.ColumnValue(
    table.baselineBand,
    value,
  );

  _is.ColumnValue<_idnk340j.MasteryBand, _idnk340j.MasteryBand>
  reassessmentBand(_idnk340j.MasteryBand value) => _is.ColumnValue(
    table.reassessmentBand,
    value,
  );

  _is.ColumnValue<_inatm9at.ImprovementCategory, _inatm9at.ImprovementCategory>
  category(_inatm9at.ImprovementCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> algorithmVersion(String value) =>
      _is.ColumnValue(
        table.algorithmVersion,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> computedAt(DateTime value) =>
      _is.ColumnValue(
        table.computedAt,
        value,
      );
}

class ImprovementSnapshotTable extends _is.Table<_is.UuidValue?> {
  ImprovementSnapshotTable({super.tableRelation})
    : super(tableName: 'improvement_snapshot') {
    updateTable = ImprovementSnapshotUpdateTable(this);
    studentAuthUserId = _is.ColumnUuid(
      'studentAuthUserId',
      this,
    );
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    reassessmentSessionId = _is.ColumnUuid(
      'reassessmentSessionId',
      this,
    );
    baselineSnapshotId = _is.ColumnUuid(
      'baselineSnapshotId',
      this,
    );
    reassessmentSnapshotId = _is.ColumnUuid(
      'reassessmentSnapshotId',
      this,
    );
    baselineMasteryPercent = _is.ColumnDouble(
      'baselineMasteryPercent',
      this,
    );
    reassessmentMasteryPercent = _is.ColumnDouble(
      'reassessmentMasteryPercent',
      this,
    );
    improvementDelta = _is.ColumnDouble(
      'improvementDelta',
      this,
    );
    baselineBand = _is.ColumnEnum(
      'baselineBand',
      this,
      _is.EnumSerialization.byName,
    );
    reassessmentBand = _is.ColumnEnum(
      'reassessmentBand',
      this,
      _is.EnumSerialization.byName,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    algorithmVersion = _is.ColumnString(
      'algorithmVersion',
      this,
    );
    computedAt = _is.ColumnDateTime(
      'computedAt',
      this,
      hasDefault: true,
    );
  }

  late final ImprovementSnapshotUpdateTable updateTable;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnUuid reassessmentSessionId;

  _imkdn9rj.ReassessmentSessionTable? _reassessmentSession;

  late final _is.ColumnUuid baselineSnapshotId;

  _ithwqw8e.MasterySnapshotTable? _baselineSnapshot;

  late final _is.ColumnUuid reassessmentSnapshotId;

  _ithwqw8e.MasterySnapshotTable? _reassessmentSnapshot;

  late final _is.ColumnDouble baselineMasteryPercent;

  late final _is.ColumnDouble reassessmentMasteryPercent;

  late final _is.ColumnDouble improvementDelta;

  late final _is.ColumnEnum<_idnk340j.MasteryBand> baselineBand;

  late final _is.ColumnEnum<_idnk340j.MasteryBand> reassessmentBand;

  late final _is.ColumnEnum<_inatm9at.ImprovementCategory> category;

  late final _is.ColumnString algorithmVersion;

  late final _is.ColumnDateTime computedAt;

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: ImprovementSnapshot.t.studentAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _studentAuthUser!;
  }

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: ImprovementSnapshot.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _iirfap5y.ConceptTable get concept {
    if (_concept != null) return _concept!;
    _concept = _is.createRelationTable(
      relationFieldName: 'concept',
      field: ImprovementSnapshot.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  _imkdn9rj.ReassessmentSessionTable get reassessmentSession {
    if (_reassessmentSession != null) return _reassessmentSession!;
    _reassessmentSession = _is.createRelationTable(
      relationFieldName: 'reassessmentSession',
      field: ImprovementSnapshot.t.reassessmentSessionId,
      foreignField: _imkdn9rj.ReassessmentSession.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) => _imkdn9rj.ReassessmentSessionTable(
        tableRelation: foreignTableRelation,
      ),
    );
    return _reassessmentSession!;
  }

  _ithwqw8e.MasterySnapshotTable get baselineSnapshot {
    if (_baselineSnapshot != null) return _baselineSnapshot!;
    _baselineSnapshot = _is.createRelationTable(
      relationFieldName: 'baselineSnapshot',
      field: ImprovementSnapshot.t.baselineSnapshotId,
      foreignField: _ithwqw8e.MasterySnapshot.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ithwqw8e.MasterySnapshotTable(tableRelation: foreignTableRelation),
    );
    return _baselineSnapshot!;
  }

  _ithwqw8e.MasterySnapshotTable get reassessmentSnapshot {
    if (_reassessmentSnapshot != null) return _reassessmentSnapshot!;
    _reassessmentSnapshot = _is.createRelationTable(
      relationFieldName: 'reassessmentSnapshot',
      field: ImprovementSnapshot.t.reassessmentSnapshotId,
      foreignField: _ithwqw8e.MasterySnapshot.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ithwqw8e.MasterySnapshotTable(tableRelation: foreignTableRelation),
    );
    return _reassessmentSnapshot!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    studentAuthUserId,
    courseId,
    conceptId,
    reassessmentSessionId,
    baselineSnapshotId,
    reassessmentSnapshotId,
    baselineMasteryPercent,
    reassessmentMasteryPercent,
    improvementDelta,
    baselineBand,
    reassessmentBand,
    category,
    algorithmVersion,
    computedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'studentAuthUser') {
      return studentAuthUser;
    }
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'concept') {
      return concept;
    }
    if (relationField == 'reassessmentSession') {
      return reassessmentSession;
    }
    if (relationField == 'baselineSnapshot') {
      return baselineSnapshot;
    }
    if (relationField == 'reassessmentSnapshot') {
      return reassessmentSnapshot;
    }
    return null;
  }
}

class ImprovementSnapshotInclude extends _is.IncludeObject {
  ImprovementSnapshotInclude._({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
    _imkdn9rj.ReassessmentSessionInclude? reassessmentSession,
    _ithwqw8e.MasterySnapshotInclude? baselineSnapshot,
    _ithwqw8e.MasterySnapshotInclude? reassessmentSnapshot,
  }) {
    _studentAuthUser = studentAuthUser;
    _course = course;
    _concept = concept;
    _reassessmentSession = reassessmentSession;
    _baselineSnapshot = baselineSnapshot;
    _reassessmentSnapshot = reassessmentSnapshot;
  }

  _iacs.AuthUserInclude? _studentAuthUser;

  _ihz1wd4b.CourseInclude? _course;

  _iirfap5y.ConceptInclude? _concept;

  _imkdn9rj.ReassessmentSessionInclude? _reassessmentSession;

  _ithwqw8e.MasterySnapshotInclude? _baselineSnapshot;

  _ithwqw8e.MasterySnapshotInclude? _reassessmentSnapshot;

  @override
  Map<String, _is.Include?> get includes => {
    'studentAuthUser': _studentAuthUser,
    'course': _course,
    'concept': _concept,
    'reassessmentSession': _reassessmentSession,
    'baselineSnapshot': _baselineSnapshot,
    'reassessmentSnapshot': _reassessmentSnapshot,
  };

  @override
  _is.Table<_is.UuidValue?> get table => ImprovementSnapshot.t;
}

class ImprovementSnapshotIncludeList extends _is.IncludeList {
  ImprovementSnapshotIncludeList._({
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ImprovementSnapshot.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ImprovementSnapshot.t;
}

class ImprovementSnapshotRepository {
  const ImprovementSnapshotRepository._();

  final attachRow = const ImprovementSnapshotAttachRowRepository._();

  final detachRow = const ImprovementSnapshotDetachRowRepository._();

  /// Returns a list of [ImprovementSnapshot]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ImprovementSnapshot>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImprovementSnapshotTable>? orderBy,
    _is.OrderByListBuilder<ImprovementSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    ImprovementSnapshotInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ImprovementSnapshot>(
      where: where?.call(ImprovementSnapshot.t),
      orderBy: orderBy?.call(ImprovementSnapshot.t),
      orderByList: orderByList?.call(ImprovementSnapshot.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ImprovementSnapshot]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ImprovementSnapshot.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ImprovementSnapshot>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImprovementSnapshotTable>? orderBy,
    _is.OrderByListBuilder<ImprovementSnapshotTable>? orderByList,
    ImprovementSnapshotInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ImprovementSnapshot>(
      where: where?.call(ImprovementSnapshot.t),
      orderBy: orderBy?.call(ImprovementSnapshot.t),
      orderByList: orderByList?.call(ImprovementSnapshot.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ImprovementSnapshot] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ImprovementSnapshot?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? where,
    int? offset,
    _is.OrderByBuilder<ImprovementSnapshotTable>? orderBy,
    _is.OrderByListBuilder<ImprovementSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    ImprovementSnapshotInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ImprovementSnapshot>(
      where: where?.call(ImprovementSnapshot.t),
      orderBy: orderBy?.call(ImprovementSnapshot.t),
      orderByList: orderByList?.call(ImprovementSnapshot.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ImprovementSnapshot] by its [id] or null if no such row exists.
  Future<ImprovementSnapshot?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ImprovementSnapshotInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ImprovementSnapshot>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ImprovementSnapshot]s in the list and returns the inserted rows.
  ///
  /// The returned [ImprovementSnapshot]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImprovementSnapshot>> insert(
    _is.DatabaseSession session,
    List<ImprovementSnapshot> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ImprovementSnapshot>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ImprovementSnapshot] and returns the inserted row.
  ///
  /// The returned [ImprovementSnapshot] will have its `id` field set.
  Future<ImprovementSnapshot> insertRow(
    _is.DatabaseSession session,
    ImprovementSnapshot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ImprovementSnapshot>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ImprovementSnapshot]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ImprovementSnapshot]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImprovementSnapshot>> upsert(
    _is.DatabaseSession session,
    List<ImprovementSnapshot> rows, {
    required _is.ColumnSelections<ImprovementSnapshotTable> conflictColumns,
    _is.ColumnSelections<ImprovementSnapshotTable>? updateColumns,
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ImprovementSnapshot>(
      rows,
      conflictColumns: conflictColumns(ImprovementSnapshot.t),
      updateColumns: updateColumns?.call(ImprovementSnapshot.t),
      updateWhere: updateWhere?.call(ImprovementSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ImprovementSnapshot] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ImprovementSnapshot] will have its `id` field set.
  Future<ImprovementSnapshot?> upsertRow(
    _is.DatabaseSession session,
    ImprovementSnapshot row, {
    required _is.ColumnSelections<ImprovementSnapshotTable> conflictColumns,
    _is.ColumnSelections<ImprovementSnapshotTable>? updateColumns,
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ImprovementSnapshot>(
      row,
      conflictColumns: conflictColumns(ImprovementSnapshot.t),
      updateColumns: updateColumns?.call(ImprovementSnapshot.t),
      updateWhere: updateWhere?.call(ImprovementSnapshot.t),
      transaction: transaction,
    );
  }

  /// Updates all [ImprovementSnapshot]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImprovementSnapshot>> update(
    _is.DatabaseSession session,
    List<ImprovementSnapshot> rows, {
    _is.ColumnSelections<ImprovementSnapshotTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ImprovementSnapshot>(
      rows,
      columns: columns?.call(ImprovementSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ImprovementSnapshot]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ImprovementSnapshot> updateRow(
    _is.DatabaseSession session,
    ImprovementSnapshot row, {
    _is.ColumnSelections<ImprovementSnapshotTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ImprovementSnapshot>(
      row,
      columns: columns?.call(ImprovementSnapshot.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ImprovementSnapshot] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ImprovementSnapshot?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ImprovementSnapshotUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ImprovementSnapshot>(
      id,
      columnValues: columnValues(ImprovementSnapshot.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ImprovementSnapshot]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImprovementSnapshot>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ImprovementSnapshotUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ImprovementSnapshotTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImprovementSnapshotTable>? orderBy,
    _is.OrderByListBuilder<ImprovementSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ImprovementSnapshot>(
      columnValues: columnValues(ImprovementSnapshot.t.updateTable),
      where: where(ImprovementSnapshot.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ImprovementSnapshot.t),
      orderByList: orderByList?.call(ImprovementSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ImprovementSnapshot]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImprovementSnapshot>> delete(
    _is.DatabaseSession session,
    List<ImprovementSnapshot> rows, {
    _is.OrderByBuilder<ImprovementSnapshotTable>? orderBy,
    _is.OrderByListBuilder<ImprovementSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ImprovementSnapshot>(
      rows,
      orderBy: orderBy?.call(ImprovementSnapshot.t),
      orderByList: orderByList?.call(ImprovementSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ImprovementSnapshot].
  Future<ImprovementSnapshot> deleteRow(
    _is.DatabaseSession session,
    ImprovementSnapshot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ImprovementSnapshot>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImprovementSnapshot>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ImprovementSnapshotTable> where,
    _is.OrderByBuilder<ImprovementSnapshotTable>? orderBy,
    _is.OrderByListBuilder<ImprovementSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ImprovementSnapshot>(
      where: where(ImprovementSnapshot.t),
      orderBy: orderBy?.call(ImprovementSnapshot.t),
      orderByList: orderByList?.call(ImprovementSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImprovementSnapshotTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ImprovementSnapshot>(
      where: where?.call(ImprovementSnapshot.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ImprovementSnapshot] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ImprovementSnapshotTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ImprovementSnapshot>(
      where: where(ImprovementSnapshot.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ImprovementSnapshotAttachRowRepository {
  const ImprovementSnapshotAttachRowRepository._();

  /// Creates a relation between the given [ImprovementSnapshot] and [AuthUser]
  /// by setting the [ImprovementSnapshot]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.studentAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ImprovementSnapshot] and [Course]
  /// by setting the [ImprovementSnapshot]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      courseId: course.id,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ImprovementSnapshot] and [Concept]
  /// by setting the [ImprovementSnapshot]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      conceptId: concept.id,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.conceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ImprovementSnapshot] and [ReassessmentSession]
  /// by setting the [ImprovementSnapshot]'s foreign key `reassessmentSessionId` to refer to the [ReassessmentSession].
  Future<void> reassessmentSession(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot,
    _imkdn9rj.ReassessmentSession reassessmentSession, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      reassessmentSessionId: reassessmentSession.id,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.reassessmentSessionId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ImprovementSnapshot] and [MasterySnapshot]
  /// by setting the [ImprovementSnapshot]'s foreign key `baselineSnapshotId` to refer to the [MasterySnapshot].
  Future<void> baselineSnapshot(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot,
    _ithwqw8e.MasterySnapshot baselineSnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }
    if (baselineSnapshot.id == null) {
      throw ArgumentError.notNull('baselineSnapshot.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      baselineSnapshotId: baselineSnapshot.id,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.baselineSnapshotId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ImprovementSnapshot] and [MasterySnapshot]
  /// by setting the [ImprovementSnapshot]'s foreign key `reassessmentSnapshotId` to refer to the [MasterySnapshot].
  Future<void> reassessmentSnapshot(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot,
    _ithwqw8e.MasterySnapshot reassessmentSnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }
    if (reassessmentSnapshot.id == null) {
      throw ArgumentError.notNull('reassessmentSnapshot.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      reassessmentSnapshotId: reassessmentSnapshot.id,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.reassessmentSnapshotId],
      transaction: transaction,
    );
  }
}

class ImprovementSnapshotDetachRowRepository {
  const ImprovementSnapshotDetachRowRepository._();

  /// Detaches the relation between this [ImprovementSnapshot] and the [ReassessmentSession] set in `reassessmentSession`
  /// by setting the [ImprovementSnapshot]'s foreign key `reassessmentSessionId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> reassessmentSession(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      reassessmentSessionId: null,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.reassessmentSessionId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [ImprovementSnapshot] and the [MasterySnapshot] set in `baselineSnapshot`
  /// by setting the [ImprovementSnapshot]'s foreign key `baselineSnapshotId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> baselineSnapshot(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      baselineSnapshotId: null,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.baselineSnapshotId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [ImprovementSnapshot] and the [MasterySnapshot] set in `reassessmentSnapshot`
  /// by setting the [ImprovementSnapshot]'s foreign key `reassessmentSnapshotId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> reassessmentSnapshot(
    _is.DatabaseSession session,
    ImprovementSnapshot improvementSnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (improvementSnapshot.id == null) {
      throw ArgumentError.notNull('improvementSnapshot.id');
    }

    var $improvementSnapshot = improvementSnapshot.copyWith(
      reassessmentSnapshotId: null,
    );
    await session.db.updateRow<ImprovementSnapshot>(
      $improvementSnapshot,
      columns: [ImprovementSnapshot.t.reassessmentSnapshotId],
      transaction: transaction,
    );
  }
}
