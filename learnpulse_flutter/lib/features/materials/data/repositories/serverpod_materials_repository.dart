import 'dart:async';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:learnpulse_client/learnpulse_client.dart'
    show
        Client,
        ConceptDto,
        ConceptGraphDto,
        ConceptReviewRequest,
        ConceptStatus,
        DocumentStatus,
        FileUploader,
        SubjectDto;

import '../../../courses/domain/validators/course_input_validator.dart';
import '../../domain/models/extracted_content.dart';
import '../../domain/models/material_document.dart';
import '../../domain/models/materials_error.dart';
import '../../domain/models/picked_pdf_file.dart';
import '../../domain/models/student_material.dart';
import '../../domain/repositories/materials_repository.dart';
import '../mappers/materials_dto_mapper.dart';
import '../mappers/materials_error_mapper.dart';

typedef PdfByteUploader =
    Future<bool> Function(String uploadDescription, Uint8List bytes);

/// Production [MaterialsRepository] backed by generated Serverpod
/// `document`, `concept`, and `course` RPC endpoints.
///
/// Uses direct private storage upload via [FileUploader], SHA-256 checksum
/// verification, bounded `document.getDocumentStatus` polling, duplicate-request
/// guards around `concept.triggerExtraction`, role-enforced backend visibility,
/// and never falls back to mock data.
class ServerpodMaterialsRepository implements MaterialsRepository {
  ServerpodMaterialsRepository(
    this.client, {
    this.onUnauthorized,
    PdfByteUploader? pdfUploader,
    this.statusPollInterval = const Duration(milliseconds: 800),
    this.maxStatusPolls = 45,
  }) : _pdfUploader = pdfUploader ?? _defaultFileUploader;

  static const int minConceptTitleLength = 2;
  static const int maxConceptTitleLength = 100;
  static const int minConceptDescriptionLength = 10;
  static const int maxConceptDescriptionLength = 1000;

  final Client client;
  final FutureOr<void> Function()? onUnauthorized;
  final PdfByteUploader _pdfUploader;
  final Duration statusPollInterval;
  final int maxStatusPolls;

  final Map<String, MaterialDocument> _documentCache = {};
  final Map<String, String> _courseIdByDocumentId = {};
  final Map<String, List<ConceptDto>> _conceptsByCourseId = {};
  final Map<String, ConceptGraphDto> _graphByCourseId = {};
  final Map<String, AiExtractionJobSummary> _aiJobsByDocumentId = {};
  final Set<String> _inFlightExtractions = {};

  static Future<bool> _defaultFileUploader(
    String uploadDescription,
    Uint8List bytes,
  ) {
    final uploader = FileUploader(uploadDescription);
    return uploader.uploadByteData(ByteData.sublistView(bytes));
  }

  /// Lowercase SHA-256 hex digest computed deterministically over [bytes].
  static String computeSha256Hex(Uint8List bytes) {
    return sha256.convert(bytes).toString().toLowerCase();
  }

