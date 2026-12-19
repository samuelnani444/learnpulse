# Learning Materials & PDF Management — Proposed Serverpod API Contracts

These contracts document the backend endpoints expected by `ServerpodMaterialsRepository` (`learnpulse_flutter/lib/features/materials/data/repositories/serverpod_materials_repository.dart`). None of these endpoints exist in `learnpulse_client` yet.

All endpoints must enforce `requireLogin => true`, role/course ownership checks (`requireCourseTeacher` for upload/review/delete; `requireCourseMember` for student reading), server-derived private storage paths, and `%PDF-` / size / SHA-256 verification.

---

## 1. `document.requestDocumentUpload({courseId, fileName, byteSize, sha256})`
**Purpose:** Validate quota, extension, and size before issuing a Serverpod `FileUploader` upload description targeting private storage (`courses/{courseId}/docs/{documentId}.pdf`).  
**Response (`DocumentUploadInitDto`):**
```json
{
  "documentId": "uuid",
  "uploadDescription": "string",
  "maxBytes": 10485760
}
```

## 2. `document.finalizeDocumentUpload(String documentId)`
**Purpose:** Verify cloud storage upload (`verifyUpload`), enqueue `PdfIngestionFutureCall`, and return initial `MaterialDocumentDto` (`documentReceived`).

## 3. `document.listDocuments({courseId?, subject?, stage?, query?})`
**Purpose:** List documents owned by the teacher's courses with overview counts (`totalDocuments`, `processedDocuments`, `processingDocuments`, `reviewRequiredDocuments`).

## 4. `document.getDocumentDetails(String documentId)` & `document.retryProcessing(String documentId)` & `document.deleteDocument(String documentId)`
**Purpose:** Retrieve processing/extraction status, re-enqueue failed extraction, or delete document + associated chunks/drafts.

## 5. `document.getExtractedContent(String documentId)`
**Purpose:** Return extracted representative `DocumentChunk` excerpts (page number, section title, sanitized text) and AI-extracted `ConceptDraft`s (`draftId`, `label`, `learningObjective`, `pageReferences`, `confidencePercent`, `decision`).

## 6. `conceptDraft.saveReview({documentId, decisions})`
**Purpose:** Persist teacher edits, approvals, and rejections on `ConceptDraft`s and publish approved concepts into the course concept taxonomy.

## 7. `studentMaterials.listCourseMaterials({courseId?, query?})`
**Purpose:** Return student-visible course materials with availability (`available` vs `processing`), published concept labels, and safe representative excerpts (plus optional short-lived `temporaryDownloadUrl` when viewing full PDFs).
