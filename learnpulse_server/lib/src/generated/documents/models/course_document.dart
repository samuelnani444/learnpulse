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
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../courses/models/subject.dart' as _i1qu2k0y;
import '../../documents/models/document_status.dart' as _iwoge0r8;

/// Server-only record of a privately stored course PDF and its ingestion state.
abstract class CourseDocument
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CourseDocument._({
    this.id,
    required this.courseId,
    this.course,
    this.subjectId,
    this.subject,
    required this.uploadedByAuthUserId,
    this.uploadedByAuthUser,
    required this.originalFileName,
    required this.storagePath,
    required this.mimeType,
    required this.fileSizeBytes,
    required this.sha256Hex,
    this.pageCount,
    _iwoge0r8.DocumentStatus? status,
    this.errorCode,
    this.errorMessage,
    int? processingAttempts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _iwoge0r8.DocumentStatus.pendingUpload,
       processingAttempts = processingAttempts ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory CourseDocument({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? subjectId,
    _i1qu2k0y.Subject? subject,
    required _is.UuidValue uploadedByAuthUserId,
    _iacs.AuthUser? uploadedByAuthUser,
    required String originalFileName,
    required String storagePath,
    required String mimeType,
    required int fileSizeBytes,
    required String sha256Hex,
    int? pageCount,
    _iwoge0r8.DocumentStatus? status,
    String? errorCode,
    String? errorMessage,
    int? processingAttempts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CourseDocumentImpl;

  factory CourseDocument.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseDocument(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      courseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['courseId'],
      ),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      subjectId: jsonSerialization['subjectId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['subjectId']),
      subject: jsonSerialization['subject'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i1qu2k0y.Subject>(
              jsonSerialization['subject'],
            ),
      uploadedByAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['uploadedByAuthUserId'],
      ),
      uploadedByAuthUser: jsonSerialization['uploadedByAuthUser'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['uploadedByAuthUser'],
            ),
      originalFileName: jsonSerialization['originalFileName'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      fileSizeBytes: jsonSerialization['fileSizeBytes'] as int,
      sha256Hex: jsonSerialization['sha256Hex'] as String,
      pageCount: jsonSerialization['pageCount'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _iwoge0r8.DocumentStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      errorCode: jsonSerialization['errorCode'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      processingAttempts: jsonSerialization['processingAttempts'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = CourseDocumentTable();

  static const db = CourseDocumentRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue? subjectId;

  _i1qu2k0y.Subject? subject;

  _is.UuidValue uploadedByAuthUserId;

  _iacs.AuthUser? uploadedByAuthUser;

  String originalFileName;

  String storagePath;

  String mimeType;

  int fileSizeBytes;

  String sha256Hex;

  int? pageCount;

  _iwoge0r8.DocumentStatus status;

  String? errorCode;

  String? errorMessage;

  int processingAttempts;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CourseDocument]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CourseDocument copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedCourseDocument$course(),
    _is.UuidValue? subjectId = const _is.$UndefinedUuidValue(),
    _i1qu2k0y.Subject? subject = const _UndefinedCourseDocument$subject(),
    _is.UuidValue? uploadedByAuthUserId,
    _iacs.AuthUser? uploadedByAuthUser =
        const _UndefinedCourseDocument$uploadedByAuthUser(),
    String? originalFileName,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256Hex,
    int? pageCount,
    _iwoge0r8.DocumentStatus? status,
    String? errorCode,
    String? errorMessage,
    int? processingAttempts,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseDocument',
      if (id != null) 'id': id?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      if (subjectId != null) 'subjectId': subjectId?.toJson(),
      if (subject != null) 'subject': subject?.toJson(),
      'uploadedByAuthUserId': uploadedByAuthUserId.toJson(),
      if (uploadedByAuthUser != null)
        'uploadedByAuthUser': uploadedByAuthUser?.toJson(),
      'originalFileName': originalFileName,
      'storagePath': storagePath,
      'mimeType': mimeType,
      'fileSizeBytes': fileSizeBytes,
      'sha256Hex': sha256Hex,
      if (pageCount != null) 'pageCount': pageCount,
      'status': status.toJson(),
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'processingAttempts': processingAttempts,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CourseDocumentInclude include({
    _ihz1wd4b.CourseInclude? course,
    _i1qu2k0y.SubjectInclude? subject,
    _iacs.AuthUserInclude? uploadedByAuthUser,
  }) {
    return CourseDocumentInclude._(
      course: course,
      subject: subject,
      uploadedByAuthUser: uploadedByAuthUser,
    );
  }

  static CourseDocumentIncludeList includeList({
    _is.WhereExpressionBuilder<CourseDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseDocumentTable>? orderBy,
    _is.OrderByListBuilder<CourseDocumentTable>? orderByList,
    CourseDocumentInclude? include,
  }) {
    return CourseDocumentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseDocument.t),
      orderByList: orderByList?.call(CourseDocument.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCourseDocument$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedCourseDocument$course();
}

class _UndefinedCourseDocument$subject extends _is.UndefinedSentinel
    implements _i1qu2k0y.Subject {
  const _UndefinedCourseDocument$subject();
}

class _UndefinedCourseDocument$uploadedByAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedCourseDocument$uploadedByAuthUser();
}

class _CourseDocumentImpl extends CourseDocument {
  _CourseDocumentImpl({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? subjectId,
    _i1qu2k0y.Subject? subject,
    required _is.UuidValue uploadedByAuthUserId,
    _iacs.AuthUser? uploadedByAuthUser,
    required String originalFileName,
    required String storagePath,
    required String mimeType,
    required int fileSizeBytes,
    required String sha256Hex,
    int? pageCount,
    _iwoge0r8.DocumentStatus? status,
    String? errorCode,
    String? errorMessage,
    int? processingAttempts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         courseId: courseId,
         course: course,
         subjectId: subjectId,
         subject: subject,
         uploadedByAuthUserId: uploadedByAuthUserId,
         uploadedByAuthUser: uploadedByAuthUser,
         originalFileName: originalFileName,
         storagePath: storagePath,
         mimeType: mimeType,
         fileSizeBytes: fileSizeBytes,
         sha256Hex: sha256Hex,
         pageCount: pageCount,
         status: status,
         errorCode: errorCode,
         errorMessage: errorMessage,
         processingAttempts: processingAttempts,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CourseDocument]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CourseDocument copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedCourseDocument$course(),
    _is.UuidValue? subjectId = const _is.$UndefinedUuidValue(),
    _i1qu2k0y.Subject? subject = const _UndefinedCourseDocument$subject(),
    _is.UuidValue? uploadedByAuthUserId,
    _iacs.AuthUser? uploadedByAuthUser =
        const _UndefinedCourseDocument$uploadedByAuthUser(),
    String? originalFileName,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256Hex,
    Object? pageCount = _Undefined,
    _iwoge0r8.DocumentStatus? status,
    Object? errorCode = _Undefined,
    Object? errorMessage = _Undefined,
    int? processingAttempts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CourseDocument(
      id: id is _is.UndefinedSentinel ? this.id : id,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      subjectId: subjectId is _is.UndefinedSentinel
          ? this.subjectId
          : subjectId,
      subject: subject is _is.UndefinedSentinel
          ? this.subject?.copyWith()
          : subject,
      uploadedByAuthUserId: uploadedByAuthUserId ?? this.uploadedByAuthUserId,
      uploadedByAuthUser: uploadedByAuthUser is _is.UndefinedSentinel
          ? this.uploadedByAuthUser?.copyWith()
          : uploadedByAuthUser,
      originalFileName: originalFileName ?? this.originalFileName,
      storagePath: storagePath ?? this.storagePath,
      mimeType: mimeType ?? this.mimeType,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      sha256Hex: sha256Hex ?? this.sha256Hex,
      pageCount: pageCount is int? ? pageCount : this.pageCount,
      status: status ?? this.status,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      processingAttempts: processingAttempts ?? this.processingAttempts,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CourseDocumentUpdateTable extends _is.UpdateTable<CourseDocumentTable> {
  CourseDocumentUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> subjectId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.subjectId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> uploadedByAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.uploadedByAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> originalFileName(String value) =>
      _is.ColumnValue(
        table.originalFileName,
        value,
      );

  _is.ColumnValue<String, String> storagePath(String value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<String, String> mimeType(String value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> fileSizeBytes(int value) => _is.ColumnValue(
    table.fileSizeBytes,
    value,
  );

  _is.ColumnValue<String, String> sha256Hex(String value) => _is.ColumnValue(
    table.sha256Hex,
    value,
  );

  _is.ColumnValue<int, int> pageCount(int? value) => _is.ColumnValue(
    table.pageCount,
    value,
  );

  _is.ColumnValue<_iwoge0r8.DocumentStatus, _iwoge0r8.DocumentStatus> status(
    _iwoge0r8.DocumentStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> errorCode(String? value) => _is.ColumnValue(
    table.errorCode,
    value,
  );

  _is.ColumnValue<String, String> errorMessage(String? value) =>
      _is.ColumnValue(
        table.errorMessage,
        value,
      );

  _is.ColumnValue<int, int> processingAttempts(int value) => _is.ColumnValue(
    table.processingAttempts,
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
}

class CourseDocumentTable extends _is.Table<_is.UuidValue?> {
  CourseDocumentTable({super.tableRelation})
    : super(tableName: 'course_document') {
    updateTable = CourseDocumentUpdateTable(this);
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    subjectId = _is.ColumnUuid(
      'subjectId',
      this,
    );
    uploadedByAuthUserId = _is.ColumnUuid(
      'uploadedByAuthUserId',
      this,
    );
    originalFileName = _is.ColumnString(
      'originalFileName',
      this,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    fileSizeBytes = _is.ColumnInt(
      'fileSizeBytes',
      this,
    );
    sha256Hex = _is.ColumnString(
      'sha256Hex',
      this,
    );
    pageCount = _is.ColumnInt(
      'pageCount',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    errorCode = _is.ColumnString(
      'errorCode',
      this,
    );
    errorMessage = _is.ColumnString(
      'errorMessage',
      this,
    );
    processingAttempts = _is.ColumnInt(
      'processingAttempts',
      this,
      hasDefault: true,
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
  }

  late final CourseDocumentUpdateTable updateTable;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid subjectId;

  _i1qu2k0y.SubjectTable? _subject;

  late final _is.ColumnUuid uploadedByAuthUserId;

  _iacs.AuthUserTable? _uploadedByAuthUser;

  late final _is.ColumnString originalFileName;

  late final _is.ColumnString storagePath;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt fileSizeBytes;

  late final _is.ColumnString sha256Hex;

  late final _is.ColumnInt pageCount;

  late final _is.ColumnEnum<_iwoge0r8.DocumentStatus> status;

  late final _is.ColumnString errorCode;

  late final _is.ColumnString errorMessage;

  late final _is.ColumnInt processingAttempts;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: CourseDocument.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _i1qu2k0y.SubjectTable get subject {
    if (_subject != null) return _subject!;
    _subject = _is.createRelationTable(
      relationFieldName: 'subject',
      field: CourseDocument.t.subjectId,
      foreignField: _i1qu2k0y.Subject.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i1qu2k0y.SubjectTable(tableRelation: foreignTableRelation),
    );
    return _subject!;
  }

  _iacs.AuthUserTable get uploadedByAuthUser {
    if (_uploadedByAuthUser != null) return _uploadedByAuthUser!;
    _uploadedByAuthUser = _is.createRelationTable(
      relationFieldName: 'uploadedByAuthUser',
      field: CourseDocument.t.uploadedByAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _uploadedByAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    courseId,
    subjectId,
    uploadedByAuthUserId,
    originalFileName,
    storagePath,
    mimeType,
    fileSizeBytes,
    sha256Hex,
    pageCount,
    status,
    errorCode,
    errorMessage,
    processingAttempts,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'subject') {
      return subject;
    }
    if (relationField == 'uploadedByAuthUser') {
      return uploadedByAuthUser;
    }
    return null;
  }
}

class CourseDocumentInclude extends _is.IncludeObject {
  CourseDocumentInclude._({
    _ihz1wd4b.CourseInclude? course,
    _i1qu2k0y.SubjectInclude? subject,
    _iacs.AuthUserInclude? uploadedByAuthUser,
  }) {
    _course = course;
    _subject = subject;
    _uploadedByAuthUser = uploadedByAuthUser;
  }

  _ihz1wd4b.CourseInclude? _course;

  _i1qu2k0y.SubjectInclude? _subject;

  _iacs.AuthUserInclude? _uploadedByAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'course': _course,
    'subject': _subject,
    'uploadedByAuthUser': _uploadedByAuthUser,
  };

  @override
  _is.Table<_is.UuidValue?> get table => CourseDocument.t;
}

class CourseDocumentIncludeList extends _is.IncludeList {
  CourseDocumentIncludeList._({
    _is.WhereExpressionBuilder<CourseDocumentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CourseDocument.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CourseDocument.t;
}

class CourseDocumentRepository {
  const CourseDocumentRepository._();

  final attachRow = const CourseDocumentAttachRowRepository._();

  final detachRow = const CourseDocumentDetachRowRepository._();

  /// Returns a list of [CourseDocument]s matching the given query parameters.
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
  Future<List<CourseDocument>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseDocumentTable>? orderBy,
    _is.OrderByListBuilder<CourseDocumentTable>? orderByList,
    _is.Transaction? transaction,
    CourseDocumentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CourseDocument>(
      where: where?.call(CourseDocument.t),
      orderBy: orderBy?.call(CourseDocument.t),
      orderByList: orderByList?.call(CourseDocument.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CourseDocument]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CourseDocument.t`.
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
  _ida.Stream<List<CourseDocument>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseDocumentTable>? orderBy,
    _is.OrderByListBuilder<CourseDocumentTable>? orderByList,
    CourseDocumentInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CourseDocument>(
      where: where?.call(CourseDocument.t),
      orderBy: orderBy?.call(CourseDocument.t),
      orderByList: orderByList?.call(CourseDocument.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CourseDocument] matching the given query parameters.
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
  Future<CourseDocument?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseDocumentTable>? where,
    int? offset,
    _is.OrderByBuilder<CourseDocumentTable>? orderBy,
    _is.OrderByListBuilder<CourseDocumentTable>? orderByList,
    _is.Transaction? transaction,
    CourseDocumentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CourseDocument>(
      where: where?.call(CourseDocument.t),
      orderBy: orderBy?.call(CourseDocument.t),
      orderByList: orderByList?.call(CourseDocument.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CourseDocument] by its [id] or null if no such row exists.
  Future<CourseDocument?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    CourseDocumentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CourseDocument>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CourseDocument]s in the list and returns the inserted rows.
  ///
  /// The returned [CourseDocument]s will have their `id` fields set.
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
  Future<List<CourseDocument>> insert(
    _is.DatabaseSession session,
    List<CourseDocument> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CourseDocument>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CourseDocument] and returns the inserted row.
  ///
  /// The returned [CourseDocument] will have its `id` field set.
  Future<CourseDocument> insertRow(
    _is.DatabaseSession session,
    CourseDocument row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CourseDocument>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CourseDocument]s in the list and returns the resulting rows.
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
  /// The returned [CourseDocument]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CourseDocument>> upsert(
    _is.DatabaseSession session,
    List<CourseDocument> rows, {
    required _is.ColumnSelections<CourseDocumentTable> conflictColumns,
    _is.ColumnSelections<CourseDocumentTable>? updateColumns,
    _is.WhereExpressionBuilder<CourseDocumentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CourseDocument>(
      rows,
      conflictColumns: conflictColumns(CourseDocument.t),
      updateColumns: updateColumns?.call(CourseDocument.t),
      updateWhere: updateWhere?.call(CourseDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CourseDocument] and returns the resulting row.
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
  /// The returned [CourseDocument] will have its `id` field set.
  Future<CourseDocument?> upsertRow(
    _is.DatabaseSession session,
    CourseDocument row, {
    required _is.ColumnSelections<CourseDocumentTable> conflictColumns,
    _is.ColumnSelections<CourseDocumentTable>? updateColumns,
    _is.WhereExpressionBuilder<CourseDocumentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CourseDocument>(
      row,
      conflictColumns: conflictColumns(CourseDocument.t),
      updateColumns: updateColumns?.call(CourseDocument.t),
      updateWhere: updateWhere?.call(CourseDocument.t),
      transaction: transaction,
    );
  }

  /// Updates all [CourseDocument]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CourseDocument>> update(
    _is.DatabaseSession session,
    List<CourseDocument> rows, {
    _is.ColumnSelections<CourseDocumentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CourseDocument>(
      rows,
      columns: columns?.call(CourseDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CourseDocument]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CourseDocument> updateRow(
    _is.DatabaseSession session,
    CourseDocument row, {
    _is.ColumnSelections<CourseDocumentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CourseDocument>(
      row,
      columns: columns?.call(CourseDocument.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseDocument] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CourseDocument?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CourseDocumentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CourseDocument>(
      id,
      columnValues: columnValues(CourseDocument.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CourseDocument]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CourseDocument>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CourseDocumentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CourseDocumentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseDocumentTable>? orderBy,
    _is.OrderByListBuilder<CourseDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CourseDocument>(
      columnValues: columnValues(CourseDocument.t.updateTable),
      where: where(CourseDocument.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseDocument.t),
      orderByList: orderByList?.call(CourseDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CourseDocument]s in the list and returns the deleted rows.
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
  Future<List<CourseDocument>> delete(
    _is.DatabaseSession session,
    List<CourseDocument> rows, {
    _is.OrderByBuilder<CourseDocumentTable>? orderBy,
    _is.OrderByListBuilder<CourseDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CourseDocument>(
      rows,
      orderBy: orderBy?.call(CourseDocument.t),
      orderByList: orderByList?.call(CourseDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CourseDocument].
  Future<CourseDocument> deleteRow(
    _is.DatabaseSession session,
    CourseDocument row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CourseDocument>(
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
  Future<List<CourseDocument>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CourseDocumentTable> where,
    _is.OrderByBuilder<CourseDocumentTable>? orderBy,
    _is.OrderByListBuilder<CourseDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CourseDocument>(
      where: where(CourseDocument.t),
      orderBy: orderBy?.call(CourseDocument.t),
      orderByList: orderByList?.call(CourseDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseDocumentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CourseDocument>(
      where: where?.call(CourseDocument.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CourseDocument] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CourseDocumentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CourseDocument>(
      where: where(CourseDocument.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CourseDocumentAttachRowRepository {
  const CourseDocumentAttachRowRepository._();

  /// Creates a relation between the given [CourseDocument] and [Course]
  /// by setting the [CourseDocument]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    CourseDocument courseDocument,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (courseDocument.id == null) {
      throw ArgumentError.notNull('courseDocument.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $courseDocument = courseDocument.copyWith(courseId: course.id);
    await session.db.updateRow<CourseDocument>(
      $courseDocument,
      columns: [CourseDocument.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [CourseDocument] and [Subject]
  /// by setting the [CourseDocument]'s foreign key `subjectId` to refer to the [Subject].
  Future<void> subject(
    _is.DatabaseSession session,
    CourseDocument courseDocument,
    _i1qu2k0y.Subject subject, {
    _is.Transaction? transaction,
  }) async {
    if (courseDocument.id == null) {
      throw ArgumentError.notNull('courseDocument.id');
    }
    if (subject.id == null) {
      throw ArgumentError.notNull('subject.id');
    }

    var $courseDocument = courseDocument.copyWith(subjectId: subject.id);
    await session.db.updateRow<CourseDocument>(
      $courseDocument,
      columns: [CourseDocument.t.subjectId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [CourseDocument] and [AuthUser]
  /// by setting the [CourseDocument]'s foreign key `uploadedByAuthUserId` to refer to the [AuthUser].
  Future<void> uploadedByAuthUser(
    _is.DatabaseSession session,
    CourseDocument courseDocument,
    _iacs.AuthUser uploadedByAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (courseDocument.id == null) {
      throw ArgumentError.notNull('courseDocument.id');
    }
    if (uploadedByAuthUser.id == null) {
      throw ArgumentError.notNull('uploadedByAuthUser.id');
    }

    var $courseDocument = courseDocument.copyWith(
      uploadedByAuthUserId: uploadedByAuthUser.id,
    );
    await session.db.updateRow<CourseDocument>(
      $courseDocument,
      columns: [CourseDocument.t.uploadedByAuthUserId],
      transaction: transaction,
    );
  }
}

class CourseDocumentDetachRowRepository {
  const CourseDocumentDetachRowRepository._();

  /// Detaches the relation between this [CourseDocument] and the [Subject] set in `subject`
  /// by setting the [CourseDocument]'s foreign key `subjectId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> subject(
    _is.DatabaseSession session,
    CourseDocument courseDocument, {
    _is.Transaction? transaction,
  }) async {
    if (courseDocument.id == null) {
      throw ArgumentError.notNull('courseDocument.id');
    }

    var $courseDocument = courseDocument.copyWith(subjectId: null);
    await session.db.updateRow<CourseDocument>(
      $courseDocument,
      columns: [CourseDocument.t.subjectId],
      transaction: transaction,
    );
  }
}