  @override
  Future<TeacherMaterialsOverview> getTeacherMaterials({
    String? courseId,
    String? subject,
    DocumentProcessingStage? stage,
    String? query,
  }) {
    return _guard(() async {
      final normalizedScope = _validateOptionalUuid(
        courseId,
        fieldName: 'Course ID',
      );
      final teacherCourses = await client.course.getTeacherCourses();
      if (teacherCourses.isEmpty) {
        _documentCache.clear();
        return const TeacherMaterialsOverview(
          documents: [],
          courses: [],
          metrics: MaterialsOverviewMetrics(
            totalDocuments: 0,
            processedDocuments: 0,
            processingDocuments: 0,
            reviewRequiredDocuments: 0,
          ),
          isDevelopmentFixture: false,
        );
      }

      final courseOptions = <MaterialCourseOption>[];
      final subjectsByCourse = <String, Map<String, SubjectDto>>{};

      final subjectLists = await Future.wait([
        for (final course in teacherCourses)
          course.subjectCount > 0
              ? client.course.getCourseSubjects(course.courseId)
              : Future.value(const <SubjectDto>[]),
      ]);

      for (var i = 0; i < teacherCourses.length; i++) {
        final course = teacherCourses[i];
        final subjects = subjectLists[i];
        subjectsByCourse[course.courseId] = {
          for (final s in subjects) s.subjectId: s,
        };
        courseOptions.add(
          MaterialsDtoMapper.fromTeacherCourseDto(course, subjects: subjects),
        );
      }

      final targetCourses = normalizedScope != null
          ? [
              for (final course in teacherCourses)
                if (course.courseId == normalizedScope) course,
            ]
          : teacherCourses;

      if (normalizedScope != null && targetCourses.isEmpty) {
        throw const MaterialsRepositoryException(
          kind: MaterialsFailureKind.notFound,
          userMessage: 'The selected course was not found.',
        );
      }

      final docLists = await Future.wait([
        for (final course in targetCourses)
          client.document.getCourseDocuments(course.courseId),
      ]);
      final conceptLists = await Future.wait([
        for (final course in targetCourses)
          client.concept.getCourseConcepts(
            course.courseId,
            includeDrafts: true,
          ),
      ]);
      final graphList = await Future.wait([
        for (final course in targetCourses)
          client.concept.getConceptGraph(course.courseId),
      ]);

      final allDocs = <MaterialDocument>[];
      for (var i = 0; i < targetCourses.length; i++) {
        final course = targetCourses[i];
        final docs = docLists[i];
        final concepts = conceptLists[i];
        final graph = graphList[i];
        final subjectMap = subjectsByCourse[course.courseId] ?? const {};

        _conceptsByCourseId[course.courseId] = concepts;
        _graphByCourseId[course.courseId] = graph;

        for (final docDto in docs) {
          if (docDto.status == DocumentStatus.deleted) continue;
          final linkedConcepts = MaterialsDtoMapper.conceptsForDocument(
            docDto.documentId,
            concepts,
          );
          final subjectLabel = docDto.subjectId != null
              ? (subjectMap[docDto.subjectId!]?.title ?? 'Course Subject')
              : (subjectMap.values.firstOrNull?.title ??
                    'General Course Material');

          if (linkedConcepts.isNotEmpty) {
            final cachedJob = _aiJobsByDocumentId[docDto.documentId];
            if (cachedJob != null && cachedJob.isInFlight) {
              _aiJobsByDocumentId[docDto.documentId] = AiExtractionJobSummary(
                jobId: cachedJob.jobId,
                documentId: cachedJob.documentId,
                status: AiExtractionStatus.completed,
                attemptCount: cachedJob.attemptCount,
                startedAt: cachedJob.startedAt,
                completedAt: DateTime.now().toUtc(),
              );
            }
          }

          final mapped = MaterialsDtoMapper.fromCourseDocumentDto(
            docDto,
            courseCode: course.code,
            courseTitle: course.title,
            subjectLabel: subjectLabel,
            documentConcepts: linkedConcepts,
            aiJob: _aiJobsByDocumentId[docDto.documentId],
          );
          _documentCache[mapped.documentId] = mapped;
          _courseIdByDocumentId[mapped.documentId] = course.courseId;
          allDocs.add(mapped);
        }
      }

      allDocs.sort((a, b) => b.uploadedAt.compareTo(a.uploadedAt));
      final filtered = _filterTeacherDocuments(
        allDocs,
        courseId: normalizedScope,
        subject: subject,
        stage: stage,
        query: query,
      );

      return TeacherMaterialsOverview(
        documents: filtered,
        courses: courseOptions,
        metrics: MaterialsOverviewMetrics.fromDocuments(allDocs),
        isDevelopmentFixture: false,
      );
    });
  }

  List<MaterialDocument> _filterTeacherDocuments(
    List<MaterialDocument> docs, {
    String? courseId,
    String? subject,
    DocumentProcessingStage? stage,
    String? query,
  }) {
    var filtered = docs;
    if (courseId != null) {
      filtered = filtered.where((d) => d.courseId == courseId).toList();
    }
    if (subject != null) {
      filtered = filtered.where((d) => d.subject == subject).toList();
    }
    if (stage != null) {
      filtered = filtered.where((d) => d.processingStage == stage).toList();
    }
    final q = query?.trim().toLowerCase() ?? '';
    if (q.isNotEmpty) {
      filtered = filtered.where((d) {
        return d.fileName.toLowerCase().contains(q) ||
            d.courseCode.toLowerCase().contains(q) ||
            d.courseTitle.toLowerCase().contains(q) ||
            d.subject.toLowerCase().contains(q);
      }).toList();
    }
    return filtered;
  }

