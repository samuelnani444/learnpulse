# LearnPulse — Implementation Checklist

Use this living checklist to track progress across phases. Do **not** skip security or verification checkboxes.

---

## Phase 0 — Baseline, SDK Compatibility & Security Defaults
- [ ] Confirm Flutter `3.50.3`, Dart `3.14.3`, and Serverpod `4.2.0` CLI are accessible on `PATH`
- [ ] Update `learnpulse_server/Dockerfile` base image and workspace SDK constraint from `3.12.2` to `3.14.x`
- [ ] Update `.github/workflows/analyze.yml`, `format.yml`, `tests.yml`, and `deploy.yml` to `flutter-version: '3.50.3'`
- [ ] Add Flutter analyze, format, and test jobs to GitHub Actions CI
- [ ] Enable `authCookie` and `allowedOrigins` in `development.yaml`, `staging.yaml`, and `production.yaml`
- [ ] Enable `client.cookieAuth = true` in `learnpulse_flutter/lib/client.dart`
- [ ] Configure explicit `futureCall` concurrency/scan settings in YAML configs
- [ ] Document `geminiApiKey` secret injection (`passwords.yaml` locally, `SERVERPOD_PASSWORD_geminiApiKey` in CI/prod) — confirm gitignored
- [ ] Rotate/parameterize any non-local DB passwords (never reuse template passwords from `docker-compose.yaml` / `tasks.json` in staging/prod)
- [ ] Update `web/index.html`, `web/manifest.json`, and `main.dart` branding for LearnPulse
- [ ] Remove unused `lib/src/web/routes/root.dart` and `built_with_serverpod_page.dart` (or confirm intentional use)
- [ ] Dispose `_textEditingController` in `greetings_screen.dart` (or replace screen)
- [ ] Verify `flutter_secure_storage: 10.3.4` and `google_fonts: 8.2.1` on Flutter Web `3.50.3`
- [ ] Confirm `serverpod run flutter_build` succeeds with zero errors

## Phase 1 — Authentication, RBAC & Audit Logging
- [ ] Finalize auth method choice (OTP-only vs password-only vs hybrid)
- [ ] Define `AppRole` enum (`student`, `teacher`, `admin`), `AppUser`, `TeacherInvite`, `AuditLog` `.spy.yaml` models
- [ ] Create and apply migration via Serverpod MCP (`create_migration`, `apply_migrations`)
- [ ] Implement server-side scope/role guard helpers (default-deny)
- [ ] Implement `ProfileEndpoint` (safe onboarding defaulting to `student`, invite-gated teacher elevation, admin role management)
- [ ] Implement append-only `AuditService`
- [ ] Wire `SignInScreen` into `learnpulse_flutter/lib/main.dart` with authenticated shell and sign-out flow
- [ ] Retire or secure `GreetingEndpoint` (`requireLogin => true` or remove example endpoint)
- [ ] Write `withServerpod` tests for unauthenticated rejection and role-escalation prevention

## Phase 2 — Courses, Enrollments & Concept Graph
- [ ] Define `Course`, `CourseEnrollment`, `CourseInviteCode`, `Concept`, `ConceptPrerequisite` `.spy.yaml` models
- [ ] Create and apply migration via Serverpod MCP
- [ ] Implement `CourseEndpoint` (teacher CRUD, invite code join, roster access control)
- [ ] Implement `ConceptEndpoint` with deterministic DAG cycle detection
- [ ] Write unit tests for cycle detection and integration tests for cross-course/cross-student isolation

## Phase 3 — Secure PDF Upload & Extraction Pipeline
- [ ] Define `Document`, `DocumentStatus`, `DocumentChunk` `.spy.yaml` models
- [ ] Create and apply migration via Serverpod MCP
- [ ] Implement `requestDocumentUpload` (auth + RBAC + size/MIME/ext + quota + server-derived private path)
- [ ] Implement `finalizeDocumentUpload` (`verifyUpload` + enqueue `PdfIngestionFutureCall`)
- [ ] Implement `getDocumentDownloadUrl` using short-lived `temporaryDownloadUrl` after authorization
- [ ] Implement `PdfValidationService` (`%PDF-` magic header, SHA-256, max bytes, max pages, encryption rejection)
- [ ] Implement `PdfExtractionService` (sandboxed/bounded extraction, wall-clock timeout, memory cap, control-char stripping, temp cleanup)
- [ ] Implement `PdfIngestionFutureCall` with structured failure states & safe error codes
- [ ] Add optional virus-scan hook interface for production deployment
- [ ] Write tests for invalid MIME, spoofed extension, oversized file, encrypted/corrupt PDF, path traversal attempts, and unauthorized download

