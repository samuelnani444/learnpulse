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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "question_option"
    ADD CONSTRAINT "question_option_fk_0"
    FOREIGN KEY("questionId")
    REFERENCES "question"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219115942257-add-assessments-questions-attempts', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219115942257-add-assessments-questions-attempts', "timestamp" = now();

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