  @override
  Future<MaterialDocument> getDocumentDetail(String documentId) {
    return _guard(() async {
      final validId = _requireUuid(documentId, fieldName: 'Document ID');
      final statusDto = await client.document.getDocumentStatus(validId);
      final cached = _documentCache[validId];
      if (cached == null) {
        throw const MaterialsRepositoryException(
          kind: MaterialsFailureKind.notFound,
          userMessage:
              'Document metadata is not loaded yet. Refresh course materials.',
        );
      }

      final concepts = _conceptsByCourseId[cached.courseId] ?? const [];
      final linked = MaterialsDtoMapper.conceptsForDocument(validId, concepts);
      final updated = MaterialsDtoMapper.mergeStatusDto(
        cached,
        statusDto,
        documentConcepts: linked,
        aiJob: _aiJobsByDocumentId[validId],
      );
      _documentCache[validId] = updated;
      return updated;
    });
  }

  @override
  Stream<MaterialDocument> uploadAndProcessPdf({
    required PickedPdfFile file,
    required MaterialCourseOption course,
    String? subjectId,
    bool simulateUploadFailure = false,
  }) async* {
    try {
      final validCourseId = _requireUuid(
        course.courseId,
        fieldName: 'Course ID',
      );
      final validSubjectId = _validateOptionalUuid(
        subjectId ?? course.subjectId,
        fieldName: 'Subject ID',
      );

      final validation = PdfValidator.validate(
        file,
        targetCourseId: validCourseId,
        existingDocuments: _documentCache.values.toList(),
      );
      if (!validation.isValid) {
        throw MaterialsRepositoryException(
          kind: MaterialsFailureKind.invalidFile,
          userMessage: validation.errorMessage ?? 'Invalid PDF file.',
        );
      }

      final trimmedFileName = file.fileName.trim();
      final sha256Hex = computeSha256Hex(file.bytes);

      final ticket = await client.document.requestUpload(
        courseId: validCourseId,
        subjectId: validSubjectId,
        fileName: trimmedFileName,
        byteSize: file.byteSize,
        sha256Hex: sha256Hex,
      );

      if (file.byteSize > ticket.maxFileSizeBytes) {
        throw MaterialsRepositoryException(
          kind: MaterialsFailureKind.invalidFile,
          userMessage:
              'PDF exceeds the server upload limit (${ticket.maxFileSizeBytes} bytes).',
        );
      }

      final subjectLabel = validSubjectId != null
          ? (course.subjects
                    .where((s) => s.subjectId == validSubjectId)
                    .firstOrNull
                    ?.title ??
                course.subject)
          : course.subject;

      var doc = MaterialDocument(
        documentId: ticket.documentId,
        fileName: trimmedFileName,
        fileType: 'PDF',
        byteSize: file.byteSize,
        courseId: validCourseId,
        courseCode: course.code,
        courseTitle: course.title,
        subject: subjectLabel,
        subjectId: validSubjectId,
        uploadedAt: DateTime.now().toUtc(),
        processingStage: DocumentProcessingStage.uploading,
        extractionStatus: DocumentExtractionStatus.notStarted,
        isSimulatedLocal: false,
        uploadProgress: 0.25,
        supportsProcessingRetry: false,
      );
      _documentCache[doc.documentId] = doc;
      _courseIdByDocumentId[doc.documentId] = validCourseId;
      yield doc;

      final uploadedOk = await _pdfUploader(
        ticket.uploadDescription,
        file.bytes,
      );
      if (!uploadedOk) {
        doc = doc.copyWith(
          processingStage: DocumentProcessingStage.failed,
          extractionStatus: DocumentExtractionStatus.failed,
          failureReason:
              'Direct file transfer to private server storage failed. Check connection and try uploading again.',
          supportsProcessingRetry: false,
        );
        _documentCache[doc.documentId] = doc;
        yield doc;
        return;
      }

      doc = doc.copyWith(uploadProgress: 1.0);
      _documentCache[doc.documentId] = doc;
      yield doc;

      var statusDto = await client.document.finalizeUpload(ticket.documentId);
      doc = MaterialsDtoMapper.mergeStatusDto(doc, statusDto);
      _documentCache[doc.documentId] = doc;
      yield doc;

      // Poll strictly `document.getDocumentStatus` while backend ingestion is
      // non-terminal (`pendingUpload` / `uploaded` / `processing`). Never call
      // `finalizeUpload` or `triggerExtraction` in a polling loop.
      var polls = 0;
      while ((statusDto.status == DocumentStatus.pendingUpload ||
              statusDto.status == DocumentStatus.uploaded ||
              statusDto.status == DocumentStatus.processing) &&
          polls < maxStatusPolls) {
        polls += 1;
        if (statusPollInterval > Duration.zero) {
          await Future<void>.delayed(statusPollInterval);
        }
        statusDto = await client.document.getDocumentStatus(ticket.documentId);
        doc = MaterialsDtoMapper.mergeStatusDto(doc, statusDto);
        _documentCache[doc.documentId] = doc;
        yield doc;
      }
    } catch (error) {
      final mapped = MaterialsErrorMapper.map(error);
      if (mapped.isUnauthorized && onUnauthorized != null) {
        await onUnauthorized!();
      }
      throw mapped;
    }
  }

