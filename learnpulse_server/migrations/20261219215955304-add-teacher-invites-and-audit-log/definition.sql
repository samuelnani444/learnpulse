BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class AiJob as table ai_job
--
CREATE TABLE "ai_job" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "documentId" uuid,
    "jobType" text NOT NULL,
    "idempotencyKey" text NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "errorCode" text,
    "errorMessage" text,
    "startedAt" timestamp without time zone,
    "completedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ai_job_idempotency_unique_idx" ON "ai_job" USING btree ("idempotencyKey");
CREATE INDEX "ai_job_course_status_idx" ON "ai_job" USING btree ("courseId", "status");

--
-- Class AiUsageLedger as table ai_usage_ledger
--
CREATE TABLE "ai_usage_ledger" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "provider" text NOT NULL,
    "modelName" text NOT NULL,
    "operationType" text NOT NULL,
    "promptVersion" text NOT NULL,
    "inputTokens" bigint,
    "outputTokens" bigint,
    "latencyMs" bigint NOT NULL,
    "succeeded" boolean NOT NULL,
    "errorCode" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ai_usage_ledger_created_idx" ON "ai_usage_ledger" USING btree ("createdAt");

--
-- Class AppUser as table app_user
--
CREATE TABLE "app_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "role" text NOT NULL DEFAULT 'student'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "app_user_auth_user_id_unique_idx" ON "app_user" USING btree ("authUserId");

--
-- Class Assessment as table assessment
--
CREATE TABLE "assessment" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "subjectId" uuid,
    "teacherAuthUserId" uuid NOT NULL,
    "title" text NOT NULL,
    "description" text,
    "type" text NOT NULL,
    "status" text NOT NULL DEFAULT 'draft'::text,
    "totalMarks" double precision NOT NULL DEFAULT 0.0,
    "timeLimitMinutes" bigint,
    "dueAt" timestamp without time zone,
    "questionCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "publishedAt" timestamp without time zone,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "assessment_course_status_idx" ON "assessment" USING btree ("courseId", "status");
CREATE INDEX "assessment_course_type_idx" ON "assessment" USING btree ("courseId", "type");

--
-- Class AssessmentAttempt as table assessment_attempt
--
CREATE TABLE "assessment_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "assessmentId" uuid NOT NULL,
    "studentAuthUserId" uuid NOT NULL,
    "status" text NOT NULL DEFAULT 'inProgress'::text,
    "gradingStatus" text NOT NULL DEFAULT 'pending'::text,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "submittedAt" timestamp without time zone,
    "totalEarnedMarks" double precision,
    "totalMaxMarks" double precision,
    "percentageScore" double precision,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "assessment_attempt_assessment_student_idx" ON "assessment_attempt" USING btree ("assessmentId", "studentAuthUserId");
CREATE INDEX "assessment_attempt_student_status_idx" ON "assessment_attempt" USING btree ("studentAuthUserId", "status");

--
-- Class AssessmentQuestion as table assessment_question
--
CREATE TABLE "assessment_question" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "assessmentId" uuid NOT NULL,
    "questionId" uuid NOT NULL,
    "questionOrder" bigint NOT NULL,
    "marks" double precision NOT NULL DEFAULT 1.0
);

-- Indexes
CREATE UNIQUE INDEX "assessment_question_unique_idx" ON "assessment_question" USING btree ("assessmentId", "questionId");
CREATE UNIQUE INDEX "assessment_question_order_unique_idx" ON "assessment_question" USING btree ("assessmentId", "questionOrder");

--
-- Class AttemptAnswer as table attempt_answer
--
CREATE TABLE "attempt_answer" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "attemptId" uuid NOT NULL,
    "questionId" uuid NOT NULL,
    "selectedOptionId" uuid,
    "selectedBoolean" boolean,
    "answeredAt" timestamp without time zone,
    "isCorrect" boolean,
    "awardedMarks" double precision,
    "evaluatedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "attempt_answer_unique_idx" ON "attempt_answer" USING btree ("attemptId", "questionId");

--
-- Class AuditLog as table audit_log
--
CREATE TABLE "audit_log" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "actorAuthUserId" uuid,
    "actorSource" text NOT NULL,
    "action" text NOT NULL,
    "targetEntity" text NOT NULL,
    "targetId" text NOT NULL,
    "outcome" text NOT NULL,
    "reason" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "audit_log_target_idx" ON "audit_log" USING btree ("targetEntity", "targetId");
