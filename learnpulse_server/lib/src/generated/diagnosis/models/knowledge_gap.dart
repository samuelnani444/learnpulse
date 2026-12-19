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
import '../../diagnosis/models/gap_severity.dart' as _ii5jzluq;
import '../../diagnosis/models/gap_status.dart' as _ij4xr9gk;
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Server-only persisted knowledge gap record derived deterministically from
/// real mastery snapshots and the approved prerequisite concept DAG.
abstract class KnowledgeGap
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  KnowledgeGap._({
    this.id,
    required this.studentAuthUserId,
    this.studentAuthUser,
    required this.courseId,
    this.course,
    required this.conceptId,
    this.concept,
    required this.masteryPercent,
    required this.confidence,
    required this.band,
    required this.severity,
    required this.diagnosisReason,
    bool? isPrerequisiteRelated,
    bool? isUnassessed,
    _ij4xr9gk.GapStatus? status,
    int? evidenceCount,
    required this.algorithmVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.resolvedAt,
  }) : isPrerequisiteRelated = isPrerequisiteRelated ?? false,
       isUnassessed = isUnassessed ?? false,
       status = status ?? _ij4xr9gk.GapStatus.active,
       evidenceCount = evidenceCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory KnowledgeGap({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required double masteryPercent,
    required double confidence,
    required _idnk340j.MasteryBand band,
    required _ii5jzluq.GapSeverity severity,
    required String diagnosisReason,
    bool? isPrerequisiteRelated,
    bool? isUnassessed,
    _ij4xr9gk.GapStatus? status,
    int? evidenceCount,
    required String algorithmVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
  }) = _KnowledgeGapImpl;

  factory KnowledgeGap.fromJson(Map<String, dynamic> jsonSerialization) {
    return KnowledgeGap(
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
      masteryPercent: (jsonSerialization['masteryPercent'] as num).toDouble(),
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      band: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['band'] as String),
      ),
      severity: _ii5jzluq.GapSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      diagnosisReason: jsonSerialization['diagnosisReason'] as String,
      isPrerequisiteRelated: jsonSerialization['isPrerequisiteRelated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isPrerequisiteRelated'],
            ),
      isUnassessed: jsonSerialization['isUnassessed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isUnassessed']),
      status: jsonSerialization['status'] == null
          ? null
          : _ij4xr9gk.GapStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      evidenceCount: jsonSerialization['evidenceCount'] as int?,
      algorithmVersion: jsonSerialization['algorithmVersion'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = KnowledgeGapTable();

  static const db = KnowledgeGapRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  double masteryPercent;

  double confidence;

  _idnk340j.MasteryBand band;

  _ii5jzluq.GapSeverity severity;

  String diagnosisReason;

  bool isPrerequisiteRelated;

  bool isUnassessed;

  _ij4xr9gk.GapStatus status;

  int evidenceCount;

  String algorithmVersion;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? resolvedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [KnowledgeGap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  KnowledgeGap copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedKnowledgeGap$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedKnowledgeGap$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedKnowledgeGap$concept(),
    double? masteryPercent,
    double? confidence,
    _idnk340j.MasteryBand? band,
    _ii5jzluq.GapSeverity? severity,
    String? diagnosisReason,
    bool? isPrerequisiteRelated,
    bool? isUnassessed,
    _ij4xr9gk.GapStatus? status,
    int? evidenceCount,
    String? algorithmVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KnowledgeGap',
      if (id != null) 'id': id?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      'masteryPercent': masteryPercent,
      'confidence': confidence,
      'band': band.toJson(),
      'severity': severity.toJson(),
      'diagnosisReason': diagnosisReason,
      'isPrerequisiteRelated': isPrerequisiteRelated,
      'isUnassessed': isUnassessed,
      'status': status.toJson(),
      'evidenceCount': evidenceCount,
      'algorithmVersion': algorithmVersion,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static KnowledgeGapInclude include({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
  }) {
    return KnowledgeGapInclude._(
      studentAuthUser: studentAuthUser,
      course: course,
      concept: concept,
    );
  }

  static KnowledgeGapIncludeList includeList({
    _is.WhereExpressionBuilder<KnowledgeGapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapTable>? orderByList,
    KnowledgeGapInclude? include,
  }) {
    return KnowledgeGapIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KnowledgeGap.t),
      orderByList: orderByList?.call(KnowledgeGap.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedKnowledgeGap$studentAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedKnowledgeGap$studentAuthUser();
}

class _UndefinedKnowledgeGap$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedKnowledgeGap$course();
}

class _UndefinedKnowledgeGap$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedKnowledgeGap$concept();
}

