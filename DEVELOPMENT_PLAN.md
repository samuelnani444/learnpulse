# LearnPulse — Development Plan

> **Approach:** Vertical, security-first slices built on Serverpod `4.2.0` + PostgreSQL + Flutter Web.  
> **Rule:** Never edit generated files (`learnpulse_server/lib/src/generated/`, `learnpulse_client/`). Always evolve schema via `.spy.yaml` models + Serverpod migrations.

---

## Milestone Overview

```mermaid
flowchart LR
  P0["Phase 0\nBaseline, SDK & Security"] --> P1["Phase 1\nDomain Schema & RBAC"]
  P1 --> P2["Phase 2\nCourses & Enrollments"]
  P2 --> P3["Phase 3\nSecure PDF Pipeline"]
  P3 --> P4["Phase 4\nGemini Gateway (Backend)"]
  P4 --> P5["Phase 5\nAssessments & Mastery Engine"]
  P5 --> P6["Phase 6\nRecovery Plan Engine"]
  P6 --> P7["Phase 7\nStudent & Teacher Dashboards"]
  P7 --> P8["Phase 8\nHardening, QA & Release"]
```

---

## Phase 0 — Environment Alignment, SDK Fixes & Security Baseline
**Goal:** Make CI, Docker, and local web auth compatible with Flutter `3.50.3` / Dart `3.14.3` and lock down web authentication defaults before writing feature code.

- **Key tasks:**
  1. Verify local SDK installation (`flutter --version`, `dart --version`, `serverpod --version`) and resolve `PATH` / toolchain access.
  2. Update `learnpulse_server/Dockerfile` from `dart:3.12.2` to a Dart `3.14.x` image matching `pubspec.lock` (`>=3.14.0 <4.0.0`).
  3. Update `.github/workflows/{analyze,format,tests,deploy}.yml` from `flutter-version: '3.44.4'` to `'3.50.3'`, and add Flutter package analysis, formatting, and test jobs.
  4. Enable HttpOnly cookie auth (`authCookie` + `allowedOrigins`) across `development.yaml`, `staging.yaml`, and `production.yaml`; enable `client.cookieAuth = true` in `learnpulse_flutter/lib/client.dart`.
  5. Configure explicit `futureCall` blocks and verify `maxRequestSize` stays capped for RPC endpoints.
  6. Add placeholder key documentation for `geminiApiKey` in deployment docs (never commit real keys in `passwords.yaml`).
  7. Clean up template leftovers: dispose `_textEditingController` in `greetings_screen.dart` (or retire the screen once real UI starts), remove unused `root.dart`/`built_with_serverpod_page.dart`, update `web/index.html` and `web/manifest.json` branding.
  8. Verify `flutter_secure_storage: 10.3.4` and `google_fonts: 8.2.1` compile cleanly on Flutter Web `3.50.3`.
- **Exit criteria:** `dart analyze`, `flutter analyze`, `dart test`, `flutter test`, and `serverpod run flutter_build` pass cleanly; auth cookie round-trips work on localhost.

---

## Phase 1 — Core Identity, RBAC & Audit Foundation
**Goal:** Activate authentication end-to-end and enforce server-side roles (`student`, `teacher`, `admin`).

- **Deliverables:**
  - `.spy.yaml` models: `AppRole` enum, `AppUser`, `TeacherInvite`, `AuditLog` + migration.
  - Scope constants & authorization helper library (`requireAuthenticatedUser`, `requireRole`, `requireCourseTeacher`, `requireCourseMember`).
  - `ProfileEndpoint`: read own profile/role, complete onboarding (always assigns `student` unless consuming a valid single-use `teacher_invite` token), admin-only role management endpoint.
  - `AuditService` for append-only logging of security-sensitive events.
  - Wire `SignInScreen` into `learnpulse_flutter/lib/main.dart` with role-aware post-login routing shell.
  - Decide whether auth uses OTP-only, password-only, or hybrid (`EmailOtpIdpBaseEndpoint` vs `EmailIdpBaseEndpoint`).
- **Exit criteria:** Unauthenticated calls rejected; students cannot escalate to `teacher`/`admin`; `withServerpod` tests cover full RBAC denial matrix.

---

## Phase 2 — Courses, Enrollments & Concept Graph
**Goal:** Establish multi-tenant academic boundaries so every subsequent feature enforces strict ownership/enrollment checks.