## Phase 4 — Backend-Only Gemini API Gateway
- [ ] Confirm zero Gemini keys, URLs, or SDK dependencies exist in `learnpulse_flutter/` and `learnpulse_client/`
- [ ] Define `ConceptDraft`, `QuestionDraft`, `AiJob`, `AiUsageLedger` `.spy.yaml` models
- [ ] Create and apply migration via Serverpod MCP
- [ ] Implement `LlmService` interface, `GeminiHttpService` (`x-goog-api-key` header, timeouts, retry/backoff, circuit breaker), and `FakeLlmService`
- [ ] Add strict JSON schema validators for every Gemini task output
- [ ] Add prompt-injection delimiters treating PDF text strictly as untrusted data
- [ ] Enforce PII stripping (no names, emails, or user IDs sent to Gemini)
- [ ] Enforce per-user / per-course daily quotas via `ai_usage_ledger`
- [ ] Implement teacher draft review endpoints (approve / edit / reject)
- [ ] Write tests for malformed LLM JSON, quota exhaustion, timeout fallback, and PII redaction

## Phase 5 — Assessments, Server Grading & Deterministic Mastery Engine
- [ ] Define `Assessment`, `Question`, `QuestionOption`, `Attempt`, `AttemptItem`, `MasterySnapshot`, `MasteryHistoryEvent` `.spy.yaml` models
- [ ] Create and apply migration via Serverpod MCP
- [ ] Implement pure Dart `MasteryEngine` (`formulaVersion: 'v1.0.0'`) with weighted scoring, recency decay, confidence score, band thresholds, and trend delta
- [ ] Ensure student-facing DTOs strip `isCorrect`, answer keys, and rubrics before submission
- [ ] Implement `AssessmentEndpoint` (transactional server-side grading, immutable `AttemptItem` records, automatic mastery recalculation)
- [ ] Implement `MasteryEndpoint` (own-data filter for students; course-roster filter for teachers; admin replay check)
- [ ] Verify no endpoint accepts mastery scores or `isCorrect` flags from the client
- [ ] Write unit tests for mastery determinism, edge cases, decay math, and replay idempotency
- [ ] Write `withServerpod` tests for answer-key secrecy and tampered-submission rejection

## Phase 6 — Personalized Learning Recovery Plans
- [ ] Define `RecoveryPlan`, `RecoveryTask`, `RecoveryPlanStatus`, `RecoveryTaskStatus` `.spy.yaml` models
- [ ] Create and apply migration via Serverpod MCP
- [ ] Implement deterministic `RecoveryPlannerService` (prerequisite topological sort, priority formula, study budget, PDF citations)
- [ ] Implement async `RecoveryEnrichmentFutureCall` with deterministic fallback when Gemini is unavailable
- [ ] Implement `RecoveryPlanEndpoint` (student view/progress, teacher view/override/notes)
- [ ] Hook assessment completion → mastery recompute → recovery plan progress refresh
- [ ] Write tests for prerequisite ordering, Gemini-down fallback, and teacher override preservation

## Phase 7 — Student & Teacher Dashboards (Flutter Web)
- [ ] Implement responsive shell, design tokens, light/dark themes, and accessible mastery-band badges
- [ ] Build onboarding & invite-code course join UI
- [ ] Build Student Dashboard (readiness summary, concept mastery heatmap, history drill-down, active recovery plan)
- [ ] Build Quiz / Practice Runner (server-graded results, misconception hint request)
- [ ] Build Teacher Dashboard (cohort mastery matrix, at-risk alerts, bottleneck heatmap)
- [ ] Build Course & PDF Management UI (direct `FileUploader` progress, extraction status, draft approval queue, invite codes)
- [ ] Build Student Drill-Down & Recovery Plan Override UI for teachers
- [ ] Add Flutter widget tests and driver smoke tests (`get_flutter_app_dtd` + `flutter_driver`)
- [ ] Verify zero console/network errors in Flutter Web release build