CREATE INDEX "audit_log_action_created_idx" ON "audit_log" USING btree ("action", "createdAt");

--
-- Class Concept as table concept
--
CREATE TABLE "concept" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "sourceDocumentId" uuid,
    "normalizedName" text NOT NULL,
    "slug" text NOT NULL,
    "description" text NOT NULL,
    "difficulty" text NOT NULL DEFAULT 'medium'::text,
    "status" text NOT NULL DEFAULT 'draft'::text,
    "createdByAi" boolean NOT NULL DEFAULT false,
    "modelName" text,
    "promptVersion" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "concept_course_slug_unique_idx" ON "concept" USING btree ("courseId", "slug");
CREATE INDEX "concept_course_status_idx" ON "concept" USING btree ("courseId", "status");

--
-- Class ConceptPrerequisite as table concept_prerequisite
--
CREATE TABLE "concept_prerequisite" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "conceptId" uuid NOT NULL,
    "prerequisiteConceptId" uuid NOT NULL,
    "rationale" text,
    "createdByAi" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "concept_prereq_unique_idx" ON "concept_prerequisite" USING btree ("conceptId", "prerequisiteConceptId");
CREATE INDEX "concept_prereq_course_idx" ON "concept_prerequisite" USING btree ("courseId");

--
-- Class ConceptSourceReference as table concept_source_reference
--
CREATE TABLE "concept_source_reference" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "conceptId" uuid NOT NULL,
    "documentId" uuid NOT NULL,
    "chunkId" uuid NOT NULL,
    "pageNumber" bigint NOT NULL,
    "excerpt" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "concept_source_ref_unique_idx" ON "concept_source_reference" USING btree ("conceptId", "chunkId");
CREATE INDEX "concept_source_ref_doc_idx" ON "concept_source_reference" USING btree ("documentId");

--
-- Class Course as table course
--
CREATE TABLE "course" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "code" text NOT NULL,
    "title" text NOT NULL,
    "description" text,
    "instructorAuthUserId" uuid NOT NULL,
    "instructorDisplayName" text NOT NULL,
    "isPublished" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "course_code_unique_idx" ON "course" USING btree ("code");
CREATE INDEX "course_instructor_idx" ON "course" USING btree ("instructorAuthUserId");
CREATE INDEX "course_published_idx" ON "course" USING btree ("isPublished");

--
-- Class CourseDocument as table course_document
--
CREATE TABLE "course_document" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "subjectId" uuid,
    "uploadedByAuthUserId" uuid NOT NULL,
    "originalFileName" text NOT NULL,
    "storagePath" text NOT NULL,
    "mimeType" text NOT NULL,
    "fileSizeBytes" bigint NOT NULL,
    "sha256Hex" text NOT NULL,
    "pageCount" bigint,
    "status" text NOT NULL DEFAULT 'pendingUpload'::text,
    "errorCode" text,
    "errorMessage" text,
    "processingAttempts" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "course_document_storage_path_unique_idx" ON "course_document" USING btree ("storagePath");
CREATE INDEX "course_document_course_status_idx" ON "course_document" USING btree ("courseId", "status");
CREATE INDEX "course_document_course_sha256_idx" ON "course_document" USING btree ("courseId", "sha256Hex");

--
-- Class CourseEnrollment as table course_enrollment
--
CREATE TABLE "course_enrollment" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "studentAuthUserId" uuid NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "enrolledAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "course_enrollment_course_student_unique_idx" ON "course_enrollment" USING btree ("courseId", "studentAuthUserId");
CREATE INDEX "course_enrollment_student_status_idx" ON "course_enrollment" USING btree ("studentAuthUserId", "status");
CREATE INDEX "course_enrollment_course_status_idx" ON "course_enrollment" USING btree ("courseId", "status");

--
-- Class DocumentChunk as table document_chunk
--
CREATE TABLE "document_chunk" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "documentId" uuid NOT NULL,
    "courseId" uuid NOT NULL,
    "chunkIndex" bigint NOT NULL,
    "startPage" bigint NOT NULL,
    "endPage" bigint NOT NULL,
    "extractedText" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "document_chunk_doc_index_unique_idx" ON "document_chunk" USING btree ("documentId", "chunkIndex");
CREATE INDEX "document_chunk_course_doc_idx" ON "document_chunk" USING btree ("courseId", "documentId");

