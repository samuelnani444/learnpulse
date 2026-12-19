import 'package:learnpulse_client/learnpulse_client.dart' as dto;

import '../../domain/models/extracted_content.dart';
import '../../domain/models/material_document.dart';
import '../../domain/models/student_material.dart';
import '../../domain/repositories/materials_repository.dart';

/// Pure static mappers converting generated Serverpod Document, Concept, and
/// Course DTOs into LearnPulse Materials domain models without fabricating
/// missing chunks, section titles, or confidence percentages.
abstract final class MaterialsDtoMapper {
  static MaterialCourseOption fromTeacherCourseDto(
    dto.TeacherCourseSummaryDto course, {
    List<dto.SubjectDto> subjects = const [],
  }) {
    final mappedSubjects = [
      for (final s in subjects)
        MaterialSubjectOption(
          subjectId: s.subjectId,
          code: s.code,
          title: s.title,
        ),
    ];
    final primarySubject = mappedSubjects.isNotEmpty
        ? mappedSubjects.first
        : null;

    return MaterialCourseOption(
      courseId: course.courseId,
      code: course.code,
      title: course.title,
      subject: primarySubject?.title ?? 'General Course Material',
      subjectId: primarySubject?.subjectId,
      subjects: mappedSubjects,
    );
  }

  static MaterialCourseOption fromEnrolledCourseDto(
    dto.EnrolledCourseSummaryDto course, {
    List<dto.SubjectDto> subjects = const [],
  }) {
    final mappedSubjects = [
      for (final s in subjects)
        MaterialSubjectOption(
          subjectId: s.subjectId,
          code: s.code,
          title: s.title,
        ),
    ];
    final primarySubject = mappedSubjects.isNotEmpty
        ? mappedSubjects.first
        : null;

    return MaterialCourseOption(
      courseId: course.courseId,
      code: course.code,
      title: course.title,
      subject: primarySubject?.title ?? 'Enrolled Course',
      subjectId: primarySubject?.subjectId,
      subjects: mappedSubjects,
    );
  }

  static MaterialDocument fromCourseDocumentDto(
    dto.CourseDocumentDto doc, {
    required String courseCode,
    required String courseTitle,
    String subjectLabel = 'General Course Material',
    List<dto.ConceptDto> documentConcepts = const [],
    AiExtractionJobSummary? aiJob,
  }) {
    final approvedCount = documentConcepts
        .where((c) => c.status == dto.ConceptStatus.approved)
        .length;
    final hasDrafts = documentConcepts.any(
      (c) => c.status == dto.ConceptStatus.draft,
    );

    final (stage, extraction) = _mapStages(
      docStatus: doc.status,
      aiJob: aiJob,
      concepts: documentConcepts,
      hasDrafts: hasDrafts,
    );

    return MaterialDocument(
      documentId: doc.documentId,
      fileName: doc.fileName,
      fileType: 'PDF',
      byteSize: doc.fileSizeBytes,
      courseId: doc.courseId,
      courseCode: courseCode,
      courseTitle: courseTitle,
      subject: subjectLabel,
      subjectId: doc.subjectId,
      uploadedAt: doc.createdAt,
      processingStage: stage,
      extractionStatus: extraction,
      isSimulatedLocal: false,
      pageCount: doc.pageCount,
      chunkCount: doc.chunkCount,
      uploadProgress: doc.status == dto.DocumentStatus.pendingUpload
          ? 0.0
          : 1.0,
      identifiedConceptCount: documentConcepts.length,
      approvedConceptCount: approvedCount,
      errorCode: doc.errorCode,
      failureReason: doc.errorMessage,
      // Backend finalizeUpload rejects failed documents; failed PDF byte
      // ingestion requires re-uploading a valid PDF rather than retrying.
      supportsProcessingRetry: false,
      aiExtractionJob: aiJob,
    );
  }

