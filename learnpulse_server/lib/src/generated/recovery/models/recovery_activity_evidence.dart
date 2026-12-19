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
import '../../assessments/models/assessment.dart' as _i746uw25;
import '../../assessments/models/assessment_attempt.dart' as _i51i7e4f;
import '../../documents/models/course_document.dart' as _i9xh86za;
import '../../documents/models/document_chunk.dart' as _iomkjcbc;
import '../../recovery/models/recovery_activity.dart' as _irxv285i;

/// Server-only auditable completion evidence for a [RecoveryActivity].
abstract class RecoveryActivityEvidence
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  RecoveryActivityEvidence._({
    this.id,
    required this.recoveryActivityId,
    this.recoveryActivity,
    this.relatedDocumentId,
    this.relatedDocument,
    this.relatedDocumentChunkId,
    this.relatedDocumentChunk,
    this.relatedAssessmentId,
    this.relatedAssessment,
    this.relatedAttemptId,
    this.relatedAttempt,
    required this.completionNote,
    DateTime? completedAt,
  }) : completedAt = completedAt ?? DateTime.now();

  factory RecoveryActivityEvidence({
    _is.UuidValue? id,
    required _is.UuidValue recoveryActivityId,
    _irxv285i.RecoveryActivity? recoveryActivity,
    _is.UuidValue? relatedDocumentId,
    _i9xh86za.CourseDocument? relatedDocument,
    _is.UuidValue? relatedDocumentChunkId,
    _iomkjcbc.DocumentChunk? relatedDocumentChunk,
    _is.UuidValue? relatedAssessmentId,
    _i746uw25.Assessment? relatedAssessment,
    _is.UuidValue? relatedAttemptId,
    _i51i7e4f.AssessmentAttempt? relatedAttempt,
    required String completionNote,
    DateTime? completedAt,
  }) = _RecoveryActivityEvidenceImpl;

  factory RecoveryActivityEvidence.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecoveryActivityEvidence(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      recoveryActivityId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['recoveryActivityId'],
      ),
      recoveryActivity: jsonSerialization['recoveryActivity'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_irxv285i.RecoveryActivity>(
              jsonSerialization['recoveryActivity'],
            ),
      relatedDocumentId: jsonSerialization['relatedDocumentId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedDocumentId'],
            ),
      relatedDocument: jsonSerialization['relatedDocument'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i9xh86za.CourseDocument>(
              jsonSerialization['relatedDocument'],
            ),
      relatedDocumentChunkId:
          jsonSerialization['relatedDocumentChunkId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedDocumentChunkId'],
            ),
      relatedDocumentChunk: jsonSerialization['relatedDocumentChunk'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iomkjcbc.DocumentChunk>(
              jsonSerialization['relatedDocumentChunk'],
            ),
      relatedAssessmentId: jsonSerialization['relatedAssessmentId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedAssessmentId'],
            ),
      relatedAssessment: jsonSerialization['relatedAssessment'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i746uw25.Assessment>(
              jsonSerialization['relatedAssessment'],
            ),
      relatedAttemptId: jsonSerialization['relatedAttemptId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedAttemptId'],
            ),
      relatedAttempt: jsonSerialization['relatedAttempt'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i51i7e4f.AssessmentAttempt>(
              jsonSerialization['relatedAttempt'],
            ),
      completionNote: jsonSerialization['completionNote'] as String,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = RecoveryActivityEvidenceTable();

  static const db = RecoveryActivityEvidenceRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue recoveryActivityId;

  _irxv285i.RecoveryActivity? recoveryActivity;

  _is.UuidValue? relatedDocumentId;

  _i9xh86za.CourseDocument? relatedDocument;

  _is.UuidValue? relatedDocumentChunkId;

  _iomkjcbc.DocumentChunk? relatedDocumentChunk;

  _is.UuidValue? relatedAssessmentId;

  _i746uw25.Assessment? relatedAssessment;

  _is.UuidValue? relatedAttemptId;

  _i51i7e4f.AssessmentAttempt? relatedAttempt;

  String completionNote;

  DateTime completedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RecoveryActivityEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecoveryActivityEvidence copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? recoveryActivityId,
    _irxv285i.RecoveryActivity? recoveryActivity =
        const _UndefinedRecoveryActivityEvidence$recoveryActivity(),
    _is.UuidValue? relatedDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? relatedDocument =
        const _UndefinedRecoveryActivityEvidence$relatedDocument(),
    _is.UuidValue? relatedDocumentChunkId = const _is.$UndefinedUuidValue(),
    _iomkjcbc.DocumentChunk? relatedDocumentChunk =
        const _UndefinedRecoveryActivityEvidence$relatedDocumentChunk(),
    _is.UuidValue? relatedAssessmentId = const _is.$UndefinedUuidValue(),
    _i746uw25.Assessment? relatedAssessment =
        const _UndefinedRecoveryActivityEvidence$relatedAssessment(),
    _is.UuidValue? relatedAttemptId = const _is.$UndefinedUuidValue(),
    _i51i7e4f.AssessmentAttempt? relatedAttempt =
        const _UndefinedRecoveryActivityEvidence$relatedAttempt(),
    String? completionNote,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryActivityEvidence',
      if (id != null) 'id': id?.toJson(),
      'recoveryActivityId': recoveryActivityId.toJson(),
      if (recoveryActivity != null)
        'recoveryActivity': recoveryActivity?.toJson(),
      if (relatedDocumentId != null)
        'relatedDocumentId': relatedDocumentId?.toJson(),
      if (relatedDocument != null) 'relatedDocument': relatedDocument?.toJson(),
      if (relatedDocumentChunkId != null)
        'relatedDocumentChunkId': relatedDocumentChunkId?.toJson(),
      if (relatedDocumentChunk != null)
        'relatedDocumentChunk': relatedDocumentChunk?.toJson(),
      if (relatedAssessmentId != null)
        'relatedAssessmentId': relatedAssessmentId?.toJson(),
      if (relatedAssessment != null)
        'relatedAssessment': relatedAssessment?.toJson(),
      if (relatedAttemptId != null)
        'relatedAttemptId': relatedAttemptId?.toJson(),
      if (relatedAttempt != null) 'relatedAttempt': relatedAttempt?.toJson(),
      'completionNote': completionNote,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static RecoveryActivityEvidenceInclude include({
    _irxv285i.RecoveryActivityInclude? recoveryActivity,
    _i9xh86za.CourseDocumentInclude? relatedDocument,
    _iomkjcbc.DocumentChunkInclude? relatedDocumentChunk,
    _i746uw25.AssessmentInclude? relatedAssessment,
    _i51i7e4f.AssessmentAttemptInclude? relatedAttempt,
  }) {
    return RecoveryActivityEvidenceInclude._(
      recoveryActivity: recoveryActivity,
      relatedDocument: relatedDocument,
      relatedDocumentChunk: relatedDocumentChunk,
      relatedAssessment: relatedAssessment,
      relatedAttempt: relatedAttempt,
    );
  }

  static RecoveryActivityEvidenceIncludeList includeList({
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityEvidenceTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityEvidenceTable>? orderByList,
    RecoveryActivityEvidenceInclude? include,
  }) {
    return RecoveryActivityEvidenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryActivityEvidence.t),
      orderByList: orderByList?.call(RecoveryActivityEvidence.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedRecoveryActivityEvidence$recoveryActivity
    extends _is.UndefinedSentinel
    implements _irxv285i.RecoveryActivity {
  const _UndefinedRecoveryActivityEvidence$recoveryActivity();
}

class _UndefinedRecoveryActivityEvidence$relatedDocument
    extends _is.UndefinedSentinel
    implements _i9xh86za.CourseDocument {
  const _UndefinedRecoveryActivityEvidence$relatedDocument();
}

class _UndefinedRecoveryActivityEvidence$relatedDocumentChunk
    extends _is.UndefinedSentinel
    implements _iomkjcbc.DocumentChunk {
  const _UndefinedRecoveryActivityEvidence$relatedDocumentChunk();
}

class _UndefinedRecoveryActivityEvidence$relatedAssessment
    extends _is.UndefinedSentinel
    implements _i746uw25.Assessment {
  const _UndefinedRecoveryActivityEvidence$relatedAssessment();
}

class _UndefinedRecoveryActivityEvidence$relatedAttempt
    extends _is.UndefinedSentinel
    implements _i51i7e4f.AssessmentAttempt {
  const _UndefinedRecoveryActivityEvidence$relatedAttempt();
}

class _RecoveryActivityEvidenceImpl extends RecoveryActivityEvidence {
  _RecoveryActivityEvidenceImpl({
    _is.UuidValue? id,
    required _is.UuidValue recoveryActivityId,
    _irxv285i.RecoveryActivity? recoveryActivity,
    _is.UuidValue? relatedDocumentId,
    _i9xh86za.CourseDocument? relatedDocument,
    _is.UuidValue? relatedDocumentChunkId,
    _iomkjcbc.DocumentChunk? relatedDocumentChunk,
    _is.UuidValue? relatedAssessmentId,
    _i746uw25.Assessment? relatedAssessment,
    _is.UuidValue? relatedAttemptId,
    _i51i7e4f.AssessmentAttempt? relatedAttempt,
    required String completionNote,
    DateTime? completedAt,
  }) : super._(
         id: id,
         recoveryActivityId: recoveryActivityId,
         recoveryActivity: recoveryActivity,
         relatedDocumentId: relatedDocumentId,
         relatedDocument: relatedDocument,
         relatedDocumentChunkId: relatedDocumentChunkId,
         relatedDocumentChunk: relatedDocumentChunk,
         relatedAssessmentId: relatedAssessmentId,
         relatedAssessment: relatedAssessment,
         relatedAttemptId: relatedAttemptId,
         relatedAttempt: relatedAttempt,
         completionNote: completionNote,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RecoveryActivityEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecoveryActivityEvidence copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? recoveryActivityId,
    _irxv285i.RecoveryActivity? recoveryActivity =
        const _UndefinedRecoveryActivityEvidence$recoveryActivity(),
    _is.UuidValue? relatedDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? relatedDocument =
        const _UndefinedRecoveryActivityEvidence$relatedDocument(),
    _is.UuidValue? relatedDocumentChunkId = const _is.$UndefinedUuidValue(),
    _iomkjcbc.DocumentChunk? relatedDocumentChunk =
        const _UndefinedRecoveryActivityEvidence$relatedDocumentChunk(),
    _is.UuidValue? relatedAssessmentId = const _is.$UndefinedUuidValue(),
    _i746uw25.Assessment? relatedAssessment =
        const _UndefinedRecoveryActivityEvidence$relatedAssessment(),
    _is.UuidValue? relatedAttemptId = const _is.$UndefinedUuidValue(),
    _i51i7e4f.AssessmentAttempt? relatedAttempt =
        const _UndefinedRecoveryActivityEvidence$relatedAttempt(),
    String? completionNote,
    DateTime? completedAt,
  }) {
    return RecoveryActivityEvidence(
      id: id is _is.UndefinedSentinel ? this.id : id,
      recoveryActivityId: recoveryActivityId ?? this.recoveryActivityId,
      recoveryActivity: recoveryActivity is _is.UndefinedSentinel
          ? this.recoveryActivity?.copyWith()
          : recoveryActivity,
      relatedDocumentId: relatedDocumentId is _is.UndefinedSentinel
          ? this.relatedDocumentId
          : relatedDocumentId,
      relatedDocument: relatedDocument is _is.UndefinedSentinel
          ? this.relatedDocument?.copyWith()
          : relatedDocument,
      relatedDocumentChunkId: relatedDocumentChunkId is _is.UndefinedSentinel
          ? this.relatedDocumentChunkId
          : relatedDocumentChunkId,
      relatedDocumentChunk: relatedDocumentChunk is _is.UndefinedSentinel
          ? this.relatedDocumentChunk?.copyWith()
          : relatedDocumentChunk,
      relatedAssessmentId: relatedAssessmentId is _is.UndefinedSentinel
          ? this.relatedAssessmentId
          : relatedAssessmentId,
      relatedAssessment: relatedAssessment is _is.UndefinedSentinel
          ? this.relatedAssessment?.copyWith()
          : relatedAssessment,
      relatedAttemptId: relatedAttemptId is _is.UndefinedSentinel
          ? this.relatedAttemptId
          : relatedAttemptId,
      relatedAttempt: relatedAttempt is _is.UndefinedSentinel
          ? this.relatedAttempt?.copyWith()
          : relatedAttempt,
      completionNote: completionNote ?? this.completionNote,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

class RecoveryActivityEvidenceUpdateTable
    extends _is.UpdateTable<RecoveryActivityEvidenceTable> {
  RecoveryActivityEvidenceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> recoveryActivityId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.recoveryActivityId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedDocumentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedDocumentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedDocumentChunkId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedDocumentChunkId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedAssessmentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedAssessmentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedAttemptId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedAttemptId,
    value,
  );

  _is.ColumnValue<String, String> completionNote(String value) =>
      _is.ColumnValue(
        table.completionNote,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class RecoveryActivityEvidenceTable extends _is.Table<_is.UuidValue?> {
  RecoveryActivityEvidenceTable({super.tableRelation})
    : super(tableName: 'recovery_activity_evidence') {
    updateTable = RecoveryActivityEvidenceUpdateTable(this);
    recoveryActivityId = _is.ColumnUuid(
      'recoveryActivityId',
      this,
    );
    relatedDocumentId = _is.ColumnUuid(
      'relatedDocumentId',
      this,
    );
    relatedDocumentChunkId = _is.ColumnUuid(
      'relatedDocumentChunkId',
      this,
    );
    relatedAssessmentId = _is.ColumnUuid(
      'relatedAssessmentId',
      this,
    );
    relatedAttemptId = _is.ColumnUuid(
      'relatedAttemptId',
      this,
    );
    completionNote = _is.ColumnString(
      'completionNote',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
      hasDefault: true,
    );
  }

  late final RecoveryActivityEvidenceUpdateTable updateTable;

  late final _is.ColumnUuid recoveryActivityId;

  _irxv285i.RecoveryActivityTable? _recoveryActivity;

  late final _is.ColumnUuid relatedDocumentId;

  _i9xh86za.CourseDocumentTable? _relatedDocument;

  late final _is.ColumnUuid relatedDocumentChunkId;

  _iomkjcbc.DocumentChunkTable? _relatedDocumentChunk;

  late final _is.ColumnUuid relatedAssessmentId;

  _i746uw25.AssessmentTable? _relatedAssessment;

  late final _is.ColumnUuid relatedAttemptId;

  _i51i7e4f.AssessmentAttemptTable? _relatedAttempt;

  late final _is.ColumnString completionNote;

  late final _is.ColumnDateTime completedAt;

  _irxv285i.RecoveryActivityTable get recoveryActivity {
    if (_recoveryActivity != null) return _recoveryActivity!;
    _recoveryActivity = _is.createRelationTable(
      relationFieldName: 'recoveryActivity',
      field: RecoveryActivityEvidence.t.recoveryActivityId,
      foreignField: _irxv285i.RecoveryActivity.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _irxv285i.RecoveryActivityTable(tableRelation: foreignTableRelation),
    );
    return _recoveryActivity!;
  }

  _i9xh86za.CourseDocumentTable get relatedDocument {
    if (_relatedDocument != null) return _relatedDocument!;
    _relatedDocument = _is.createRelationTable(
      relationFieldName: 'relatedDocument',
      field: RecoveryActivityEvidence.t.relatedDocumentId,
      foreignField: _i9xh86za.CourseDocument.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9xh86za.CourseDocumentTable(tableRelation: foreignTableRelation),
    );
    return _relatedDocument!;
  }

  _iomkjcbc.DocumentChunkTable get relatedDocumentChunk {
    if (_relatedDocumentChunk != null) return _relatedDocumentChunk!;
    _relatedDocumentChunk = _is.createRelationTable(
      relationFieldName: 'relatedDocumentChunk',
      field: RecoveryActivityEvidence.t.relatedDocumentChunkId,
      foreignField: _iomkjcbc.DocumentChunk.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iomkjcbc.DocumentChunkTable(tableRelation: foreignTableRelation),
    );
    return _relatedDocumentChunk!;
  }

  _i746uw25.AssessmentTable get relatedAssessment {
    if (_relatedAssessment != null) return _relatedAssessment!;
    _relatedAssessment = _is.createRelationTable(
      relationFieldName: 'relatedAssessment',
      field: RecoveryActivityEvidence.t.relatedAssessmentId,
      foreignField: _i746uw25.Assessment.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i746uw25.AssessmentTable(tableRelation: foreignTableRelation),
    );
    return _relatedAssessment!;
  }

  _i51i7e4f.AssessmentAttemptTable get relatedAttempt {
    if (_relatedAttempt != null) return _relatedAttempt!;
    _relatedAttempt = _is.createRelationTable(
      relationFieldName: 'relatedAttempt',
      field: RecoveryActivityEvidence.t.relatedAttemptId,
      foreignField: _i51i7e4f.AssessmentAttempt.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i51i7e4f.AssessmentAttemptTable(tableRelation: foreignTableRelation),
    );
    return _relatedAttempt!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    recoveryActivityId,
    relatedDocumentId,
    relatedDocumentChunkId,
    relatedAssessmentId,
    relatedAttemptId,
    completionNote,
    completedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'recoveryActivity') {
      return recoveryActivity;
    }
    if (relationField == 'relatedDocument') {
      return relatedDocument;
    }
    if (relationField == 'relatedDocumentChunk') {
      return relatedDocumentChunk;
    }
    if (relationField == 'relatedAssessment') {
      return relatedAssessment;
    }
    if (relationField == 'relatedAttempt') {
      return relatedAttempt;
    }
    return null;
  }
}

class RecoveryActivityEvidenceInclude extends _is.IncludeObject {
  RecoveryActivityEvidenceInclude._({
    _irxv285i.RecoveryActivityInclude? recoveryActivity,
    _i9xh86za.CourseDocumentInclude? relatedDocument,
    _iomkjcbc.DocumentChunkInclude? relatedDocumentChunk,
    _i746uw25.AssessmentInclude? relatedAssessment,
    _i51i7e4f.AssessmentAttemptInclude? relatedAttempt,
  }) {
    _recoveryActivity = recoveryActivity;
    _relatedDocument = relatedDocument;
    _relatedDocumentChunk = relatedDocumentChunk;
    _relatedAssessment = relatedAssessment;
    _relatedAttempt = relatedAttempt;
  }

  _irxv285i.RecoveryActivityInclude? _recoveryActivity;

  _i9xh86za.CourseDocumentInclude? _relatedDocument;

  _iomkjcbc.DocumentChunkInclude? _relatedDocumentChunk;

  _i746uw25.AssessmentInclude? _relatedAssessment;

  _i51i7e4f.AssessmentAttemptInclude? _relatedAttempt;

  @override
  Map<String, _is.Include?> get includes => {
    'recoveryActivity': _recoveryActivity,
    'relatedDocument': _relatedDocument,
    'relatedDocumentChunk': _relatedDocumentChunk,
    'relatedAssessment': _relatedAssessment,
    'relatedAttempt': _relatedAttempt,
  };

  @override
  _is.Table<_is.UuidValue?> get table => RecoveryActivityEvidence.t;
}

class RecoveryActivityEvidenceIncludeList extends _is.IncludeList {
  RecoveryActivityEvidenceIncludeList._({
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecoveryActivityEvidence.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => RecoveryActivityEvidence.t;
}

class RecoveryActivityEvidenceRepository {
  const RecoveryActivityEvidenceRepository._();

  final attachRow = const RecoveryActivityEvidenceAttachRowRepository._();

  final detachRow = const RecoveryActivityEvidenceDetachRowRepository._();

  /// Returns a list of [RecoveryActivityEvidence]s matching the given query parameters.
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
  Future<List<RecoveryActivityEvidence>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityEvidenceTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    RecoveryActivityEvidenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecoveryActivityEvidence>(
      where: where?.call(RecoveryActivityEvidence.t),
      orderBy: orderBy?.call(RecoveryActivityEvidence.t),
      orderByList: orderByList?.call(RecoveryActivityEvidence.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecoveryActivityEvidence]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecoveryActivityEvidence.t`.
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
  _ida.Stream<List<RecoveryActivityEvidence>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityEvidenceTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityEvidenceTable>? orderByList,
    RecoveryActivityEvidenceInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecoveryActivityEvidence>(
      where: where?.call(RecoveryActivityEvidence.t),
      orderBy: orderBy?.call(RecoveryActivityEvidence.t),
      orderByList: orderByList?.call(RecoveryActivityEvidence.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecoveryActivityEvidence] matching the given query parameters.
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
  Future<RecoveryActivityEvidence?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? where,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityEvidenceTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    RecoveryActivityEvidenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecoveryActivityEvidence>(
      where: where?.call(RecoveryActivityEvidence.t),
      orderBy: orderBy?.call(RecoveryActivityEvidence.t),
      orderByList: orderByList?.call(RecoveryActivityEvidence.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecoveryActivityEvidence] by its [id] or null if no such row exists.
  Future<RecoveryActivityEvidence?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    RecoveryActivityEvidenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecoveryActivityEvidence>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecoveryActivityEvidence]s in the list and returns the inserted rows.
  ///
  /// The returned [RecoveryActivityEvidence]s will have their `id` fields set.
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
  Future<List<RecoveryActivityEvidence>> insert(
    _is.DatabaseSession session,
    List<RecoveryActivityEvidence> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecoveryActivityEvidence>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecoveryActivityEvidence] and returns the inserted row.
  ///
  /// The returned [RecoveryActivityEvidence] will have its `id` field set.
  Future<RecoveryActivityEvidence> insertRow(
    _is.DatabaseSession session,
    RecoveryActivityEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecoveryActivityEvidence>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecoveryActivityEvidence]s in the list and returns the resulting rows.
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
  /// The returned [RecoveryActivityEvidence]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivityEvidence>> upsert(
    _is.DatabaseSession session,
    List<RecoveryActivityEvidence> rows, {
    required _is.ColumnSelections<RecoveryActivityEvidenceTable>
    conflictColumns,
    _is.ColumnSelections<RecoveryActivityEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecoveryActivityEvidence>(
      rows,
      conflictColumns: conflictColumns(RecoveryActivityEvidence.t),
      updateColumns: updateColumns?.call(RecoveryActivityEvidence.t),
      updateWhere: updateWhere?.call(RecoveryActivityEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecoveryActivityEvidence] and returns the resulting row.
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
  /// The returned [RecoveryActivityEvidence] will have its `id` field set.
  Future<RecoveryActivityEvidence?> upsertRow(
    _is.DatabaseSession session,
    RecoveryActivityEvidence row, {
    required _is.ColumnSelections<RecoveryActivityEvidenceTable>
    conflictColumns,
    _is.ColumnSelections<RecoveryActivityEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecoveryActivityEvidence>(
      row,
      conflictColumns: conflictColumns(RecoveryActivityEvidence.t),
      updateColumns: updateColumns?.call(RecoveryActivityEvidence.t),
      updateWhere: updateWhere?.call(RecoveryActivityEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryActivityEvidence]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivityEvidence>> update(
    _is.DatabaseSession session,
    List<RecoveryActivityEvidence> rows, {
    _is.ColumnSelections<RecoveryActivityEvidenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecoveryActivityEvidence>(
      rows,
      columns: columns?.call(RecoveryActivityEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecoveryActivityEvidence]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecoveryActivityEvidence> updateRow(
    _is.DatabaseSession session,
    RecoveryActivityEvidence row, {
    _is.ColumnSelections<RecoveryActivityEvidenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecoveryActivityEvidence>(
      row,
      columns: columns?.call(RecoveryActivityEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecoveryActivityEvidence] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecoveryActivityEvidence?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<RecoveryActivityEvidenceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecoveryActivityEvidence>(
      id,
      columnValues: columnValues(RecoveryActivityEvidence.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryActivityEvidence]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivityEvidence>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecoveryActivityEvidenceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityEvidenceTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecoveryActivityEvidence>(
      columnValues: columnValues(RecoveryActivityEvidence.t.updateTable),
      where: where(RecoveryActivityEvidence.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryActivityEvidence.t),
      orderByList: orderByList?.call(RecoveryActivityEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecoveryActivityEvidence]s in the list and returns the deleted rows.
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
  Future<List<RecoveryActivityEvidence>> delete(
    _is.DatabaseSession session,
    List<RecoveryActivityEvidence> rows, {
    _is.OrderByBuilder<RecoveryActivityEvidenceTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecoveryActivityEvidence>(
      rows,
      orderBy: orderBy?.call(RecoveryActivityEvidence.t),
      orderByList: orderByList?.call(RecoveryActivityEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecoveryActivityEvidence].
  Future<RecoveryActivityEvidence> deleteRow(
    _is.DatabaseSession session,
    RecoveryActivityEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecoveryActivityEvidence>(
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
  Future<List<RecoveryActivityEvidence>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable> where,
    _is.OrderByBuilder<RecoveryActivityEvidenceTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecoveryActivityEvidence>(
      where: where(RecoveryActivityEvidence.t),
      orderBy: orderBy?.call(RecoveryActivityEvidence.t),
      orderByList: orderByList?.call(RecoveryActivityEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecoveryActivityEvidence>(
      where: where?.call(RecoveryActivityEvidence.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecoveryActivityEvidence] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryActivityEvidenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecoveryActivityEvidence>(
      where: where(RecoveryActivityEvidence.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RecoveryActivityEvidenceAttachRowRepository {
  const RecoveryActivityEvidenceAttachRowRepository._();

  /// Creates a relation between the given [RecoveryActivityEvidence] and [RecoveryActivity]
  /// by setting the [RecoveryActivityEvidence]'s foreign key `recoveryActivityId` to refer to the [RecoveryActivity].
  Future<void> recoveryActivity(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence,
    _irxv285i.RecoveryActivity recoveryActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      recoveryActivityId: recoveryActivity.id,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.recoveryActivityId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivityEvidence] and [CourseDocument]
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedDocumentId` to refer to the [CourseDocument].
  Future<void> relatedDocument(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence,
    _i9xh86za.CourseDocument relatedDocument, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }
    if (relatedDocument.id == null) {
      throw ArgumentError.notNull('relatedDocument.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedDocumentId: relatedDocument.id,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedDocumentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivityEvidence] and [DocumentChunk]
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedDocumentChunkId` to refer to the [DocumentChunk].
  Future<void> relatedDocumentChunk(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence,
    _iomkjcbc.DocumentChunk relatedDocumentChunk, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }
    if (relatedDocumentChunk.id == null) {
      throw ArgumentError.notNull('relatedDocumentChunk.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedDocumentChunkId: relatedDocumentChunk.id,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedDocumentChunkId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivityEvidence] and [Assessment]
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedAssessmentId` to refer to the [Assessment].
  Future<void> relatedAssessment(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence,
    _i746uw25.Assessment relatedAssessment, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }
    if (relatedAssessment.id == null) {
      throw ArgumentError.notNull('relatedAssessment.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedAssessmentId: relatedAssessment.id,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedAssessmentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivityEvidence] and [AssessmentAttempt]
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedAttemptId` to refer to the [AssessmentAttempt].
  Future<void> relatedAttempt(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence,
    _i51i7e4f.AssessmentAttempt relatedAttempt, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }
    if (relatedAttempt.id == null) {
      throw ArgumentError.notNull('relatedAttempt.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedAttemptId: relatedAttempt.id,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedAttemptId],
      transaction: transaction,
    );
  }
}

class RecoveryActivityEvidenceDetachRowRepository {
  const RecoveryActivityEvidenceDetachRowRepository._();

  /// Detaches the relation between this [RecoveryActivityEvidence] and the [CourseDocument] set in `relatedDocument`
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedDocumentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedDocument(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedDocumentId: null,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedDocumentId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivityEvidence] and the [DocumentChunk] set in `relatedDocumentChunk`
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedDocumentChunkId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedDocumentChunk(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedDocumentChunkId: null,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedDocumentChunkId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivityEvidence] and the [Assessment] set in `relatedAssessment`
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedAssessmentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedAssessment(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedAssessmentId: null,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedAssessmentId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivityEvidence] and the [AssessmentAttempt] set in `relatedAttempt`
  /// by setting the [RecoveryActivityEvidence]'s foreign key `relatedAttemptId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedAttempt(
    _is.DatabaseSession session,
    RecoveryActivityEvidence recoveryActivityEvidence, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivityEvidence.id == null) {
      throw ArgumentError.notNull('recoveryActivityEvidence.id');
    }

    var $recoveryActivityEvidence = recoveryActivityEvidence.copyWith(
      relatedAttemptId: null,
    );
    await session.db.updateRow<RecoveryActivityEvidence>(
      $recoveryActivityEvidence,
      columns: [RecoveryActivityEvidence.t.relatedAttemptId],
      transaction: transaction,
    );
  }
}