- **Deliverables:**
  - `.spy.yaml` models: `Course`, `CourseEnrollment`, `CourseInviteCode`, `Concept`, `ConceptPrerequisite` + migration.
  - `CourseEndpoint`: teacher CRUD on owned courses, invite code generation/rotation, student join by code, roster listing (teacher/admin only).
  - `ConceptEndpoint`: CRUD concepts, manage prerequisite edges with deterministic DAG cycle detection (reject cycles), read concept graph for enrolled students.
- **Exit criteria:** Cross-course and cross-student isolation tests pass; cyclic prerequisite graphs are deterministically rejected.

---

## Phase 3 — Secure PDF Upload & Extraction Pipeline
**Goal:** Let authorized teachers (and optionally quota-limited students for private study sets) upload PDFs securely without touching RPC payload limits or exposing storage paths.

- **Deliverables:**
  - `.spy.yaml` models: `Document`, `DocumentStatus` enum, `DocumentChunk` + migration.
  - `DocumentEndpoint`: `requestDocumentUpload`, `finalizeDocumentUpload`, `listDocuments`, `getDocumentDownloadUrl` (short-lived signed URL), `deleteDocument`.
  - `PdfValidationService`: magic-byte `%PDF-` check, size/page/text limits, encryption rejection, SHA-256 verification.
  - `PdfExtractionService`: safe server-side text extraction with page preservation, control-character normalization, timeout/resource limits, and temp-file cleanup.
  - `PdfIngestionFutureCall`: orchestrates async download → validate → extract → chunk → persist status.
  - Optional hook interface for antivirus scanning in production.
- **Exit criteria:** Malformed/oversized/non-PDF files are rejected cleanly and quarantined; no client-supplied storage paths accepted; end-to-end extraction integration test passes with fixture PDFs.

---

## Phase 4 — Backend-Only Gemini API Gateway
**Goal:** Introduce AI capabilities behind strict backend abstractions, quotas, schema validation, and PII stripping.

- **Deliverables:**
  - `.spy.yaml` models: `ConceptDraft`, `QuestionDraft`, `AiJob`, `AiUsageLedger` + migration.
  - `LlmService` interface + `GeminiHttpService` (server-only `geminiApiKey` from `passwords.yaml`/env, `x-goog-api-key` header, timeouts, retry/backoff, circuit breaker) + `FakeLlmService` for tests.
  - Strict JSON schema validators & prompt-injection delimiters for:
    1. Concept & objective draft extraction from `DocumentChunk`s (with page citation validation).
    2. Grounded practice question draft generation.
    3. Anonymized misconception hints.
    4. Recovery plan narrative enrichment.
  - Teacher review workflow endpoints: approve/edit/reject `ConceptDraft` and `QuestionDraft` before publishing.
  - Daily quota enforcement via `ai_usage_ledger`.
- **Exit criteria:** Zero Gemini secrets or SDKs in Flutter/client; invalid/hallucinated LLM JSON fails safely without corrupting DB; tests run offline via `FakeLlmService`; PII redaction test verifies no student names/emails enter prompts.

---

## Phase 5 — Assessments, Server Grading & Deterministic Mastery Engine
**Goal:** Capture immutable learning evidence and calculate reproducible mastery scores exclusively on the server.

- **Deliverables:**
  - `.spy.yaml` models: `Assessment`, `Question`, `QuestionOption`, `Attempt`, `AttemptItem`, `MasterySnapshot`, `MasteryHistoryEvent` + migration.
  - Pure Dart `MasteryEngine` (`formulaVersion: 'v1.0.0'`) implementing weighted scoring, difficulty/type weights, exponential recency decay, confidence score, mastery band classification, and trend delta.
  - Student-safe DTOs that never expose `isCorrect` or grading rubrics before submission.
  - `AssessmentEndpoint`: teacher publish/edit (versioned/immutable once attempted), student start attempt, submit answers (raw selections only), server-side grading, atomic persistence inside DB transaction, mastery recomputation.
  - `MasteryEndpoint`: student reads own mastery snapshots/history; teacher reads enrolled course roster mastery; admin audit trigger for deterministic replay verification.
- **Exit criteria:** Comprehensive unit tests prove determinism, replay idempotency, boundary thresholds, and decay math; integration tests prove tampered client requests cannot influence scores.

---

## Phase 6 — Personalized Learning Recovery Plans
**Goal:** Convert weak mastery signals and prerequisite gaps into actionable, teacher-reviewable recovery plans.

