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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219123104934-add-reassessments-and-improvement', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219123104934-add-reassessments-and-improvement', "timestamp" = now();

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