  static MaterialDocument mergeStatusDto(
    MaterialDocument current,
    dto.DocumentStatusDto statusDto, {
    List<dto.ConceptDto> documentConcepts = const [],
    AiExtractionJobSummary? aiJob,
  }) {
    final effectiveJob = aiJob ?? current.aiExtractionJob;
    final hasDrafts = documentConcepts.any(
      (c) => c.status == dto.ConceptStatus.draft,
    );
    final approvedCount = documentConcepts
        .where((c) => c.status == dto.ConceptStatus.approved)
        .length;

    final (stage, extraction) = _mapStages(
      docStatus: statusDto.status,
      aiJob: effectiveJob,
      concepts: documentConcepts,
      hasDrafts: hasDrafts,
    );

    return current.copyWith(
      processingStage: stage,
      extractionStatus: extraction,
      pageCount: statusDto.pageCount ?? current.pageCount,
      chunkCount: statusDto.chunkCount,
      uploadProgress: statusDto.status == dto.DocumentStatus.pendingUpload
          ? current.uploadProgress
          : 1.0,
      identifiedConceptCount: documentConcepts.isNotEmpty
          ? documentConcepts.length
          : current.identifiedConceptCount,
      approvedConceptCount: documentConcepts.isNotEmpty
          ? approvedCount
          : current.approvedConceptCount,
      errorCode: statusDto.errorCode,
      failureReason: statusDto.errorMessage,
      clearFailureReason: statusDto.errorMessage == null,
      supportsProcessingRetry: false,
      aiExtractionJob: effectiveJob,
    );
  }

  static (DocumentProcessingStage, DocumentExtractionStatus) _mapStages({
    required dto.DocumentStatus docStatus,
    required AiExtractionJobSummary? aiJob,
    required List<dto.ConceptDto> concepts,
    required bool hasDrafts,
  }) {
    return switch (docStatus) {
      dto.DocumentStatus.pendingUpload => (
        DocumentProcessingStage.uploadPending,
        DocumentExtractionStatus.notStarted,
      ),
      dto.DocumentStatus.uploaded => (
        DocumentProcessingStage.documentReceived,
        DocumentExtractionStatus.extracting,
      ),
      dto.DocumentStatus.processing => (
        DocumentProcessingStage.textExtraction,
        DocumentExtractionStatus.extracting,
      ),
      dto.DocumentStatus.failed || dto.DocumentStatus.deleted => (
        DocumentProcessingStage.failed,
        DocumentExtractionStatus.failed,
      ),
      dto.DocumentStatus.completed => _mapCompletedStage(
        aiJob: aiJob,
        concepts: concepts,
        hasDrafts: hasDrafts,
      ),
    };
  }

  static (DocumentProcessingStage, DocumentExtractionStatus)
  _mapCompletedStage({
    required AiExtractionJobSummary? aiJob,
    required List<dto.ConceptDto> concepts,
    required bool hasDrafts,
  }) {
    if (aiJob != null && aiJob.isInFlight) {
      return (
        DocumentProcessingStage.conceptIdentification,
        DocumentExtractionStatus.extracting,
      );
    }
    if (aiJob != null && aiJob.status == AiExtractionStatus.failed) {
      return (
        DocumentProcessingStage.extractionCompleted,
        DocumentExtractionStatus.failed,
      );
    }
    if (hasDrafts) {
      return (
        DocumentProcessingStage.reviewRequired,
        DocumentExtractionStatus.awaitingReview,
      );
    }
    if (concepts.isNotEmpty) {
      return (
        DocumentProcessingStage.extractionCompleted,
        DocumentExtractionStatus.reviewedApproved,
      );
    }
    return (
      DocumentProcessingStage.extractionCompleted,
      DocumentExtractionStatus.notStarted,
    );
  }

  static AiExtractionJobSummary fromAiJobDto(dto.AiJobDto job) {
    final status = switch (job.status) {
      dto.AiJobStatus.pending => AiExtractionStatus.pending,
      dto.AiJobStatus.running => AiExtractionStatus.running,
      dto.AiJobStatus.completed => AiExtractionStatus.completed,
      dto.AiJobStatus.failed => AiExtractionStatus.failed,
    };

    return AiExtractionJobSummary(
      jobId: job.jobId,
      documentId: job.documentId ?? '',
      status: status,
      attemptCount: job.attemptCount,
      errorCode: job.errorCode,
      errorMessage: job.errorMessage,
      startedAt: job.startedAt,
      completedAt: job.completedAt,
    );
  }

