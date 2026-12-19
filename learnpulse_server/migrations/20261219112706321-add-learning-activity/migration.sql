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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219112706321-add-learning-activity', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219112706321-add-learning-activity', "timestamp" = now();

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