--
-- Class ImprovementSnapshot as table improvement_snapshot
--
CREATE TABLE "improvement_snapshot" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "studentAuthUserId" uuid NOT NULL,
    "courseId" uuid NOT NULL,
    "conceptId" uuid NOT NULL,
    "reassessmentSessionId" uuid,
    "baselineSnapshotId" uuid,
    "reassessmentSnapshotId" uuid,
    "baselineMasteryPercent" double precision,
    "reassessmentMasteryPercent" double precision,
    "improvementDelta" double precision,
    "baselineBand" text NOT NULL,
    "reassessmentBand" text NOT NULL,
    "category" text NOT NULL,
    "algorithmVersion" text NOT NULL,
    "computedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "improvement_snapshot_session_concept_unique_idx" ON "improvement_snapshot" USING btree ("reassessmentSessionId", "conceptId");
CREATE INDEX "improvement_snapshot_student_course_time_idx" ON "improvement_snapshot" USING btree ("studentAuthUserId", "courseId", "computedAt");
CREATE INDEX "improvement_snapshot_student_concept_idx" ON "improvement_snapshot" USING btree ("studentAuthUserId", "conceptId");

--
-- Class KnowledgeGap as table knowledge_gap
--
CREATE TABLE "knowledge_gap" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "studentAuthUserId" uuid NOT NULL,
    "courseId" uuid NOT NULL,
    "conceptId" uuid NOT NULL,
    "masteryPercent" double precision NOT NULL,
    "confidence" double precision NOT NULL,
    "band" text NOT NULL,
    "severity" text NOT NULL,
    "diagnosisReason" text NOT NULL,
    "isPrerequisiteRelated" boolean NOT NULL DEFAULT false,
    "isUnassessed" boolean NOT NULL DEFAULT false,
    "status" text NOT NULL DEFAULT 'active'::text,
    "evidenceCount" bigint NOT NULL DEFAULT 0,
    "algorithmVersion" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "knowledge_gap_student_course_status_idx" ON "knowledge_gap" USING btree ("studentAuthUserId", "courseId", "status");
CREATE INDEX "knowledge_gap_student_concept_status_idx" ON "knowledge_gap" USING btree ("studentAuthUserId", "conceptId", "status");
CREATE INDEX "knowledge_gap_course_concept_idx" ON "knowledge_gap" USING btree ("courseId", "conceptId");

--
-- Class KnowledgeGapEvidence as table knowledge_gap_evidence
--
CREATE TABLE "knowledge_gap_evidence" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "knowledgeGapId" uuid NOT NULL,
    "masterySnapshotId" uuid,
    "relatedAttemptId" uuid,
    "conceptId" uuid NOT NULL,
    "evidenceType" text NOT NULL,
    "description" text NOT NULL,
    "evidenceTimestamp" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "knowledge_gap_evidence_gap_idx" ON "knowledge_gap_evidence" USING btree ("knowledgeGapId");

--
-- Class KnowledgeGapRelationship as table knowledge_gap_relationship
--
CREATE TABLE "knowledge_gap_relationship" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "knowledgeGapId" uuid NOT NULL,
    "prerequisiteConceptId" uuid NOT NULL,
    "dependentConceptId" uuid NOT NULL,
    "prerequisiteEdgeId" uuid,
    "prerequisiteBand" text NOT NULL,
    "isDirect" boolean NOT NULL DEFAULT true,
    "reason" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "knowledge_gap_rel_unique_idx" ON "knowledge_gap_relationship" USING btree ("knowledgeGapId", "prerequisiteConceptId", "dependentConceptId");

--
-- Class LearningActivity as table learning_activity
--
CREATE TABLE "learning_activity" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "studentAuthUserId" uuid NOT NULL,
    "courseId" uuid,
    "type" text NOT NULL,
    "title" text NOT NULL,
    "courseCode" text NOT NULL,
    "outcomeSummary" text NOT NULL,
    "occurredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "sourceEntityType" text,
    "sourceEntityId" text
);

-- Indexes
CREATE INDEX "learning_activity_student_occurred_idx" ON "learning_activity" USING btree ("studentAuthUserId", "occurredAt");
CREATE INDEX "learning_activity_student_course_idx" ON "learning_activity" USING btree ("studentAuthUserId", "courseId");