  @override
  Stream<MaterialDocument> retryProcessing(String documentId) async* {
    // Backend `finalizeUpload` rejects documents in `DocumentStatus.failed`
    // and provides no failed-PDF re-ingestion endpoint.
    throw const MaterialsRepositoryException(
      kind: MaterialsFailureKind.invalidState,
      userMessage:
          'Failed PDF ingestion cannot be retried on the backend. Delete the failed record and upload a valid PDF.',
    );
  }

  @override
  Future<AiExtractionJobSummary> triggerConceptExtraction(String documentId) {
    return _guard(() async {
      final validId = _requireUuid(documentId, fieldName: 'Document ID');

      if (_inFlightExtractions.contains(validId)) {
        throw const MaterialsRepositoryException(
          kind: MaterialsFailureKind.invalidState,
          userMessage:
              'Concept extraction request is already in progress for this document.',
        );
      }

      final cachedJob = _aiJobsByDocumentId[validId];
      if (cachedJob != null && cachedJob.status != AiExtractionStatus.failed) {
        return cachedJob;
      }

      final cachedDoc = _documentCache[validId];
      if (cachedDoc != null &&
          cachedDoc.processingStage.stepNumber <
              DocumentProcessingStage.extractionCompleted.stepNumber) {
        throw const MaterialsRepositoryException(
          kind: MaterialsFailureKind.invalidState,
          userMessage:
              'Concept extraction can only start after PDF text extraction completes.',
        );
      }

      _inFlightExtractions.add(validId);
      try {
        final dtoJob = await client.concept.triggerExtraction(validId);
        final mapped = MaterialsDtoMapper.fromAiJobDto(dtoJob);
        _aiJobsByDocumentId[validId] = mapped;

        if (cachedDoc != null) {
          final concepts = _conceptsByCourseId[cachedDoc.courseId] ?? const [];
          final linked = MaterialsDtoMapper.conceptsForDocument(
            validId,
            concepts,
          );
          final hasDrafts = linked.any(
            (c) => c.status == ConceptStatus.draft,
          );
          _documentCache[validId] = cachedDoc.copyWith(
            processingStage: mapped.isInFlight
                ? DocumentProcessingStage.conceptIdentification
                : (hasDrafts
                      ? DocumentProcessingStage.reviewRequired
                      : DocumentProcessingStage.extractionCompleted),
            extractionStatus: mapped.isInFlight
                ? DocumentExtractionStatus.extracting
                : (mapped.status == AiExtractionStatus.failed
                      ? DocumentExtractionStatus.failed
                      : (hasDrafts
                            ? DocumentExtractionStatus.awaitingReview
                            : (linked.isNotEmpty
                                  ? DocumentExtractionStatus.reviewedApproved
                                  : DocumentExtractionStatus.notStarted))),
            failureReason: mapped.errorMessage,
            clearFailureReason: mapped.errorMessage == null,
            aiExtractionJob: mapped,
          );
        }

        return mapped;
      } finally {
        _inFlightExtractions.remove(validId);
      }
    });
  }

  @override
  Future<void> deleteDocument(String documentId) {
    return _guard(() async {
      final validId = _requireUuid(documentId, fieldName: 'Document ID');
      await client.document.deleteDocument(validId);
      _documentCache.remove(validId);
      _courseIdByDocumentId.remove(validId);
      _aiJobsByDocumentId.remove(validId);
    });
  }

