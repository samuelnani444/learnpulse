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
-- ACTION CREATE TABLE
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
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "recovery_activity_plan_order_unique_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "activityOrder");
CREATE INDEX "recovery_activity_plan_status_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "status");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "startedAt" timestamp without time zone,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "recovery_plan_student_course_status_idx" ON "recovery_plan" USING btree ("studentAuthUserId", "courseId", "status");
CREATE INDEX "recovery_plan_student_course_fp_idx" ON "recovery_plan" USING btree ("studentAuthUserId", "courseId", "diagnosisFingerprint");

--
-- ACTION CREATE FOREIGN KEY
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

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219122345854-add-recovery-plans-and-activities', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219122345854-add-recovery-plans-and-activities', "timestamp" = now();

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
