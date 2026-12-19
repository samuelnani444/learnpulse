# Learning Materials & PDF Management — Serverpod Integration

`ServerpodMaterialsRepository` (`learnpulse_flutter/lib/features/materials/data/repositories/serverpod_materials_repository.dart`) connects directly to the generated `EndpointDocument`, `EndpointConcept`, and `EndpointCourse` RPCs in `learnpulse_client`.

All endpoints enforce authenticated sessions (`requireLogin => true`), server-side role/course ownership (`instructorAuthUserId` for teachers; active enrollment for students), and `401 Unauthorized` session expiration via `AuthController.handleSessionExpired()`.

---

## 1. Integrated Serverpod RPCs

### Document Lifecycle (`client.document`)
- `requestUpload({courseId, subjectId, fileName, byteSize, sha256Hex})` -> `DocumentUploadTicketDto`
- `FileUploader(uploadDescription).uploadByteData(...)` -> Direct binary upload to private Serverpod storage
- `finalizeUpload(documentId)` -> `DocumentStatusDto`
- `getDocumentStatus(documentId)` -> `DocumentStatusDto` (bounded polling strictly during `pendingUpload` / `uploaded` / `processing`; never loops `finalizeUpload` or `triggerExtraction`)
- `getCourseDocuments(courseId)` -> `List<CourseDocumentDto>` (teacher receives all non-deleted documents; enrolled students receive `completed` documents only with internal error fields scrubbed)
- `getDownloadUrl(documentId)` -> `DocumentDownloadUrlDto` (5-minute signed temporary URL)
- `deleteDocument(documentId)` -> `void`

### Concept Extraction & Review (`client.concept`)
- `triggerExtraction(documentId)` -> `AiJobDto` (explicit teacher trigger on `completed` documents; guarded client-side against duplicate/concurrent or polling invocations)
- `getCourseConcepts(courseId, includeDrafts: ...)` -> `List<ConceptDto>` (`includeDrafts: true` for owning teachers; `false` / `approved` only for enrolled students)
- `getConceptGraph(courseId)` -> `ConceptGraphDto` (supplies prerequisite `ConceptPrerequisiteEdgeDto` links)
- `reviewConcept(conceptId, status, edits: ConceptReviewRequest?)` -> `ConceptDto`

---

## 2. Explicit Limitations & Unsupported Capabilities
1. **Failed PDF Ingestion Retry (`DocumentStatus.failed`):** Backend `finalizeUpload` rejects failed documents; retry UI is hidden for failed server ingestion (`supportsProcessingRetry = false`). Teachers delete failed documents and re-upload a valid PDF. (Failed AI `AiJobDto` extraction jobs can be explicitly re-triggered once.)
2. **Standalone `DocumentChunk` Browsing & Confidence Scores:** No backend RPC returns ungrounded document chunks, section headings, or numeric extraction confidence scores. Production reviews display only verified `ConceptSourceRefDto` citations (`pageNumber`, `excerpt`) without synthetic excerpts or confidence percentages.
3. **AI Job Status Polling Endpoint:** `EndpointConcept` does not expose a dedicated `getExtractionJobStatus(jobId)` RPC; the frontend submits `triggerExtraction(documentId)` once per completed document and relies on explicit refresh (`getCourseConcepts`) rather than polling `triggerExtraction()`.