  @override
  Future<DocumentReviewBundle> getExtractedContentForReview(String documentId) {
    return _guard(() async {
      final validId = _requireUuid(documentId, fieldName: 'Document ID');
      final courseId = _courseIdByDocumentId[validId];
      if (courseId == null) {
        throw const MaterialsRepositoryException(
          kind: MaterialsFailureKind.notFound,
          userMessage:
              'Course context for this document is missing. Refresh the list and try again.',
        );
      }

      final concepts = await client.concept.getCourseConcepts(
        courseId,
        includeDrafts: true,
      );
      final graph = await client.concept.getConceptGraph(courseId);
      _conceptsByCourseId[courseId] = concepts;
      _graphByCourseId[courseId] = graph;

      return MaterialsDtoMapper.buildReviewBundle(
        documentId: validId,
        courseConcepts: concepts,
        graph: graph,
      );
    });
  }

  @override
  Future<DocumentReviewBundle> saveConceptReview({
    required String documentId,
    required List<ConceptDraftItem> updatedDrafts,
  }) {
    return _guard(() async {
      final validId = _requireUuid(documentId, fieldName: 'Document ID');
      final courseId = _courseIdByDocumentId[validId];
      if (courseId == null) {
        throw const MaterialsRepositoryException(
          kind: MaterialsFailureKind.notFound,
          userMessage: 'Course context for this document is missing.',
        );
      }

      final existingConcepts =
          _conceptsByCourseId[courseId] ??
          await client.concept.getCourseConcepts(
            courseId,
            includeDrafts: true,
          );
      final existingById = <String, ConceptDto>{
        for (final c in existingConcepts) c.conceptId: c,
      };

      for (final item in updatedDrafts) {
        final existing = existingById[item.draftId];
        if (existing == null) continue;

        final trimmedTitle = item.label.trim();
        final trimmedDescription = item.learningObjective.trim();
        if (trimmedTitle.length < minConceptTitleLength ||
            trimmedTitle.length > maxConceptTitleLength) {
          throw const MaterialsRepositoryException(
            kind: MaterialsFailureKind.invalidInput,
            userMessage: 'Concept title must be between 2 and 100 characters.',
          );
        }
        if (trimmedDescription.length < minConceptDescriptionLength ||
            trimmedDescription.length > maxConceptDescriptionLength) {
          throw const MaterialsRepositoryException(
            kind: MaterialsFailureKind.invalidInput,
            userMessage:
                'Learning objective / description must be between 10 and 1000 characters.',
          );
        }

        final targetStatus = MaterialsDtoMapper.toConceptStatus(item.decision);
        final targetDifficulty = item.difficulty != null
            ? MaterialsDtoMapper.toDifficultyLevel(item.difficulty!)
            : existing.difficulty;

        final titleChanged = trimmedTitle != existing.title;
        final descriptionChanged = trimmedDescription != existing.description;
        final difficultyChanged = targetDifficulty != existing.difficulty;
        final statusChanged = targetStatus != existing.status;

        if (!statusChanged &&
            !titleChanged &&
            !descriptionChanged &&
            !difficultyChanged) {
          continue;
        }

        final hasEdits =
            titleChanged || descriptionChanged || difficultyChanged;
        await client.concept.reviewConcept(
          item.draftId,
          targetStatus,
          edits: hasEdits
              ? ConceptReviewRequest(
                  title: titleChanged ? trimmedTitle : null,
                  description: descriptionChanged ? trimmedDescription : null,
                  difficulty: difficultyChanged ? targetDifficulty : null,
                )
              : null,
        );
      }

      return getExtractedContentForReview(validId);
    });
  }

