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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219113450914-add-course-documents-and-chunks', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219113450914-add-course-documents-and-chunks', "timestamp" = now();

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