- **Deliverables:**
  - `.spy.yaml` models: `RecoveryPlan`, `RecoveryTask`, `RecoveryTaskStatus`, `RecoveryPlanStatus` + migration.
  - Deterministic `RecoveryPlannerService`: prerequisite topological ordering, priority scoring, daily study-budget allocation, source PDF page citation linking.
  - Async `RecoveryEnrichmentFutureCall`: enriches plans via `LlmService` using anonymized concept context; graceful fallback to deterministic templates if Gemini is down or quota-capped.
  - `RecoveryPlanEndpoint`: student reads own active plan and completes linked tasks/checks; teacher views class recovery plans, pins/edits/overrides tasks, adds notes.
  - Closed-loop trigger: completing a recovery check recalculates mastery and updates plan progress.
- **Exit criteria:** Plans generate deterministically with Gemini disabled; prerequisite ordering tests pass; teacher overrides persist across refreshes.

---

## Phase 7 — Student & Teacher Dashboards (Flutter Web)
**Goal:** Deliver polished, responsive, accessible web dashboards consuming only generated `learnpulse_client` RPCs.

- **Design system & shell:**
  - Responsive layout (desktop, tablet, mobile browser), accessible light/dark theme, mastery-band badges with icon + label (not color-only).
- **Student dashboard:**
  - Course overview, overall readiness & trend indicators.
  - Concept mastery matrix / heatmap with confidence badges and drill-down history.
  - Interactive quiz/practice runner with post-submit server explanations & optional AI hint.
  - Active recovery plan timeline with cited PDF sections and task progress.
- **Teacher dashboard:**
  - Course selector, class mastery distribution, at-risk student alerts.
  - Concept-level bottleneck heatmap (where the cohort struggles most).
  - PDF upload panel with live extraction progress + concept/question draft review queue.
  - Student drill-down & recovery plan override/annotation tools.
  - Course invite code & enrollment management.
- **Exit criteria:** Widget tests + Flutter driver end-to-end smoke tests cover sign-in, student assessment → mastery → recovery loop, and teacher upload → review → cohort analytics loop; zero console errors in Flutter Web build.

---

## Phase 8 — Security Hardening, Performance & Production Readiness
**Goal:** Validate security, reliability, and deployment hygiene prior to launch.

- **Key tasks:**
  1. Swap `DatabaseCloudStorage` fallback in staging/production for managed S3/GCS/R2 bucket with strict private ACLs.
  2. Configure real SMTP/Serverpod Cloud email delivery, production domain hosts, TLS, `authCookie.secure: true`, and strict `allowedOrigins`.
  3. Add structured JSON logging, alerts on `FutureCall` failures / Gemini 429/5xx spikes / auth failure bursts, and verify `/livez`, `/readyz`, `/startupz`.
  4. Review DB indexes and query plans (`EXPLAIN ANALYZE`) for class dashboards and mastery history endpoints.
  5. Run full security audit: RBAC penetration matrix, IDOR checks on every endpoint, PDF fuzz/bomb tests, prompt-injection tests, secret scanning (verify zero keys in client bundle `build/web/`).
  6. Document backup/restore, migration rollback strategy, data retention/deletion runbooks, and update `AGENTS.md` with project-specific LearnPulse info.
- **Exit criteria:** Production readiness checklist 100% green; `build/web` verified free of API keys; staging deployment passes smoke and RBAC verification.


---

## Backend Progress Snapshot (2026-12-19)

Backend Milestones **3.1–3.12** are implemented on `backend-development` (uncommitted) using Serverpod `4.2.0`, PostgreSQL (11 migrations total through `20261219123104934-add-reassessments-and-improvement`), and a single backend-only Gemini client (`GeminiHttpService`).

- **Verified locally:** Serverpod code generation, migration SQL inspection, `dart format` (`228 files, 0 changed`), `dart test test/unit` (`+67: All tests passed!`), `dart analyze --fatal-infos` on `learnpulse_server` and `learnpulse_client`, `flutter analyze` on `learnpulse_flutter`, `requireLogin` endpoint audit, and generated-client secret/field scan.
- **Not executable locally:** `withServerpod` integration tests (Windows Application Control blocks embedded PostgreSQL `initdb.exe`; Docker is not installed). Run `dart test test/integration` in Linux CI (`.github/workflows/tests.yml`).
- **Outstanding deployment prerequisites:** Real staging/production domains, TLS, email delivery, managed private S3/GCS storage, `SERVERPOD_PASSWORD_geminiApiKey`, and frontend integration from `frontend-development`.