  @override
  Future<StudentMaterialsOverview> getStudentMaterials({
    String? courseId,
    String? query,
  }) {
    return _guard(() async {
      final normalizedScope = _validateOptionalUuid(
        courseId,
        fieldName: 'Course ID',
      );
      final enrolledCourses = await client.course.getMyCourses();
      if (enrolledCourses.isEmpty) {
        return const StudentMaterialsOverview(
          materials: [],
          courses: [],
          isDevelopmentFixture: false,
        );
      }

      final courseOptions = <MaterialCourseOption>[];
      final subjectsByCourse = <String, Map<String, SubjectDto>>{};

      final subjectLists = await Future.wait([
        for (final course in enrolledCourses)
          client.course.getCourseSubjects(course.courseId),
      ]);

      for (var i = 0; i < enrolledCourses.length; i++) {
        final course = enrolledCourses[i];
        final subjects = subjectLists[i];
        subjectsByCourse[course.courseId] = {
          for (final s in subjects) s.subjectId: s,
        };
        courseOptions.add(
          MaterialsDtoMapper.fromEnrolledCourseDto(course, subjects: subjects),
        );
      }

      final targetCourses = normalizedScope != null
          ? [
              for (final c in enrolledCourses)
                if (c.courseId == normalizedScope) c,
            ]
          : enrolledCourses;

      if (normalizedScope != null && targetCourses.isEmpty) {
        throw const MaterialsRepositoryException(
          kind: MaterialsFailureKind.notFound,
          userMessage: 'You are not enrolled in the selected course.',
        );
      }

      final docLists = await Future.wait([
        for (final c in targetCourses)
          client.document.getCourseDocuments(c.courseId),
      ]);
      final conceptLists = await Future.wait([
        for (final c in targetCourses)
          client.concept.getCourseConcepts(c.courseId, includeDrafts: false),
      ]);
      final graphLists = await Future.wait([
        for (final c in targetCourses)
          client.concept.getConceptGraph(c.courseId),
      ]);

      final items = <StudentMaterialItem>[];
      for (var i = 0; i < targetCourses.length; i++) {
        final course = targetCourses[i];
        final docs = docLists[i];
        final concepts = conceptLists[i];
        final graph = graphLists[i];
        final subjectMap = subjectsByCourse[course.courseId] ?? const {};

        for (final doc in docs) {
          if (doc.status == DocumentStatus.deleted) continue;
          final subjectLabel = doc.subjectId != null
              ? (subjectMap[doc.subjectId!]?.title ?? 'Course Subject')
              : (subjectMap.values.firstOrNull?.title ?? 'Enrolled Course');

          items.add(
            MaterialsDtoMapper.toStudentMaterialItem(
              doc,
              courseCode: course.code,
              courseTitle: course.title,
              subjectLabel: subjectLabel,
              approvedCourseConcepts: concepts,
              graph: graph,
            ),
          );
        }
      }

      items.sort((a, b) => b.uploadedAt.compareTo(a.uploadedAt));
      final q = query?.trim().toLowerCase() ?? '';
      final filtered = q.isEmpty
          ? items
          : items.where((item) {
              return item.title.toLowerCase().contains(q) ||
                  item.courseCode.toLowerCase().contains(q) ||
                  item.courseTitle.toLowerCase().contains(q) ||
                  item.subject.toLowerCase().contains(q) ||
                  item.approvedConceptLabels.any(
                    (label) => label.toLowerCase().contains(q),
                  );
            }).toList();

      return StudentMaterialsOverview(
        materials: filtered,
        courses: courseOptions,
        isDevelopmentFixture: false,
      );
    });
  }

  @override
  Future<DocumentDownloadLink> getDocumentDownloadUrl(String documentId) {
    return _guard(() async {
      final validId = _requireUuid(documentId, fieldName: 'Document ID');
      final dto = await client.document.getDownloadUrl(validId);
      return DocumentDownloadLink(
        documentId: dto.documentId,
        url: dto.url,
        expiresInSeconds: dto.expiresInSeconds,
      );
    });
  }

  String _requireUuid(String raw, {required String fieldName}) {
    final error = CourseInputValidator.validateUuid(raw, fieldName: fieldName);
    if (error != null) {
      throw MaterialsRepositoryException(
        kind: MaterialsFailureKind.invalidInput,
        userMessage: error,
      );
    }
    return raw.trim().toLowerCase();
  }

  String? _validateOptionalUuid(String? raw, {required String fieldName}) {
    if (raw == null || raw.trim().isEmpty) return null;
    return _requireUuid(raw, fieldName: fieldName);
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (error) {
      final mapped = MaterialsErrorMapper.map(error);
      if (mapped.isUnauthorized && onUnauthorized != null) {
        await onUnauthorized!();
      }
      throw mapped;
    }
  }
}