## Phase 8 — Hardening, Verification & Release
- [ ] Configure managed S3/GCS/R2 private storage for staging and production
- [ ] Replace `examplepod.com` placeholders in `staging.yaml` / `production.yaml` and enable `authCookie.secure: true`
- [ ] Configure production email provider (Serverpod Cloud email or SMTP)
- [ ] Enable structured JSON logging and alert monitoring (auth failures, FutureCall failures, Gemini 429/5xx)
- [ ] Inspect indexes and query plans on mastery/cohort endpoints
- [ ] Verify `learnpulse_server/web/app` bundle contains zero secrets or backend-only strings
- [ ] Run full verification checklist:
  - [ ] `dart analyze` (server, client, flutter)
  - [ ] `dart format --set-exit-if-changed` (server, flutter)
  - [ ] Pending migrations applied cleanly
  - [ ] `dart test` (server) & `flutter test` (frontend)
  - [ ] `tail_server_logs` & `tail_flutter_logs` reviewed with zero errors
- [ ] Update `AGENTS.md` with LearnPulse-specific project documentation (per template rule)


---

## Backend Implementation Status Summary (Milestones 3.1–3.12)

> **Status date:** 2026-12-19 · **Branch:** `backend-development` (uncommitted)
> **Note:** Checkboxes above remain intact as the full-stack release checklist. Below reflects actual backend verification status.

| Milestone | Scope | Implemented | Unit Tests | Static Analysis | Integration Tests (PG) |
|---|---|---|---|---|---|
| Phase 0 | SDK alignment, cookie auth, `GreetingEndpoint`, CI | Yes | Yes | Pass | Pending Linux CI (`initdb.exe` blocked) |
| 3.1 | Roles (`student`/`teacher`/`admin`), `AppUser`, `StudentProfile`, onboarding | Yes | Yes | Pass | Pending Linux CI |
| 3.2 | Courses, subjects, open enrollments, course catalog | Yes | Yes | Pass | Pending Linux CI |
| 3.3 | Student dashboard & learning progress APIs (`student_dashboard_contracts.md`) | Yes | Yes | Pass | Pending Linux CI |
| 3.4 | Private PDF upload, validation, pure-Dart extraction, `PdfIngestionFutureCall` | Yes | Yes | Pass | Pending Linux CI |
| 3.5 | Gemini backend gateway (`LlmService`/`GeminiHttpService`), `PromptGuard`, concept DAG | Yes | Yes | Pass | Pending Linux CI |
| 3.6 | Diagnostic/practice assessments, grounded question generation, safe student DTOs | Yes | Yes | Pass | Pending Linux CI |
| 3.7 | Deterministic `MasteryCalculationEngine` (`1.0.0`), snapshots & evidence audit | Yes | Yes | Pass | Pending Linux CI |
| 3.8 | Deterministic `KnowledgeGapDiagnosisEngine` (`1.0.0`), DAG traversal, explanations | Yes | Yes | Pass | Pending Linux CI |
| 3.9 | Deterministic `RecoveryPlanningEngine` (`1.0.0`), AI guidance fallback, evidence | Yes | Yes | Pass | Pending Linux CI |
| 3.10 | Fresh-question reassessment (`1.0.0`) & deterministic `ImprovementAnalyticsEngine` (`1.0.0`) | Yes | Yes | Pass | Pending Linux CI |
| 3.11 | Teacher dashboard, course/concept/student/assessment/recovery/improvement analytics | Yes | Yes | Pass | Pending Linux CI |
| 3.12 | Security audit (`requireLogin`, secret scan), formatting (`228 files / 0 changed`), CI client analyze | Yes | `+67` pass | Pass | Pending Linux CI |

**Remaining non-backend / deployment prerequisites:**
- Execute `dart test test/integration` (11 integration test files) in Linux CI or an approved PostgreSQL environment.
- Execute `flutter test` and `flutter build web` outside Windows Application Control restrictions (`flutter_tester.exe`, `font-subset.exe`).
- Configure real `staging.yaml` / `production.yaml` domains, TLS, Serverpod Cloud email delivery, managed private object storage, and `SERVERPOD_PASSWORD_geminiApiKey`.
- Merge and wire Flutter UI updates from `frontend-development` (preserving `kIsWeb`-guarded `client.cookieAuth = true`).