  static DocumentReviewBundle buildReviewBundle({
    required String documentId,
    required List<dto.ConceptDto> courseConcepts,
    dto.ConceptGraphDto? graph,
  }) {
    final docConcepts = conceptsForDocument(documentId, courseConcepts);
    final conceptTitleById = <String, String>{
      for (final c in (graph?.concepts ?? courseConcepts)) c.conceptId: c.title,
    };
    final prereqsByConceptId = <String, List<String>>{};
    for (final edge
        in graph?.edges ?? const <dto.ConceptPrerequisiteEdgeDto>[]) {
      final prereqTitle = conceptTitleById[edge.prerequisiteConceptId];
      if (prereqTitle != null && prereqTitle.isNotEmpty) {
        prereqsByConceptId
            .putIfAbsent(edge.conceptId, () => <String>[])
            .add(prereqTitle);
      }
    }

    final excerpts = <ExtractedTextExcerpt>[];
    final seenExcerptKeys = <String>{};
    final drafts = <ConceptDraftItem>[];

    for (final concept in docConcepts) {
      final pages = <int>{};
      for (final ref in concept.sourceReferences) {
        if (ref.documentId != documentId) continue;
        pages.add(ref.pageNumber);
        final excerptText = ref.excerpt?.trim() ?? '';
        if (excerptText.isNotEmpty) {
          final dedupKey = '${ref.pageNumber}:$excerptText';
          if (seenExcerptKeys.add(dedupKey)) {
            excerpts.add(
              ExtractedTextExcerpt(
                id: '${concept.conceptId}-p${ref.pageNumber}-${excerpts.length}',
                pageNumber: ref.pageNumber,
                sectionTitle: 'Grounded citation · ${concept.title}',
                content: excerptText,
              ),
            );
          }
        }
      }

      final sortedPages = pages.toList()..sort();
      drafts.add(
        ConceptDraftItem(
          draftId: concept.conceptId,
          label: concept.title,
          learningObjective: concept.description,
          pageReferences: sortedPages,
          // Backend ConceptDto does not calculate or expose confidence %.
          confidencePercent: null,
          decision: fromConceptStatus(concept.status),
          difficulty: fromDifficultyLevel(concept.difficulty),
          prerequisiteTitles: List<String>.unmodifiable(
            prereqsByConceptId[concept.conceptId] ?? const [],
          ),
        ),
      );
    }

    excerpts.sort((a, b) => a.pageNumber.compareTo(b.pageNumber));

    return DocumentReviewBundle(
      documentId: documentId,
      excerpts: List<ExtractedTextExcerpt>.unmodifiable(excerpts),
      conceptDrafts: List<ConceptDraftItem>.unmodifiable(drafts),
      isSimulatedFixture: false,
      supportsStandaloneExcerpts: false,
    );
  }