--
-- Class MasteryEvidenceInput as table mastery_evidence_input
--
CREATE TABLE "mastery_evidence_input" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "snapshotId" uuid NOT NULL,
    "attemptAnswerId" uuid NOT NULL,
    "attemptId" uuid NOT NULL,
    "questionId" uuid NOT NULL,
    "normalizedScore" double precision NOT NULL,
    "difficultyWeight" double precision NOT NULL,
    "assessmentTypeWeight" double precision NOT NULL,
    "recencyWeight" double precision NOT NULL,
    "finalWeight" double precision NOT NULL,
    "evidenceTimestamp" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "mastery_evidence_snapshot_answer_unique_idx" ON "mastery_evidence_input" USING btree ("snapshotId", "attemptAnswerId");

--
-- Class MasterySnapshot as table mastery_snapshot
--
CREATE TABLE "mastery_snapshot" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "studentAuthUserId" uuid NOT NULL,
    "courseId" uuid NOT NULL,
    "conceptId" uuid NOT NULL,
    "masteryPercent" double precision NOT NULL,
    "confidence" double precision NOT NULL,
    "band" text NOT NULL,
    "evidenceCount" bigint NOT NULL,
    "totalEvidenceWeight" double precision NOT NULL,
    "formulaVersion" text NOT NULL,
    "isLatest" boolean NOT NULL DEFAULT true,
    "computedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "mastery_snapshot_student_course_latest_idx" ON "mastery_snapshot" USING btree ("studentAuthUserId", "courseId", "isLatest");
CREATE INDEX "mastery_snapshot_student_concept_time_idx" ON "mastery_snapshot" USING btree ("studentAuthUserId", "conceptId", "computedAt");

--
-- Class Question as table question
--
CREATE TABLE "question" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "conceptId" uuid,
    "sourceChunkId" uuid,
    "sourceDocumentId" uuid,
    "sourcePageNumber" bigint,
    "type" text NOT NULL,
    "questionText" text NOT NULL,
    "difficulty" text NOT NULL DEFAULT 'medium'::text,
    "marks" double precision NOT NULL DEFAULT 1.0,
    "correctBooleanAnswer" boolean,
    "explanation" text NOT NULL,
    "fingerprint" text NOT NULL,
    "createdByAi" boolean NOT NULL DEFAULT false,
    "modelName" text,
    "promptVersion" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "question_course_fingerprint_unique_idx" ON "question" USING btree ("courseId", "fingerprint");
CREATE INDEX "question_course_concept_idx" ON "question" USING btree ("courseId", "conceptId");

--
-- Class QuestionOption as table question_option
--
CREATE TABLE "question_option" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "questionId" uuid NOT NULL,
    "optionText" text NOT NULL,
    "optionOrder" bigint NOT NULL,
    "isCorrect" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE UNIQUE INDEX "question_option_order_unique_idx" ON "question_option" USING btree ("questionId", "optionOrder");

--
-- Class ReassessmentConcept as table reassessment_concept
--
CREATE TABLE "reassessment_concept" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "reassessmentSessionId" uuid NOT NULL,
    "conceptId" uuid NOT NULL,
    "baselineSnapshotId" uuid,
    "reassessmentSnapshotId" uuid,
    "baselineMasteryPercent" double precision NOT NULL,
    "targetOrder" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "reassessment_concept_unique_idx" ON "reassessment_concept" USING btree ("reassessmentSessionId", "conceptId");

--
-- Class ReassessmentSession as table reassessment_session
--
CREATE TABLE "reassessment_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "studentAuthUserId" uuid NOT NULL,
    "courseId" uuid NOT NULL,
    "recoveryPlanId" uuid,
    "assessmentId" uuid,
    "attemptId" uuid,
    "title" text NOT NULL,
    "status" text NOT NULL DEFAULT 'available'::text,
    "conceptSetFingerprint" text NOT NULL,
    "planningVersion" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "submittedAt" timestamp without time zone,
    "evaluatedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "reassessment_session_student_course_status_idx" ON "reassessment_session" USING btree ("studentAuthUserId", "courseId", "status");
CREATE INDEX "reassessment_session_student_fp_idx" ON "reassessment_session" USING btree ("studentAuthUserId", "courseId", "conceptSetFingerprint");

