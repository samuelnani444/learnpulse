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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219113932103-add-concepts-prereqs-and-ai-jobs', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219113932103-add-concepts-prereqs-and-ai-jobs', "timestamp" = now();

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