  static StudentMaterialItem toStudentMaterialItem(
    dto.CourseDocumentDto doc, {
    required String courseCode,
    required String courseTitle,
    required String subjectLabel,
    required List<dto.ConceptDto> approvedCourseConcepts,
    dto.ConceptGraphDto? graph,
  }) {
    final linkedConcepts = conceptsForDocument(
      doc.documentId,
      approvedCourseConcepts,
    );
    final conceptTitleById = <String, String>{
      for (final c in (graph?.concepts ?? approvedCourseConcepts))
        c.conceptId: c.title,
    };

    final prereqLabels = <String>{};
    final excerpts = <ExtractedTextExcerpt>[];
    final seenExcerptKeys = <String>{};

    for (final concept in linkedConcepts) {
      for (final edge
          in graph?.edges ?? const <dto.ConceptPrerequisiteEdgeDto>[]) {
        if (edge.conceptId == concept.conceptId) {
          final prereqTitle = conceptTitleById[edge.prerequisiteConceptId];
          if (prereqTitle != null && prereqTitle.isNotEmpty) {
            prereqLabels.add(prereqTitle);
          }
        }
      }

      for (final ref in concept.sourceReferences) {
        if (ref.documentId != doc.documentId) continue;
        final text = ref.excerpt?.trim() ?? '';
        if (text.isNotEmpty) {
          final key = '${ref.pageNumber}:$text';
          if (seenExcerptKeys.add(key)) {
            excerpts.add(
              ExtractedTextExcerpt(
                id: '${concept.conceptId}-p${ref.pageNumber}-${excerpts.length}',
                pageNumber: ref.pageNumber,
                sectionTitle: 'Cited in ${concept.title}',
                content: text,
              ),
            );
          }
        }
      }
    }

    excerpts.sort((a, b) => a.pageNumber.compareTo(b.pageNumber));
    final isCompleted = doc.status == dto.DocumentStatus.completed;

    return StudentMaterialItem(
      documentId: doc.documentId,
      title: doc.fileName,
      fileType: 'PDF',
      byteSize: doc.fileSizeBytes,
      courseId: doc.courseId,
      courseCode: courseCode,
      courseTitle: courseTitle,
      subject: subjectLabel,
      uploadedAt: doc.createdAt,
      availability: isCompleted
          ? StudentMaterialAvailability.available
          : StudentMaterialAvailability.processing,
      summary: linkedConcepts.isNotEmpty
          ? 'Covers ${linkedConcepts.length} instructor-approved '
                '${linkedConcepts.length == 1 ? 'concept' : 'concepts'} '
                'across ${doc.pageCount ?? 0} '
                '${doc.pageCount == 1 ? 'page' : 'pages'}.'
          : (doc.pageCount != null
                ? 'Processed course PDF (${doc.pageCount} pages, ${doc.chunkCount} chunks).'
                : 'Course PDF document (${doc.chunkCount} extracted chunks).'),
      approvedConceptLabels: [for (final c in linkedConcepts) c.title],
      previewExcerpts: excerpts,
      pageCount: doc.pageCount,
      prerequisiteConceptLabels: prereqLabels.toList()..sort(),
      supportsSignedDownload: isCompleted,
    );
  }

  static List<dto.ConceptDto> conceptsForDocument(
    String documentId,
    List<dto.ConceptDto> courseConcepts,
  ) {
    return [
      for (final concept in courseConcepts)
        if (concept.sourceReferences.any((ref) => ref.documentId == documentId))
          concept,
    ];
  }

  static ConceptDraftDecision fromConceptStatus(dto.ConceptStatus status) {
    return switch (status) {
      dto.ConceptStatus.draft => ConceptDraftDecision.pending,
      dto.ConceptStatus.approved => ConceptDraftDecision.approved,
      dto.ConceptStatus.rejected => ConceptDraftDecision.rejected,
    };
  }

  static dto.ConceptStatus toConceptStatus(ConceptDraftDecision decision) {
    return switch (decision) {
      ConceptDraftDecision.pending => dto.ConceptStatus.draft,
      ConceptDraftDecision.approved => dto.ConceptStatus.approved,
      ConceptDraftDecision.rejected => dto.ConceptStatus.rejected,
    };
  }

  static ConceptDifficulty fromDifficultyLevel(dto.DifficultyLevel level) {
    return switch (level) {
      dto.DifficultyLevel.easy => ConceptDifficulty.easy,
      dto.DifficultyLevel.medium => ConceptDifficulty.medium,
      dto.DifficultyLevel.hard => ConceptDifficulty.hard,
    };
  }

  static dto.DifficultyLevel toDifficultyLevel(ConceptDifficulty difficulty) {
    return switch (difficulty) {
      ConceptDifficulty.easy => dto.DifficultyLevel.easy,
      ConceptDifficulty.medium => dto.DifficultyLevel.medium,
      ConceptDifficulty.hard => dto.DifficultyLevel.hard,
    };
  }
}