--
-- Class RecoveryActivity as table recovery_activity
--
CREATE TABLE "recovery_activity" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "recoveryPlanId" uuid NOT NULL,
    "knowledgeGapId" uuid,
    "conceptId" uuid NOT NULL,
    "activityType" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "instructions" text NOT NULL,
    "rationale" text NOT NULL,
    "activityOrder" bigint NOT NULL,
    "estimatedMinutes" bigint NOT NULL,
    "priority" text NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "relatedDocumentId" uuid,
    "relatedDocumentChunkId" uuid,
    "relatedAssessmentId" uuid,
    "pageReference" bigint,
    "aiGeneratedGuidance" boolean NOT NULL DEFAULT false,
    "isPinned" boolean NOT NULL DEFAULT false,
    "isTeacherAssigned" boolean NOT NULL DEFAULT false,
    "assignedByTeacherAuthUserId" uuid,
    "carriedFromActivityId" uuid,
    "teacherNote" text,
    "teacherNoteUpdatedAt" timestamp without time zone,
    "preservationKey" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "recovery_activity_plan_order_unique_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "activityOrder");
CREATE INDEX "recovery_activity_plan_status_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "status");
CREATE INDEX "recovery_activity_plan_pinned_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "isPinned");
CREATE UNIQUE INDEX "recovery_activity_plan_preservation_unique_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "preservationKey");

--
-- Class RecoveryActivityEvidence as table recovery_activity_evidence
--
CREATE TABLE "recovery_activity_evidence" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "recoveryActivityId" uuid NOT NULL,
    "relatedDocumentId" uuid,
    "relatedDocumentChunkId" uuid,
    "relatedAssessmentId" uuid,
    "relatedAttemptId" uuid,
    "completionNote" text NOT NULL,
    "completedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "recovery_activity_evidence_activity_idx" ON "recovery_activity_evidence" USING btree ("recoveryActivityId");

--
-- Class RecoveryPlan as table recovery_plan
--
CREATE TABLE "recovery_plan" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "studentAuthUserId" uuid NOT NULL,
    "courseId" uuid NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "diagnosisVersion" text NOT NULL,
    "diagnosisFingerprint" text NOT NULL,
    "planGenerationVersion" text NOT NULL,
    "aiEnriched" boolean NOT NULL DEFAULT false,
    "aiModelName" text,
    "aiPromptVersion" text,
    "totalActivityCount" bigint NOT NULL DEFAULT 0,
    "completedActivityCount" bigint NOT NULL DEFAULT 0,
    "teacherNote" text,
    "teacherNoteUpdatedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "startedAt" timestamp without time zone,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "recovery_plan_student_course_status_idx" ON "recovery_plan" USING btree ("studentAuthUserId", "courseId", "status");
CREATE INDEX "recovery_plan_student_course_fp_idx" ON "recovery_plan" USING btree ("studentAuthUserId", "courseId", "diagnosisFingerprint");

--
-- Class StudentProfile as table student_profile
--
CREATE TABLE "student_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "institution" text,
    "program" text,
    "yearOfStudy" bigint,
    "dailyStudyBudgetMinutes" bigint NOT NULL DEFAULT 60,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "student_profile_auth_user_id_unique_idx" ON "student_profile" USING btree ("authUserId");

--
-- Class Subject as table subject
--
CREATE TABLE "subject" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "courseId" uuid NOT NULL,
    "code" text NOT NULL,
    "title" text NOT NULL,
    "description" text,
    "sortOrder" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "subject_course_code_unique_idx" ON "subject" USING btree ("courseId", "code");
CREATE INDEX "subject_course_order_idx" ON "subject" USING btree ("courseId", "sortOrder");

--
-- Class TeacherInvite as table teacher_invite
--
CREATE TABLE "teacher_invite" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "email" text NOT NULL,
    "tokenHash" text NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "expiresAt" timestamp without time zone NOT NULL,
    "issuedByAuthUserId" uuid,
    "issuedBySource" text NOT NULL,
    "acceptedByAuthUserId" uuid,
    "acceptedAt" timestamp without time zone,
    "revokedByAuthUserId" uuid,
    "revokedAt" timestamp without time zone,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "teacher_invite_token_hash_unique_idx" ON "teacher_invite" USING btree ("tokenHash");
CREATE INDEX "teacher_invite_email_status_idx" ON "teacher_invite" USING btree ("email", "status");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountOtpLoginRequest as table serverpod_auth_idp_email_account_otp_login_request
--
CREATE TABLE "serverpod_auth_idp_email_account_otp_login_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "completeChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_otp_login_request_email" ON "serverpod_auth_idp_email_account_otp_login_request" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "ai_job" table
--
ALTER TABLE ONLY "ai_job"
    ADD CONSTRAINT "ai_job_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ai_job"
    ADD CONSTRAINT "ai_job_fk_1"
    FOREIGN KEY("documentId")
    REFERENCES "course_document"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "app_user" table
