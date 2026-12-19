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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219120316430-add-mastery-snapshots-and-evidence', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219120316430-add-mastery-snapshots-and-evidence', "timestamp" = now();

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
