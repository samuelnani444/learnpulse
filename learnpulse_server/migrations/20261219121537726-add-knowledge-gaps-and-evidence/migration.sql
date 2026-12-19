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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219121537726-add-knowledge-gaps-and-evidence', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219121537726-add-knowledge-gaps-and-evidence', "timestamp" = now();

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