--
ALTER TABLE ONLY "app_user"
    ADD CONSTRAINT "app_user_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "assessment" table
--
ALTER TABLE ONLY "assessment"
    ADD CONSTRAINT "assessment_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assessment"
    ADD CONSTRAINT "assessment_fk_1"
    FOREIGN KEY("subjectId")
    REFERENCES "subject"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assessment"
    ADD CONSTRAINT "assessment_fk_2"
    FOREIGN KEY("teacherAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "assessment_attempt" table
--
ALTER TABLE ONLY "assessment_attempt"
    ADD CONSTRAINT "assessment_attempt_fk_0"
    FOREIGN KEY("assessmentId")
    REFERENCES "assessment"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assessment_attempt"
    ADD CONSTRAINT "assessment_attempt_fk_1"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "assessment_question" table
--
ALTER TABLE ONLY "assessment_question"
    ADD CONSTRAINT "assessment_question_fk_0"
    FOREIGN KEY("assessmentId")
    REFERENCES "assessment"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assessment_question"
    ADD CONSTRAINT "assessment_question_fk_1"
    FOREIGN KEY("questionId")
    REFERENCES "question"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "attempt_answer" table
--
ALTER TABLE ONLY "attempt_answer"
    ADD CONSTRAINT "attempt_answer_fk_0"
    FOREIGN KEY("attemptId")
    REFERENCES "assessment_attempt"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "attempt_answer"
    ADD CONSTRAINT "attempt_answer_fk_1"
    FOREIGN KEY("questionId")
    REFERENCES "question"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "attempt_answer"
    ADD CONSTRAINT "attempt_answer_fk_2"
    FOREIGN KEY("selectedOptionId")
    REFERENCES "question_option"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "concept" table
--
ALTER TABLE ONLY "concept"
    ADD CONSTRAINT "concept_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "concept"
    ADD CONSTRAINT "concept_fk_1"
    FOREIGN KEY("sourceDocumentId")
    REFERENCES "course_document"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "concept_prerequisite" table
--
ALTER TABLE ONLY "concept_prerequisite"
    ADD CONSTRAINT "concept_prerequisite_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "concept_prerequisite"
    ADD CONSTRAINT "concept_prerequisite_fk_1"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "concept_prerequisite"
    ADD CONSTRAINT "concept_prerequisite_fk_2"
    FOREIGN KEY("prerequisiteConceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "concept_source_reference" table
--
ALTER TABLE ONLY "concept_source_reference"
    ADD CONSTRAINT "concept_source_reference_fk_0"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "concept_source_reference"
    ADD CONSTRAINT "concept_source_reference_fk_1"
    FOREIGN KEY("documentId")
    REFERENCES "course_document"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "concept_source_reference"
    ADD CONSTRAINT "concept_source_reference_fk_2"
    FOREIGN KEY("chunkId")
    REFERENCES "document_chunk"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "course" table
--
ALTER TABLE ONLY "course"
    ADD CONSTRAINT "course_fk_0"
    FOREIGN KEY("instructorAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "course_document" table
--
ALTER TABLE ONLY "course_document"
    ADD CONSTRAINT "course_document_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "course_document"
    ADD CONSTRAINT "course_document_fk_1"
    FOREIGN KEY("subjectId")
    REFERENCES "subject"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "course_document"
    ADD CONSTRAINT "course_document_fk_2"
    FOREIGN KEY("uploadedByAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "course_enrollment" table
--
ALTER TABLE ONLY "course_enrollment"
    ADD CONSTRAINT "course_enrollment_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "course_enrollment"
    ADD CONSTRAINT "course_enrollment_fk_1"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "document_chunk" table
--
ALTER TABLE ONLY "document_chunk"
    ADD CONSTRAINT "document_chunk_fk_0"
    FOREIGN KEY("documentId")
    REFERENCES "course_document"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "document_chunk"
    ADD CONSTRAINT "document_chunk_fk_1"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "improvement_snapshot" table
--
ALTER TABLE ONLY "improvement_snapshot"
    ADD CONSTRAINT "improvement_snapshot_fk_0"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "improvement_snapshot"
    ADD CONSTRAINT "improvement_snapshot_fk_1"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "improvement_snapshot"
    ADD CONSTRAINT "improvement_snapshot_fk_2"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "improvement_snapshot"
    ADD CONSTRAINT "improvement_snapshot_fk_3"
    FOREIGN KEY("reassessmentSessionId")
    REFERENCES "reassessment_session"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "improvement_snapshot"
    ADD CONSTRAINT "improvement_snapshot_fk_4"
    FOREIGN KEY("baselineSnapshotId")
    REFERENCES "mastery_snapshot"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "improvement_snapshot"
    ADD CONSTRAINT "improvement_snapshot_fk_5"
    FOREIGN KEY("reassessmentSnapshotId")
    REFERENCES "mastery_snapshot"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "knowledge_gap" table
--
ALTER TABLE ONLY "knowledge_gap"
    ADD CONSTRAINT "knowledge_gap_fk_0"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap"
    ADD CONSTRAINT "knowledge_gap_fk_1"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap"
    ADD CONSTRAINT "knowledge_gap_fk_2"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "knowledge_gap_evidence" table
--
ALTER TABLE ONLY "knowledge_gap_evidence"
    ADD CONSTRAINT "knowledge_gap_evidence_fk_0"
    FOREIGN KEY("knowledgeGapId")
    REFERENCES "knowledge_gap"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap_evidence"
    ADD CONSTRAINT "knowledge_gap_evidence_fk_1"
    FOREIGN KEY("masterySnapshotId")
    REFERENCES "mastery_snapshot"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap_evidence"
    ADD CONSTRAINT "knowledge_gap_evidence_fk_2"
    FOREIGN KEY("relatedAttemptId")
    REFERENCES "assessment_attempt"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap_evidence"
    ADD CONSTRAINT "knowledge_gap_evidence_fk_3"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "knowledge_gap_relationship" table
--
ALTER TABLE ONLY "knowledge_gap_relationship"
    ADD CONSTRAINT "knowledge_gap_relationship_fk_0"
    FOREIGN KEY("knowledgeGapId")
    REFERENCES "knowledge_gap"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap_relationship"
    ADD CONSTRAINT "knowledge_gap_relationship_fk_1"
    FOREIGN KEY("prerequisiteConceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap_relationship"
    ADD CONSTRAINT "knowledge_gap_relationship_fk_2"
    FOREIGN KEY("dependentConceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "knowledge_gap_relationship"
    ADD CONSTRAINT "knowledge_gap_relationship_fk_3"
    FOREIGN KEY("prerequisiteEdgeId")
    REFERENCES "concept_prerequisite"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "learning_activity" table
--
ALTER TABLE ONLY "learning_activity"
    ADD CONSTRAINT "learning_activity_fk_0"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "learning_activity"
    ADD CONSTRAINT "learning_activity_fk_1"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "mastery_evidence_input" table
--
ALTER TABLE ONLY "mastery_evidence_input"
    ADD CONSTRAINT "mastery_evidence_input_fk_0"
    FOREIGN KEY("snapshotId")
    REFERENCES "mastery_snapshot"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "mastery_evidence_input"
    ADD CONSTRAINT "mastery_evidence_input_fk_1"
    FOREIGN KEY("attemptAnswerId")
    REFERENCES "attempt_answer"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "mastery_evidence_input"
    ADD CONSTRAINT "mastery_evidence_input_fk_2"
    FOREIGN KEY("attemptId")
    REFERENCES "assessment_attempt"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "mastery_evidence_input"
    ADD CONSTRAINT "mastery_evidence_input_fk_3"
    FOREIGN KEY("questionId")
    REFERENCES "question"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "mastery_snapshot" table
--
ALTER TABLE ONLY "mastery_snapshot"
    ADD CONSTRAINT "mastery_snapshot_fk_0"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "mastery_snapshot"
    ADD CONSTRAINT "mastery_snapshot_fk_1"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "mastery_snapshot"
    ADD CONSTRAINT "mastery_snapshot_fk_2"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "question" table
--
ALTER TABLE ONLY "question"
    ADD CONSTRAINT "question_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "question"
    ADD CONSTRAINT "question_fk_1"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "question"
    ADD CONSTRAINT "question_fk_2"
    FOREIGN KEY("sourceChunkId")
    REFERENCES "document_chunk"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "question"
    ADD CONSTRAINT "question_fk_3"
    FOREIGN KEY("sourceDocumentId")
    REFERENCES "course_document"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "question_option" table
--
ALTER TABLE ONLY "question_option"
    ADD CONSTRAINT "question_option_fk_0"
    FOREIGN KEY("questionId")
    REFERENCES "question"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "reassessment_concept" table
--
ALTER TABLE ONLY "reassessment_concept"
    ADD CONSTRAINT "reassessment_concept_fk_0"
    FOREIGN KEY("reassessmentSessionId")
    REFERENCES "reassessment_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reassessment_concept"
    ADD CONSTRAINT "reassessment_concept_fk_1"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reassessment_concept"
    ADD CONSTRAINT "reassessment_concept_fk_2"
    FOREIGN KEY("baselineSnapshotId")
    REFERENCES "mastery_snapshot"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reassessment_concept"
    ADD CONSTRAINT "reassessment_concept_fk_3"
    FOREIGN KEY("reassessmentSnapshotId")
    REFERENCES "mastery_snapshot"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "reassessment_session" table
--
ALTER TABLE ONLY "reassessment_session"
    ADD CONSTRAINT "reassessment_session_fk_0"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reassessment_session"
    ADD CONSTRAINT "reassessment_session_fk_1"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reassessment_session"
    ADD CONSTRAINT "reassessment_session_fk_2"
    FOREIGN KEY("recoveryPlanId")
    REFERENCES "recovery_plan"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reassessment_session"
    ADD CONSTRAINT "reassessment_session_fk_3"
    FOREIGN KEY("assessmentId")
    REFERENCES "assessment"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "reassessment_session"
    ADD CONSTRAINT "reassessment_session_fk_4"
    FOREIGN KEY("attemptId")
    REFERENCES "assessment_attempt"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "recovery_activity" table
--
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_0"
    FOREIGN KEY("recoveryPlanId")
    REFERENCES "recovery_plan"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_1"
    FOREIGN KEY("knowledgeGapId")
    REFERENCES "knowledge_gap"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_2"
    FOREIGN KEY("conceptId")
    REFERENCES "concept"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_3"
    FOREIGN KEY("relatedDocumentId")
    REFERENCES "course_document"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_4"
    FOREIGN KEY("relatedDocumentChunkId")
    REFERENCES "document_chunk"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_5"
    FOREIGN KEY("relatedAssessmentId")
    REFERENCES "assessment"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_6"
    FOREIGN KEY("assignedByTeacherAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity"
    ADD CONSTRAINT "recovery_activity_fk_7"
    FOREIGN KEY("carriedFromActivityId")
    REFERENCES "recovery_activity"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "recovery_activity_evidence" table
--
ALTER TABLE ONLY "recovery_activity_evidence"
    ADD CONSTRAINT "recovery_activity_evidence_fk_0"
    FOREIGN KEY("recoveryActivityId")
    REFERENCES "recovery_activity"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity_evidence"
    ADD CONSTRAINT "recovery_activity_evidence_fk_1"
    FOREIGN KEY("relatedDocumentId")
    REFERENCES "course_document"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity_evidence"
    ADD CONSTRAINT "recovery_activity_evidence_fk_2"
    FOREIGN KEY("relatedDocumentChunkId")
    REFERENCES "document_chunk"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity_evidence"
    ADD CONSTRAINT "recovery_activity_evidence_fk_3"
    FOREIGN KEY("relatedAssessmentId")
    REFERENCES "assessment"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_activity_evidence"
    ADD CONSTRAINT "recovery_activity_evidence_fk_4"
    FOREIGN KEY("relatedAttemptId")
    REFERENCES "assessment_attempt"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "recovery_plan" table
--
ALTER TABLE ONLY "recovery_plan"
    ADD CONSTRAINT "recovery_plan_fk_0"
    FOREIGN KEY("studentAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recovery_plan"
    ADD CONSTRAINT "recovery_plan_fk_1"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "student_profile" table
--
ALTER TABLE ONLY "student_profile"
    ADD CONSTRAINT "student_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "subject" table
--
ALTER TABLE ONLY "subject"
    ADD CONSTRAINT "subject_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_otp_login_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_1"
    FOREIGN KEY("completeChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219215955304-add-teacher-invites-and-audit-log', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219215955304-add-teacher-invites-and-audit-log', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
