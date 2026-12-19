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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "course"
    ADD CONSTRAINT "course_fk_0"
    FOREIGN KEY("instructorAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "subject"
    ADD CONSTRAINT "subject_fk_0"
    FOREIGN KEY("courseId")
    REFERENCES "course"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219111842793-add-courses-subjects-enrollments', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219111842793-add-courses-subjects-enrollments', "timestamp" = now();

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