class _KnowledgeGapImpl extends KnowledgeGap {
  _KnowledgeGapImpl({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required double masteryPercent,
    required double confidence,
    required _idnk340j.MasteryBand band,
    required _ii5jzluq.GapSeverity severity,
    required String diagnosisReason,
    bool? isPrerequisiteRelated,
    bool? isUnassessed,
    _ij4xr9gk.GapStatus? status,
    int? evidenceCount,
    required String algorithmVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         courseId: courseId,
         course: course,
         conceptId: conceptId,
         concept: concept,
         masteryPercent: masteryPercent,
         confidence: confidence,
         band: band,
         severity: severity,
         diagnosisReason: diagnosisReason,
         isPrerequisiteRelated: isPrerequisiteRelated,
         isUnassessed: isUnassessed,
         status: status,
         evidenceCount: evidenceCount,
         algorithmVersion: algorithmVersion,
         createdAt: createdAt,
         updatedAt: updatedAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [KnowledgeGap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  KnowledgeGap copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedKnowledgeGap$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedKnowledgeGap$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedKnowledgeGap$concept(),
    double? masteryPercent,
    double? confidence,
    _idnk340j.MasteryBand? band,
    _ii5jzluq.GapSeverity? severity,
    String? diagnosisReason,
    bool? isPrerequisiteRelated,
    bool? isUnassessed,
    _ij4xr9gk.GapStatus? status,
    int? evidenceCount,
    String? algorithmVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  }) {
    return KnowledgeGap(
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
      masteryPercent: masteryPercent ?? this.masteryPercent,
      confidence: confidence ?? this.confidence,
      band: band ?? this.band,
      severity: severity ?? this.severity,
      diagnosisReason: diagnosisReason ?? this.diagnosisReason,
      isPrerequisiteRelated:
          isPrerequisiteRelated ?? this.isPrerequisiteRelated,
      isUnassessed: isUnassessed ?? this.isUnassessed,
      status: status ?? this.status,
      evidenceCount: evidenceCount ?? this.evidenceCount,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class KnowledgeGapUpdateTable extends _is.UpdateTable<KnowledgeGapTable> {
  KnowledgeGapUpdateTable(super.table);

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

  _is.ColumnValue<double, double> masteryPercent(double value) =>
      _is.ColumnValue(
        table.masteryPercent,
        value,
      );

  _is.ColumnValue<double, double> confidence(double value) => _is.ColumnValue(
    table.confidence,
    value,
  );

  _is.ColumnValue<_idnk340j.MasteryBand, _idnk340j.MasteryBand> band(
    _idnk340j.MasteryBand value,
  ) => _is.ColumnValue(
    table.band,
    value,
  );

  _is.ColumnValue<_ii5jzluq.GapSeverity, _ii5jzluq.GapSeverity> severity(
    _ii5jzluq.GapSeverity value,
  ) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<String, String> diagnosisReason(String value) =>
      _is.ColumnValue(
        table.diagnosisReason,
        value,
      );

  _is.ColumnValue<bool, bool> isPrerequisiteRelated(bool value) =>
      _is.ColumnValue(
        table.isPrerequisiteRelated,
        value,
      );

  _is.ColumnValue<bool, bool> isUnassessed(bool value) => _is.ColumnValue(
    table.isUnassessed,
    value,
  );

  _is.ColumnValue<_ij4xr9gk.GapStatus, _ij4xr9gk.GapStatus> status(
    _ij4xr9gk.GapStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> evidenceCount(int value) => _is.ColumnValue(
    table.evidenceCount,
    value,
  );

  _is.ColumnValue<String, String> algorithmVersion(String value) =>
      _is.ColumnValue(
        table.algorithmVersion,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class KnowledgeGapTable extends _is.Table<_is.UuidValue?> {
  KnowledgeGapTable({super.tableRelation}) : super(tableName: 'knowledge_gap') {
    updateTable = KnowledgeGapUpdateTable(this);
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
    masteryPercent = _is.ColumnDouble(
      'masteryPercent',
      this,
    );
    confidence = _is.ColumnDouble(
      'confidence',
      this,
    );
    band = _is.ColumnEnum(
      'band',
      this,
      _is.EnumSerialization.byName,
    );
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
    );
    diagnosisReason = _is.ColumnString(
      'diagnosisReason',
      this,
    );
    isPrerequisiteRelated = _is.ColumnBool(
      'isPrerequisiteRelated',
      this,
      hasDefault: true,
    );
    isUnassessed = _is.ColumnBool(
      'isUnassessed',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    evidenceCount = _is.ColumnInt(
      'evidenceCount',
      this,
      hasDefault: true,
    );
    algorithmVersion = _is.ColumnString(
      'algorithmVersion',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final KnowledgeGapUpdateTable updateTable;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnDouble masteryPercent;

  late final _is.ColumnDouble confidence;

  late final _is.ColumnEnum<_idnk340j.MasteryBand> band;

  late final _is.ColumnEnum<_ii5jzluq.GapSeverity> severity;

  late final _is.ColumnString diagnosisReason;

  late final _is.ColumnBool isPrerequisiteRelated;

  late final _is.ColumnBool isUnassessed;

  late final _is.ColumnEnum<_ij4xr9gk.GapStatus> status;

  late final _is.ColumnInt evidenceCount;

  late final _is.ColumnString algorithmVersion;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime resolvedAt;

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: KnowledgeGap.t.studentAuthUserId,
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
      field: KnowledgeGap.t.courseId,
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
      field: KnowledgeGap.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    studentAuthUserId,
    courseId,
    conceptId,
    masteryPercent,
    confidence,
    band,
    severity,
    diagnosisReason,
    isPrerequisiteRelated,
    isUnassessed,
    status,
    evidenceCount,
    algorithmVersion,
    createdAt,
    updatedAt,
    resolvedAt,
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
    return null;
  }
}

class KnowledgeGapInclude extends _is.IncludeObject {
  KnowledgeGapInclude._({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
  }) {
    _studentAuthUser = studentAuthUser;
    _course = course;
    _concept = concept;
  }

  _iacs.AuthUserInclude? _studentAuthUser;

  _ihz1wd4b.CourseInclude? _course;

  _iirfap5y.ConceptInclude? _concept;

  @override
  Map<String, _is.Include?> get includes => {
    'studentAuthUser': _studentAuthUser,
    'course': _course,
    'concept': _concept,
  };

  @override
  _is.Table<_is.UuidValue?> get table => KnowledgeGap.t;
}

class KnowledgeGapIncludeList extends _is.IncludeList {
  KnowledgeGapIncludeList._({
    _is.WhereExpressionBuilder<KnowledgeGapTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(KnowledgeGap.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => KnowledgeGap.t;
}

class KnowledgeGapRepository {
  const KnowledgeGapRepository._();

  final attachRow = const KnowledgeGapAttachRowRepository._();

  /// Returns a list of [KnowledgeGap]s matching the given query parameters.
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
  Future<List<KnowledgeGap>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapTable>? orderByList,
    _is.Transaction? transaction,
    KnowledgeGapInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<KnowledgeGap>(
      where: where?.call(KnowledgeGap.t),
      orderBy: orderBy?.call(KnowledgeGap.t),
      orderByList: orderByList?.call(KnowledgeGap.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [KnowledgeGap]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `KnowledgeGap.t`.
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
  _ida.Stream<List<KnowledgeGap>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapTable>? orderByList,
    KnowledgeGapInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<KnowledgeGap>(
      where: where?.call(KnowledgeGap.t),
      orderBy: orderBy?.call(KnowledgeGap.t),
      orderByList: orderByList?.call(KnowledgeGap.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [KnowledgeGap] matching the given query parameters.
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
  Future<KnowledgeGap?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapTable>? where,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapTable>? orderByList,
    _is.Transaction? transaction,
    KnowledgeGapInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<KnowledgeGap>(
      where: where?.call(KnowledgeGap.t),
      orderBy: orderBy?.call(KnowledgeGap.t),
      orderByList: orderByList?.call(KnowledgeGap.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [KnowledgeGap] by its [id] or null if no such row exists.
  Future<KnowledgeGap?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    KnowledgeGapInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<KnowledgeGap>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [KnowledgeGap]s in the list and returns the inserted rows.
  ///
  /// The returned [KnowledgeGap]s will have their `id` fields set.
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
  Future<List<KnowledgeGap>> insert(
    _is.DatabaseSession session,
    List<KnowledgeGap> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<KnowledgeGap>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [KnowledgeGap] and returns the inserted row.
  ///
  /// The returned [KnowledgeGap] will have its `id` field set.
  Future<KnowledgeGap> insertRow(
    _is.DatabaseSession session,
    KnowledgeGap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<KnowledgeGap>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [KnowledgeGap]s in the list and returns the resulting rows.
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
  /// The returned [KnowledgeGap]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGap>> upsert(
    _is.DatabaseSession session,
    List<KnowledgeGap> rows, {
    required _is.ColumnSelections<KnowledgeGapTable> conflictColumns,
    _is.ColumnSelections<KnowledgeGapTable>? updateColumns,
    _is.WhereExpressionBuilder<KnowledgeGapTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<KnowledgeGap>(
      rows,
      conflictColumns: conflictColumns(KnowledgeGap.t),
      updateColumns: updateColumns?.call(KnowledgeGap.t),
      updateWhere: updateWhere?.call(KnowledgeGap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [KnowledgeGap] and returns the resulting row.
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
  /// The returned [KnowledgeGap] will have its `id` field set.
  Future<KnowledgeGap?> upsertRow(
    _is.DatabaseSession session,
    KnowledgeGap row, {
    required _is.ColumnSelections<KnowledgeGapTable> conflictColumns,
    _is.ColumnSelections<KnowledgeGapTable>? updateColumns,
    _is.WhereExpressionBuilder<KnowledgeGapTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<KnowledgeGap>(
      row,
      conflictColumns: conflictColumns(KnowledgeGap.t),
      updateColumns: updateColumns?.call(KnowledgeGap.t),
      updateWhere: updateWhere?.call(KnowledgeGap.t),
      transaction: transaction,
    );
  }

  /// Updates all [KnowledgeGap]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGap>> update(
    _is.DatabaseSession session,
    List<KnowledgeGap> rows, {
    _is.ColumnSelections<KnowledgeGapTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<KnowledgeGap>(
      rows,
      columns: columns?.call(KnowledgeGap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [KnowledgeGap]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<KnowledgeGap> updateRow(
    _is.DatabaseSession session,
    KnowledgeGap row, {
    _is.ColumnSelections<KnowledgeGapTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<KnowledgeGap>(
      row,
      columns: columns?.call(KnowledgeGap.t),
      transaction: transaction,
    );
  }

  /// Updates a single [KnowledgeGap] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<KnowledgeGap?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<KnowledgeGapUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<KnowledgeGap>(
      id,
      columnValues: columnValues(KnowledgeGap.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [KnowledgeGap]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGap>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<KnowledgeGapUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<KnowledgeGapTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<KnowledgeGap>(
      columnValues: columnValues(KnowledgeGap.t.updateTable),
      where: where(KnowledgeGap.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KnowledgeGap.t),
      orderByList: orderByList?.call(KnowledgeGap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [KnowledgeGap]s in the list and returns the deleted rows.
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
  Future<List<KnowledgeGap>> delete(
    _is.DatabaseSession session,
    List<KnowledgeGap> rows, {
    _is.OrderByBuilder<KnowledgeGapTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<KnowledgeGap>(
      rows,
      orderBy: orderBy?.call(KnowledgeGap.t),
      orderByList: orderByList?.call(KnowledgeGap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [KnowledgeGap].
  Future<KnowledgeGap> deleteRow(
    _is.DatabaseSession session,
    KnowledgeGap row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<KnowledgeGap>(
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
  Future<List<KnowledgeGap>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KnowledgeGapTable> where,
    _is.OrderByBuilder<KnowledgeGapTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<KnowledgeGap>(
      where: where(KnowledgeGap.t),
      orderBy: orderBy?.call(KnowledgeGap.t),
      orderByList: orderByList?.call(KnowledgeGap.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<KnowledgeGap>(
      where: where?.call(KnowledgeGap.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [KnowledgeGap] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KnowledgeGapTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<KnowledgeGap>(
      where: where(KnowledgeGap.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class KnowledgeGapAttachRowRepository {
  const KnowledgeGapAttachRowRepository._();

  /// Creates a relation between the given [KnowledgeGap] and [AuthUser]
  /// by setting the [KnowledgeGap]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    KnowledgeGap knowledgeGap,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGap.id == null) {
      throw ArgumentError.notNull('knowledgeGap.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $knowledgeGap = knowledgeGap.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<KnowledgeGap>(
      $knowledgeGap,
      columns: [KnowledgeGap.t.studentAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGap] and [Course]
  /// by setting the [KnowledgeGap]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    KnowledgeGap knowledgeGap,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGap.id == null) {
      throw ArgumentError.notNull('knowledgeGap.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $knowledgeGap = knowledgeGap.copyWith(courseId: course.id);
    await session.db.updateRow<KnowledgeGap>(
      $knowledgeGap,
      columns: [KnowledgeGap.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGap] and [Concept]
  /// by setting the [KnowledgeGap]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    KnowledgeGap knowledgeGap,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGap.id == null) {
      throw ArgumentError.notNull('knowledgeGap.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $knowledgeGap = knowledgeGap.copyWith(conceptId: concept.id);
    await session.db.updateRow<KnowledgeGap>(
      $knowledgeGap,
      columns: [KnowledgeGap.t.conceptId],
      transaction: transaction,
    );
  }
}
