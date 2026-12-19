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
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../documents/models/course_document.dart' as _i9xh86za;

/// Server-only text chunk extracted from a [CourseDocument] with page bounds.
abstract class DocumentChunk
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  DocumentChunk._({
    this.id,
    required this.documentId,
    this.document,
    required this.courseId,
    this.course,
    required this.chunkIndex,
    required this.startPage,
    required this.endPage,
    required this.extractedText,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DocumentChunk({
    _is.UuidValue? id,
    required _is.UuidValue documentId,
    _i9xh86za.CourseDocument? document,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required int chunkIndex,
    required int startPage,
    required int endPage,
    required String extractedText,
    DateTime? createdAt,
  }) = _DocumentChunkImpl;

  factory DocumentChunk.fromJson(Map<String, dynamic> jsonSerialization) {
    return DocumentChunk(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      documentId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['documentId'],
      ),
      document: jsonSerialization['document'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i9xh86za.CourseDocument>(
              jsonSerialization['document'],
            ),
      courseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['courseId'],
      ),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      startPage: jsonSerialization['startPage'] as int,
      endPage: jsonSerialization['endPage'] as int,
      extractedText: jsonSerialization['extractedText'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DocumentChunkTable();

  static const db = DocumentChunkRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue documentId;

  _i9xh86za.CourseDocument? document;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  int chunkIndex;

  int startPage;

  int endPage;

  String extractedText;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [DocumentChunk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DocumentChunk copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? documentId,
    _i9xh86za.CourseDocument? document =
        const _UndefinedDocumentChunk$document(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedDocumentChunk$course(),
    int? chunkIndex,
    int? startPage,
    int? endPage,
    String? extractedText,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DocumentChunk',
      if (id != null) 'id': id?.toJson(),
      'documentId': documentId.toJson(),
      if (document != null) 'document': document?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      'chunkIndex': chunkIndex,
      'startPage': startPage,
      'endPage': endPage,
      'extractedText': extractedText,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static DocumentChunkInclude include({
    _i9xh86za.CourseDocumentInclude? document,
    _ihz1wd4b.CourseInclude? course,
  }) {
    return DocumentChunkInclude._(
      document: document,
      course: course,
    );
  }

  static DocumentChunkIncludeList includeList({
    _is.WhereExpressionBuilder<DocumentChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DocumentChunkTable>? orderBy,
    _is.OrderByListBuilder<DocumentChunkTable>? orderByList,
    DocumentChunkInclude? include,
  }) {
    return DocumentChunkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DocumentChunk.t),
      orderByList: orderByList?.call(DocumentChunk.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedDocumentChunk$document extends _is.UndefinedSentinel
    implements _i9xh86za.CourseDocument {
  const _UndefinedDocumentChunk$document();
}

class _UndefinedDocumentChunk$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedDocumentChunk$course();
}

class _DocumentChunkImpl extends DocumentChunk {
  _DocumentChunkImpl({
    _is.UuidValue? id,
    required _is.UuidValue documentId,
    _i9xh86za.CourseDocument? document,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required int chunkIndex,
    required int startPage,
    required int endPage,
    required String extractedText,
    DateTime? createdAt,
  }) : super._(
         id: id,
         documentId: documentId,
         document: document,
         courseId: courseId,
         course: course,
         chunkIndex: chunkIndex,
         startPage: startPage,
         endPage: endPage,
         extractedText: extractedText,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DocumentChunk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DocumentChunk copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? documentId,
    _i9xh86za.CourseDocument? document =
        const _UndefinedDocumentChunk$document(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedDocumentChunk$course(),
    int? chunkIndex,
    int? startPage,
    int? endPage,
    String? extractedText,
    DateTime? createdAt,
  }) {
    return DocumentChunk(
      id: id is _is.UndefinedSentinel ? this.id : id,
      documentId: documentId ?? this.documentId,
      document: document is _is.UndefinedSentinel
          ? this.document?.copyWith()
          : document,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      startPage: startPage ?? this.startPage,
      endPage: endPage ?? this.endPage,
      extractedText: extractedText ?? this.extractedText,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DocumentChunkUpdateTable extends _is.UpdateTable<DocumentChunkTable> {
  DocumentChunkUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> documentId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.documentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<int, int> chunkIndex(int value) => _is.ColumnValue(
    table.chunkIndex,
    value,
  );

  _is.ColumnValue<int, int> startPage(int value) => _is.ColumnValue(
    table.startPage,
    value,
  );

  _is.ColumnValue<int, int> endPage(int value) => _is.ColumnValue(
    table.endPage,
    value,
  );

  _is.ColumnValue<String, String> extractedText(String value) =>
      _is.ColumnValue(
        table.extractedText,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DocumentChunkTable extends _is.Table<_is.UuidValue?> {
  DocumentChunkTable({super.tableRelation})
    : super(tableName: 'document_chunk') {
    updateTable = DocumentChunkUpdateTable(this);
    documentId = _is.ColumnUuid(
      'documentId',
      this,
    );
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    chunkIndex = _is.ColumnInt(
      'chunkIndex',
      this,
    );
    startPage = _is.ColumnInt(
      'startPage',
      this,
    );
    endPage = _is.ColumnInt(
      'endPage',
      this,
    );
    extractedText = _is.ColumnString(
      'extractedText',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DocumentChunkUpdateTable updateTable;

  late final _is.ColumnUuid documentId;

  _i9xh86za.CourseDocumentTable? _document;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnInt chunkIndex;

  late final _is.ColumnInt startPage;

  late final _is.ColumnInt endPage;

  late final _is.ColumnString extractedText;

  late final _is.ColumnDateTime createdAt;

  _i9xh86za.CourseDocumentTable get document {
    if (_document != null) return _document!;
    _document = _is.createRelationTable(
      relationFieldName: 'document',
      field: DocumentChunk.t.documentId,
      foreignField: _i9xh86za.CourseDocument.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9xh86za.CourseDocumentTable(tableRelation: foreignTableRelation),
    );
    return _document!;
  }

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: DocumentChunk.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    documentId,
    courseId,
    chunkIndex,
    startPage,
    endPage,
    extractedText,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'document') {
      return document;
    }
    if (relationField == 'course') {
      return course;
    }
    return null;
  }
}

class DocumentChunkInclude extends _is.IncludeObject {
  DocumentChunkInclude._({
    _i9xh86za.CourseDocumentInclude? document,
    _ihz1wd4b.CourseInclude? course,
  }) {
    _document = document;
    _course = course;
  }

  _i9xh86za.CourseDocumentInclude? _document;

  _ihz1wd4b.CourseInclude? _course;

  @override
  Map<String, _is.Include?> get includes => {
    'document': _document,
    'course': _course,
  };

  @override
  _is.Table<_is.UuidValue?> get table => DocumentChunk.t;
}

class DocumentChunkIncludeList extends _is.IncludeList {
  DocumentChunkIncludeList._({
    _is.WhereExpressionBuilder<DocumentChunkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DocumentChunk.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => DocumentChunk.t;
}

class DocumentChunkRepository {
  const DocumentChunkRepository._();

  final attachRow = const DocumentChunkAttachRowRepository._();

  /// Returns a list of [DocumentChunk]s matching the given query parameters.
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
  Future<List<DocumentChunk>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DocumentChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DocumentChunkTable>? orderBy,
    _is.OrderByListBuilder<DocumentChunkTable>? orderByList,
    _is.Transaction? transaction,
    DocumentChunkInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DocumentChunk>(
      where: where?.call(DocumentChunk.t),
      orderBy: orderBy?.call(DocumentChunk.t),
      orderByList: orderByList?.call(DocumentChunk.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DocumentChunk]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DocumentChunk.t`.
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
  _ida.Stream<List<DocumentChunk>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DocumentChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DocumentChunkTable>? orderBy,
    _is.OrderByListBuilder<DocumentChunkTable>? orderByList,
    DocumentChunkInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DocumentChunk>(
      where: where?.call(DocumentChunk.t),
      orderBy: orderBy?.call(DocumentChunk.t),
      orderByList: orderByList?.call(DocumentChunk.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DocumentChunk] matching the given query parameters.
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
  Future<DocumentChunk?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DocumentChunkTable>? where,
    int? offset,
    _is.OrderByBuilder<DocumentChunkTable>? orderBy,
    _is.OrderByListBuilder<DocumentChunkTable>? orderByList,
    _is.Transaction? transaction,
    DocumentChunkInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DocumentChunk>(
      where: where?.call(DocumentChunk.t),
      orderBy: orderBy?.call(DocumentChunk.t),
      orderByList: orderByList?.call(DocumentChunk.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DocumentChunk] by its [id] or null if no such row exists.
  Future<DocumentChunk?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    DocumentChunkInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DocumentChunk>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DocumentChunk]s in the list and returns the inserted rows.
  ///
  /// The returned [DocumentChunk]s will have their `id` fields set.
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
  Future<List<DocumentChunk>> insert(
    _is.DatabaseSession session,
    List<DocumentChunk> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DocumentChunk>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DocumentChunk] and returns the inserted row.
  ///
  /// The returned [DocumentChunk] will have its `id` field set.
  Future<DocumentChunk> insertRow(
    _is.DatabaseSession session,
    DocumentChunk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DocumentChunk>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DocumentChunk]s in the list and returns the resulting rows.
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
  /// The returned [DocumentChunk]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DocumentChunk>> upsert(
    _is.DatabaseSession session,
    List<DocumentChunk> rows, {
    required _is.ColumnSelections<DocumentChunkTable> conflictColumns,
    _is.ColumnSelections<DocumentChunkTable>? updateColumns,
    _is.WhereExpressionBuilder<DocumentChunkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DocumentChunk>(
      rows,
      conflictColumns: conflictColumns(DocumentChunk.t),
      updateColumns: updateColumns?.call(DocumentChunk.t),
      updateWhere: updateWhere?.call(DocumentChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DocumentChunk] and returns the resulting row.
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
  /// The returned [DocumentChunk] will have its `id` field set.
  Future<DocumentChunk?> upsertRow(
    _is.DatabaseSession session,
    DocumentChunk row, {
    required _is.ColumnSelections<DocumentChunkTable> conflictColumns,
    _is.ColumnSelections<DocumentChunkTable>? updateColumns,
    _is.WhereExpressionBuilder<DocumentChunkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DocumentChunk>(
      row,
      conflictColumns: conflictColumns(DocumentChunk.t),
      updateColumns: updateColumns?.call(DocumentChunk.t),
      updateWhere: updateWhere?.call(DocumentChunk.t),
      transaction: transaction,
    );
  }

  /// Updates all [DocumentChunk]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DocumentChunk>> update(
    _is.DatabaseSession session,
    List<DocumentChunk> rows, {
    _is.ColumnSelections<DocumentChunkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DocumentChunk>(
      rows,
      columns: columns?.call(DocumentChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DocumentChunk]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DocumentChunk> updateRow(
    _is.DatabaseSession session,
    DocumentChunk row, {
    _is.ColumnSelections<DocumentChunkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DocumentChunk>(
      row,
      columns: columns?.call(DocumentChunk.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DocumentChunk] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DocumentChunk?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<DocumentChunkUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DocumentChunk>(
      id,
      columnValues: columnValues(DocumentChunk.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DocumentChunk]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DocumentChunk>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DocumentChunkUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DocumentChunkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DocumentChunkTable>? orderBy,
    _is.OrderByListBuilder<DocumentChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DocumentChunk>(
      columnValues: columnValues(DocumentChunk.t.updateTable),
      where: where(DocumentChunk.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DocumentChunk.t),
      orderByList: orderByList?.call(DocumentChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DocumentChunk]s in the list and returns the deleted rows.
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
  Future<List<DocumentChunk>> delete(
    _is.DatabaseSession session,
    List<DocumentChunk> rows, {
    _is.OrderByBuilder<DocumentChunkTable>? orderBy,
    _is.OrderByListBuilder<DocumentChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DocumentChunk>(
      rows,
      orderBy: orderBy?.call(DocumentChunk.t),
      orderByList: orderByList?.call(DocumentChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DocumentChunk].
  Future<DocumentChunk> deleteRow(
    _is.DatabaseSession session,
    DocumentChunk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DocumentChunk>(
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
  Future<List<DocumentChunk>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DocumentChunkTable> where,
    _is.OrderByBuilder<DocumentChunkTable>? orderBy,
    _is.OrderByListBuilder<DocumentChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DocumentChunk>(
      where: where(DocumentChunk.t),
      orderBy: orderBy?.call(DocumentChunk.t),
      orderByList: orderByList?.call(DocumentChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DocumentChunkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DocumentChunk>(
      where: where?.call(DocumentChunk.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DocumentChunk] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DocumentChunkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DocumentChunk>(
      where: where(DocumentChunk.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class DocumentChunkAttachRowRepository {
  const DocumentChunkAttachRowRepository._();

  /// Creates a relation between the given [DocumentChunk] and [CourseDocument]
  /// by setting the [DocumentChunk]'s foreign key `documentId` to refer to the [CourseDocument].
  Future<void> document(
    _is.DatabaseSession session,
    DocumentChunk documentChunk,
    _i9xh86za.CourseDocument document, {
    _is.Transaction? transaction,
  }) async {
    if (documentChunk.id == null) {
      throw ArgumentError.notNull('documentChunk.id');
    }
    if (document.id == null) {
      throw ArgumentError.notNull('document.id');
    }

    var $documentChunk = documentChunk.copyWith(documentId: document.id);
    await session.db.updateRow<DocumentChunk>(
      $documentChunk,
      columns: [DocumentChunk.t.documentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [DocumentChunk] and [Course]
  /// by setting the [DocumentChunk]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    DocumentChunk documentChunk,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (documentChunk.id == null) {
      throw ArgumentError.notNull('documentChunk.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $documentChunk = documentChunk.copyWith(courseId: course.id);
    await session.db.updateRow<DocumentChunk>(
      $documentChunk,
      columns: [DocumentChunk.t.courseId],
      transaction: transaction,
    );
  }
}
