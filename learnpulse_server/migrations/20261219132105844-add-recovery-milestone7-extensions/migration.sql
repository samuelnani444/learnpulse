BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "recovery_activity" ADD COLUMN "isPinned" boolean NOT NULL DEFAULT false;
ALTER TABLE "recovery_activity" ADD COLUMN "isTeacherAssigned" boolean NOT NULL DEFAULT false;
ALTER TABLE "recovery_activity" ADD COLUMN "assignedByTeacherAuthUserId" uuid;
ALTER TABLE "recovery_activity" ADD COLUMN "carriedFromActivityId" uuid;
ALTER TABLE "recovery_activity" ADD COLUMN "teacherNote" text;
ALTER TABLE "recovery_activity" ADD COLUMN "teacherNoteUpdatedAt" timestamp without time zone;
ALTER TABLE "recovery_activity" ADD COLUMN "preservationKey" text;
CREATE INDEX "recovery_activity_plan_pinned_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "isPinned");
CREATE UNIQUE INDEX "recovery_activity_plan_preservation_unique_idx" ON "recovery_activity" USING btree ("recoveryPlanId", "preservationKey");
--
-- ACTION ALTER TABLE
--
ALTER TABLE "recovery_plan" ADD COLUMN "teacherNote" text;
ALTER TABLE "recovery_plan" ADD COLUMN "teacherNoteUpdatedAt" timestamp without time zone;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "student_profile" ADD COLUMN "dailyStudyBudgetMinutes" bigint NOT NULL DEFAULT 60;
--
-- ACTION CREATE FOREIGN KEY
--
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
-- MIGRATION VERSION FOR learnpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('learnpulse', '20261219132105844-add-recovery-milestone7-extensions', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219132105844-add-recovery-milestone7-extensions', "timestamp" = now();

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
