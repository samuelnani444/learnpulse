# LearnPulse — System Architecture

> **Status:** Backend Milestones 3.1–3.12 implemented on `backend-development` (integration tests pending Linux CI; production domains/secrets/storage pending deployment).
> **Project Stack:** Serverpod `4.2.0` · PostgreSQL · Flutter Web (target: Flutter `3.50.3` / Dart `3.14.3`) · Gemini API (backend-only).

---

## 1. Existing Repository Audit

### 1.1 Monorepo / Dart Pub Workspace Layout

The repository is a Dart Pub workspace rooted at [pubspec.yaml](pubspec.yaml) containing three packages:

| Package | Path | Role | Key Entry Points |
|---|---|---|---|
| `learnpulse_server` | `learnpulse_server/` | Serverpod `4.2.0` backend, ORM, auth services, web server (Relic), cloud storage, migrations, integration tests | `bin/main.dart`, `lib/server.dart`, `lib/src/auth/`, `lib/src/greetings/` |
| `learnpulse_client` | `learnpulse_client/` | **Auto-generated** RPC client & protocol DTOs (never edit manually) | `lib/learnpulse_client.dart`, `lib/src/protocol/client.dart`, `lib/src/protocol/protocol.dart` |
| `learnpulse` | `learnpulse_flutter/` | Flutter frontend (multi-platform scaffold; primary target: Flutter Web) | `lib/main.dart`, `lib/driver.dart`, `lib/client.dart`, `lib/screens/` |

**Generated artifacts (must never be edited manually):**
- `learnpulse_server/lib/src/generated/**` (`endpoints.dart`, `protocol.dart`, `protocol.yaml`, `serverpod.dart`, generated model classes)
- `learnpulse_client/**` (rewritten by Serverpod code generation)
- `learnpulse_server/test/integration/test_tools/serverpod_test_tools.dart`
- `learnpulse_server/migrations/migration_registry.txt` (and non-SQL files inside migration folders)

**Tooling & Antigravity configuration:**
- `AGENTS.md` defines the Serverpod runner/MCP workflow (`create_migration`, `apply_migrations`, `hot_restart`, `tail_server_logs`, `tail_flutter_logs`, `get_flutter_app_dtd`, etc.).
- `.agents/plugins/serverpod-local/mcp_config.json` wires `serverpod mcp-server --server-dir learnpulse_server` and `dart mcp-server`.
- `.agents/skills/serverpod-*` provides Serverpod 4.x reference skills.
- `.vscode/launch.json` and `.vscode/tasks.json` configure full-stack attach debugging via `serverpod start`.
- `learnpulse_server/pubspec.yaml` declares `flutter_apps.learnpulse` with `target: lib/driver.dart` (`enableFlutterDriverExtension(enableTextEntryEmulation: false)`).
- `.gitignore` excludes `.agents/`, `.claude/`, `.gemini/`, `.cursor/`, `.mcp.json`, `.vscode/mcp.json`, and `learnpulse_server/config/passwords.yaml`.

### 1.2 Existing Authentication Configuration

- **Packages:** `serverpod_auth_idp_server: 4.2.0`, `serverpod_auth_idp_client: 4.2.0`, `serverpod_auth_idp_flutter: 4.2.0` (with transitive `serverpod_auth_core_*` `4.2.0`).
- **Server wiring (`learnpulse_server/lib/server.dart`):**
  - Token manager: `JwtConfigFromPasswords()` (reads `jwtHmacSha512PrivateKey` and `jwtRefreshTokenHashPepper` from `config/passwords.yaml`).
  - Identity provider: `ServerpodCloudEmailIdpConfig(appDisplayName: 'learnpulse')` (logs codes to console in dev; Serverpod Cloud email in staging/production).
- **Exposed auth endpoints (`protocol.yaml`):**
  - `emailIdp` (`EmailIdpEndpoint extends EmailOtpIdpBaseEndpoint`): `startOtpLogin`, `verifyOtpLoginCode`, `finishOtpLogin`, `finishOtpRegistration`, `login`, `startRegistration`, `verifyRegistrationCode`, `finishRegistration`, `startPasswordReset`, `verifyPasswordResetCode`, `finishPasswordReset`, `hasAccount`.
  - `jwtRefresh` (`JwtRefreshEndpoint extends RefreshJwtTokensEndpoint`): `refreshAccessToken`.
- **Database tables already migrated** (`migrations/20261219075817428/definition.sql`):
  - `serverpod_auth_core_user` (UUID v7 `id`, `scopeNames` json, `blocked`), `serverpod_auth_core_profile`, `serverpod_auth_core_profile_image`, `serverpod_auth_core_session`, `serverpod_auth_core_jwt_refresh_token`.
  - `serverpod_auth_idp_email_account`, `email_account_request`, `email_account_otp_login_request`, `email_account_password_reset_request`, `secret_challenge`, `rate_limited_request_attempt`, plus unused social/passkey tables installed by the IDP module.
- **Current gaps:**
  - `learnpulse_flutter/lib/main.dart` renders `GreetingsScreen` directly; `SignInScreen` is commented out.
  - `GreetingEndpoint` has no `requireLogin` or `requiredScopes`.
  - `authCookie` and `allowedOrigins` are commented out in `development.yaml`, `staging.yaml`, and `production.yaml`, and `client.cookieAuth` is not enabled in `learnpulse_flutter/lib/client.dart`. **Without HttpOnly cookie auth, JWT tokens on Flutter Web reside in JS-readable storage.**
  - No application role model (`student`, `teacher`, `admin`) or scope assignment flow exists yet.

### 1.3 Existing Database, Storage & Web Configuration

- **PostgreSQL:**
  - `config/development.yaml`: `localhost:8090`, db `learnpulse`, user `postgres`, **embedded PostgreSQL** via `dataPath: .serverpod/development/pgdata`.
  - `config/test.yaml`: port `0`, db `learnpulse_test`, user `postgres`, **embedded PostgreSQL** via `dataPath: .serverpod/test/pgdata`.
  - `docker-compose.yaml`: defines `ghcr.io/serverpod/postgres:16` on ports `8090` (dev) and `9090` (test).
  - `config/staging.yaml` & `config/production.yaml`: placeholder `examplepod.com` hosts, db name `serverpod`, `requireSsl: true`.
- **Cloud Storage (`lib/server.dart`):**
  - Registers `private` and `public` storages using `ServerpodCloudProvider` with fallback to `DatabaseCloudStorage('private')` / `DatabaseCloudStorage('public')`.
  - Initial migration includes `serverpod_cloud_storage`, `serverpod_cloud_storage_direct_upload` (default `maxFileSize: 10485760` / 10 MB), and `serverpod_cloud_storage_direct_download`.
- **Request limits & FutureCalls:**
  - `maxRequestSize: 524288` (512 KB) in dev/staging/prod configs — appropriate for RPC payloads; PDFs must use the direct cloud storage upload flow.
  - `futureCall` config blocks are commented out (explicitly configure concurrency and scan interval for async PDF/AI jobs).
- **Web Server (Relic):**
  - Serves `/web` (`StaticRoute.withCacheBusting`), `/assets/assets/config.json` (`AppConfigRoute`), and `/` (`FlutterRoute` if `web/app` exists, else `web/pages/build_flutter_app.html`).
  - `lib/src/web/routes/root.dart` and `widgets/built_with_serverpod_page.dart` are unused template leftovers.

### 1.4 Dependencies & SDK Compatibility (Flutter `3.50.3` / Dart `3.14.3`)

| Layer | Declared Constraint | Resolved (`pubspec.lock`) | Target (`3.50.3` / `3.14.3`) | Status |
|---|---|---|---|---|
| Dart SDK (root, server, client, flutter) | `^3.12.2` | `>=3.14.0 <4.0.0` | Dart `3.14.3` | Compatible |
| Flutter SDK (`learnpulse_flutter`) | `^3.44.4` | `>=3.47.0 <4.0.0` | Flutter `3.50.3` | Compatible |
| Serverpod packages (all `4.2.0`) | `4.2.0` | `4.2.0` | — | Locked & aligned |
| `postgres` | transitive | `3.7.2` | — | Compatible |
| `http` | transitive | `1.7.0` | — | Compatible |
| `flutter_secure_storage` | override `^10.0.0` | `10.3.4` | Verify on Flutter Web `3.50.3` | Watch |
| `google_fonts` | `^8.1.0` | `8.2.1` | Verify font loading / CSP | Watch |
| `learnpulse_server/Dockerfile` | **`FROM dart:3.12.2`** | lock requires `>=3.14.0` | Dart `3.14.3` | **Mismatch — blocks Docker build** |
| `.github/workflows/*.yml` (4 workflows) | **`flutter-version: '3.44.4'`** | lock requires `>=3.47.0` | Flutter `3.50.3` | **Mismatch — blocks CI** |

**Additional compatibility & environment notes:**
- `learnpulse_flutter/lib/main.dart`, `greetings_screen.dart`, and `sign_in_screen.dart` all carry `// ignore: deprecated_member_use` on `import 'package:flutter/material.dart';` with a comment noting Serverpod's Flutter packages still build on `package:flutter/material.dart`.
- `.dart_tool/package_config.json` resolves the Flutter SDK at `C:/Users/shyam/develop/flutter`. That directory is outside the default sandbox and not on `PATH` inside the sandbox, so live `flutter analyze` / `dart test` verification must be executed in an environment with access to that SDK.
- No application domain models, endpoints, Gemini client, PDF extractor, or mastery engine exist yet — only the `Greeting` example.
- `learnpulse_flutter/test/widget_test.dart` is completely commented out; CI workflows only analyze/format/test `learnpulse_server`, not `learnpulse_flutter`.

### 1.5 Known Issues & Risks in the Existing Scaffold

1. **Docker SDK mismatch:** `learnpulse_server/Dockerfile` pins `dart:3.12.2` while `pubspec.lock` requires `>=3.14.0 <4.0.0`.
2. **CI SDK mismatch:** All four `.github/workflows/*.yml` files pin `flutter-version: '3.44.4'` while `pubspec.lock` requires Flutter `>=3.47.0 <4.0.0`.
3. **Web auth token storage:** `authCookie` + `allowedOrigins` are commented out, leaving Flutter Web JWTs in JS-readable storage instead of HttpOnly cookies.
4. **Hardcoded dev/test DB passwords in repo:** `docker-compose.yaml`, `.vscode/tasks.json`, and `.github/workflows/tests.yml` contain template DB passwords (acceptable only for throwaway local/CI containers; never reuse in staging/production).
5. **Unauthenticated example endpoint & disabled sign-in UI:** `GreetingEndpoint` lacks `requireLogin` and `SignInScreen` is commented out.
6. **Flutter CI blind spot:** No `flutter analyze`, `dart format`, or `flutter test` steps in GitHub Actions.
7. **Placeholder production config & branding:** `staging.yaml` / `production.yaml` reference `examplepod.com`; `web/index.html`, `web/manifest.json`, and `main.dart` retain template titles/colors.
8. **Minor leak / dead code:** `_textEditingController` is not disposed in `greetings_screen.dart`; `root.dart` / `built_with_serverpod_page.dart` are unused.

---

## 2. Target Architecture for LearnPulse

### 2.1 High-Level Component Diagram

```mermaid
flowchart LR
  subgraph Client["Flutter Web (learnpulse_flutter)"]
    UI_Auth["Auth & Role Onboarding UI"]
    UI_Stu["Student Dashboard"]
    UI_Tch["Teacher Dashboard"]
    RPC["learnpulse_client (Generated RPC)"]
  end

  subgraph Server["Serverpod 4.2.0 Backend (learnpulse_server)"]
    Web["Relic Web Server\n(/, /assets/config.json)"]
    Auth["Auth & RBAC Layer\n(Email IDP, JWT/HttpOnly Cookie, Scopes)"]
    EP["Domain Endpoints\n(Profile, Courses, Documents,\nAssessments, Mastery, Recovery, Analytics)"]
    Jobs["FutureCall Workers\n(PDF Extraction & AI Pipelines)"]
    PDF["Secure PDF Extraction Service\n(Validation + Parser + Sanitizer)"]
    Mastery["Deterministic Mastery Engine\n(Pure Dart, Versioned Formula)"]
    Gemini["Gemini Gateway Service\n(Server-Only API Key, Schema Validator)"]
    Audit["Audit & Rate-Limit Service"]
  end

  subgraph Data["Persistence & External Services"]
    PG[("PostgreSQL 16\n(Migrations Managed)")]
    Store[("Private Cloud Storage\n(DB dev / S3 or GCS prod)")]
    LLM["Google Gemini API\n(HTTPS, backend-only)"]
  end

  UI_Auth --> RPC
  UI_Stu --> RPC
  UI_Tch --> RPC
  RPC -->|"HTTPS + HttpOnly Cookie"| Auth
  Auth --> EP
  EP --> Audit
  EP --> PG
  EP --> Mastery
  EP --> Store
  EP --> Jobs
  Jobs --> Store
  Jobs --> PDF
  PDF --> PG
  Jobs --> Gemini
  Gemini -->|"Server-only Key"| LLM
  Mastery --> PG
  Web --> Client
```

### 2.2 Architectural Principles

1. **Zero secrets in the client:** Gemini API keys, storage credentials, and signing peppers exist exclusively in `learnpulse_server/config/passwords.yaml` (local) and `SERVERPOD_PASSWORD_*` / secret-manager environment variables (CI/staging/production).
2. **Server-authoritative scoring & mastery:** The frontend only submits raw learner responses (`selectedOptionId`, `answerText`, `durationMs`, etc.) and requests views. Correctness grading, weighted mastery updates, risk tiers, and recovery plan prioritization are computed exclusively on the server by deterministic, versioned Dart services.
3. **Hybrid AI boundary:** Gemini is used **only** for structured content understanding, concept extraction drafts, question generation drafts, misconception hints, and narrative recovery guidance. All outputs pass strict JSON schema validation, bounds checking, and provenance tagging (`aiGenerated`, `modelName`, `promptVersion`, `reviewedByTeacherAt`). Gemini **never** writes directly to mastery scores or authorization records.
4. **Role-based & relationship-based authorization (RBAC + ownership):** Every endpoint enforces `requireLogin => true`, endpoint/method `requiredScopes`, and explicit row-level ownership/enrollment checks inside the database query layer.
5. **Asynchronous heavy workloads:** PDF extraction and Gemini calls execute inside Serverpod `FutureCall` background workers so RPC calls stay fast, bounded, and retryable.
6. **Migration-only schema evolution:** Every table change goes through Serverpod `.spy.yaml` models + generated migrations (`create_migration` / `apply_migrations` MCP tools). No ad-hoc DDL in production.

---

## 3. Security & Authorization Model

### 3.1 Authentication & Web Session Security

- Keep `serverpod_auth_idp_server` (`EmailOtpIdpBaseEndpoint` or `EmailIdpBaseEndpoint` if password-only is preferred) with `JwtConfigFromPasswords()`.
- **Enable HttpOnly Cookie Auth for Flutter Web:**
  - Configure `authCookie` (`secure: true` in staging/production; `secure: false` only for `http://localhost`; `sameSite: lax` or `strict`) and `allowedOrigins` in all environment YAML files.
  - Enable `client.cookieAuth = true` in `learnpulse_flutter/lib/client.dart`.
- Enforce rate limiting on login, OTP, PDF upload, quiz submission, and Gemini-backed endpoints.
- Support explicit account suspension (`AuthUser.blocked`) checked automatically by Serverpod auth.

### 3.2 Roles, Scopes & Authorization Matrix

Map application roles to Serverpod `Scope` values stored on `AuthUser.scopeNames` **and** mirrored in a `user_profile_ext` / `app_user` table (server-controlled; never writable by self-registration endpoints).

| Scope | Persona | Provisioning Rule |
|---|---|---|
| `student` | Learner | Default assigned server-side upon onboarding (never trusts client-requested role) |
| `teacher` | Instructor / Faculty | Assigned only by `admin` or via verified teacher invite token |
| `admin` | Institution / System Admin | Bootstrapped via CLI/env seed or existing `admin` |

**Default-deny access matrix:**

| Resource / Action | `student` | `teacher` | `admin` |
|---|---|---|---|
| Own profile & preferences | Read / limited update | Read / limited update | Read / manage |
| Courses & enrollments | Read enrolled; join via valid invite code | CRUD own courses; manage enrollments | Read / manage all |
| Source PDF upload & extraction trigger | Only if permitted for personal study docs (quota-limited, private) | Upload to own courses; review extracted concepts | Manage all |
| Concept taxonomy & prerequisite graph | Read for enrolled courses | CRUD for own courses; approve AI drafts | Read / manage all |
| Assessments & answer keys | Read published questions **without** `correctAnswer`/rubric; submit own attempts | CRUD & publish for own courses; view class submissions | Audit |
| Mastery snapshots & attempt history | Read **own** only | Read for students **enrolled in own courses** | Audit (policy-gated) |
| Recovery plans | Read & mark tasks completed on **own** plan (re-verified server-side) | Read, override, annotate, approve for **own course students** | Audit |
| Gemini proxy endpoints | **No raw prompt endpoint.** Only task-specific endpoints (e.g., explain missed concept) with quotas | Only task-specific endpoints (e.g., draft questions from uploaded doc) with quotas | Configure/monitor quotas |
| Audit logs & role assignment | Denied | Denied | Read / manage |

### 3.3 Student Data Protection

- **Data minimization:** Collect only required educational fields; avoid storing unnecessary sensitive PII in prompts sent to Gemini.
- **Zero-PII Gemini prompts:** Never send student names, emails, user IDs, or institution identifiers to the Gemini API. Reference anonymized topic/concept slugs and mastery band summaries only.
- **Private storage isolation:** All uploaded PDFs reside in `private` cloud storage under server-derived paths: `courses/{courseId}/docs/{documentId}.pdf` or `users/{authUserId}/docs/{documentId}.pdf`. Never accept client-supplied paths or `storageId`. Access uses short-lived `temporaryDownloadUrl` after authorization checks.
- **Cross-student isolation:** All student-scoped queries explicitly filter by `authUserId == sessionUserId` (or verify teacher owns `courseId` and student has active enrollment in `courseId`). Never return raw IDs or aggregate counts small enough to re-identify individuals in public views.
- **Tamper-proof audit logging:** Record sensitive actions (role change, document upload/delete, mastery recalculation, teacher plan override, answer-key view, failed authorization attempts) in an append-only `audit_log` table.
- **Retention & deletion:** Support course/user data export and cascading or soft-deleted anonymization workflows for institutional compliance (FERPA/GDPR-aligned design).

---

## 4. Secure PDF Extraction Pipeline

PDFs are untrusted user input. Raw bytes **never** traverse normal RPC endpoints (`maxRequestSize` stays `524288` bytes).

```mermaid
sequenceDiagram
  actor User as Teacher / Authorized User
  participant Web as Flutter Web
  participant EP as DocumentEndpoint
  participant Store as Private Cloud Storage
  participant Worker as PdfIngestionFutureCall
  participant Ext as Safe PDF Extractor
  participant Gem as Gemini Gateway
  participant DB as PostgreSQL

  User->>Web: Select PDF file
  Web->>EP: requestDocumentUpload(courseId, fileName, byteSize, sha256)
  EP->>EP: Auth + RBAC + size/MIME/extension + quota check
  EP->>DB: Create Document row (status: pending_upload)
  EP->>Store: createUploadDescription(private, serverDerivedPath)
  EP-->>Web: documentId + uploadDescription
  Web->>Store: Upload PDF bytes via FileUploader
  Web->>EP: finalizeDocumentUpload(documentId)
  EP->>Store: verifyUpload(private, serverDerivedPath)
  EP->>DB: Update status: uploaded, enqueue FutureCall
  Worker->>Store: retrieveFile(private, serverDerivedPath)
  Worker->>Ext: Validate magic bytes (%PDF-), page cap, timeout, extract text
  Ext-->>Worker: Normalized text chunks + page metadata (or quarantine error)
  Worker->>DB: Persist DocumentChunk rows (status: extracted)
  Worker->>Gem: Extract candidate concepts/objectives (strict JSON schema)
  Gem-->>Worker: Validated draft concepts + citations (page numbers)
  Worker->>DB: Save ConceptDraft rows (status: awaiting_review)
```

**Security controls on PDF extraction:**
1. **Upload gate:** Enforce server-derived path, `.pdf` extension, `application/pdf` content type, hard file size cap (e.g., 10 MB matching `serverpod_cloud_storage_direct_upload` default), and per-user/course quota.
2. **Binary validation:** Verify `%PDF-` magic header, SHA-256 integrity, reject encrypted/password-protected PDFs unless explicitly supported, and cap page count (e.g., 100 pages) and extracted text size to prevent zip/object bombs.
3. **Isolation & DoS bounds:** Run extraction via a vetted server-side library or isolated non-privileged subprocess with strict wall-clock timeout (e.g., 30s), memory limit, disabled JavaScript/embedded file execution, and no network access. Store temporary files (if needed) in a unique temp dir and always clean up in `finally`.
4. **Prompt-injection defense:** Treat extracted PDF text as **untrusted data**. Strip control characters, delimit chunks explicitly in Gemini prompts (e.g., structured XML/JSON data blocks with system instructions stating content inside blocks cannot override instructions), and validate every Gemini response against a strict schema + page-citation check.
5. **Human-in-the-loop publishing:** Extracted concepts/questions land as `draft` until a teacher reviews/approves them (or explicitly marks auto-publish on personal study sets where allowed).
6. **Observability & malware readiness:** Track lifecycle states (`pending_upload` → `uploaded` → `validating` → `extracted` → `indexing` → `awaiting_review` → `ready` / `failed`), persist failure codes without leaking stack traces, and reserve an optional hook for virus scanning (e.g., ClamAV) before extraction in production.

---

## 5. Gemini API Backend-Only Integration

### 5.1 Configuration & Secret Management

- Add key `geminiApiKey` under `development`, `staging`, `production` (and optionally a mock/fake adapter in `test`) in `learnpulse_server/config/passwords.yaml` (which is gitignored) and inject via `SERVERPOD_PASSWORD_geminiApiKey` in CI/production.
- **Never** add `google_generative_ai` or any Gemini SDK/key to `learnpulse_flutter` or `learnpulse_client`.
- **Never** log request headers, API keys, or full raw student prompts/responses in `sessionLogs`.

### 5.2 Backend Gateway Design (`GeminiGatewayService`)

- Define an abstract Dart interface `LlmService` with:
  - `extractConcepts(List<DocumentChunk> chunks)` → validated `List<ConceptDraftInput>`
  - `generatePracticeQuestions(Concept concept, List<DocumentChunk> grounding, DifficultyBand band, int count)` → validated `List<QuestionDraftInput>`
  - `generateRecoveryNarrative(RecoveryPlanContext anonymizedContext)` → validated `RecoveryNarrativeOutput`
  - `explainMisconception(Concept concept, Question question, String misconceptionSummary)` → validated `HintOutput`
- **Production implementation:** `GeminiHttpService` using `package:http` (already in `pubspec.lock`) calling the Gemini REST API with `x-goog-api-key` header (never query param to avoid URL logging), explicit timeouts, bounded retries with exponential backoff on `429`/`5xx`, and circuit breaker behavior.
- **Test implementation:** `FakeLlmService` for deterministic unit and `withServerpod` integration tests (zero external network calls).
- **Guardrails:**
  - Enforce structured JSON output (`responseMimeType: application/json` + JSON schema) and validate types/ranges/enum values strictly in Dart before persistence.
  - Token budgeting & chunk truncation to prevent runaway API spend.
  - Per-user and per-course daily quota tracked in PostgreSQL (`ai_usage_ledger`).
  - Record `modelName`, `promptVersion`, `inputTokens`, `outputTokens`, `latencyMs`, `status`, and `purpose` (no PII) for cost control and auditability.
  - Graceful degradation: when Gemini is unavailable or quota-exhausted, deterministic mastery scores and rule-based recovery task lists still function completely.

---

## 6. Deterministic Mastery Engine

### 6.1 Core Guarantees

- **Pure, side-effect-free Dart module** in `learnpulse_server/lib/src/mastery/mastery_engine.dart`.
- **Never trusts client-supplied scores, correctness flags, timestamps, or weights.**
- **Versioned formula (`formulaVersion`, e.g. `'v1.0.0'`):** every persisted `mastery_snapshot` records the exact algorithm version and input summary so historical scores remain explainable and reproducible.
- **Idempotent & replayable:** given the same ordered list of immutable `attempt_item` rows for `(studentAuthUserId, conceptId)`, recomputation always yields the identical floating-point mastery score (rounded consistently, e.g., 4 decimal places).

### 6.2 Reference Formula (`v1.0.0`)

For each student-concept pair with ordered graded item observations $i = 1, \dots, n$:

1. **Item raw score $s_i \in [0, 1]$:** server-graded binary (`0.0` or `1.0`) or rubric-normalized partial credit (`earnedPoints / maxPoints`), adjusted by a bounded hint penalty if hints were unlocked (e.g., $\max(0.0, s_i - 0.1 \times h_i)$ capped by policy).
2. **Difficulty & assessment weight $w_i$:** product of item difficulty factor (`easy: 0.85`, `medium: 1.0`, `hard: 1.25`) and assessment type weight (`practice: 0.7`, `quiz: 1.0`, `exam: 1.5`).
3. **Exponential recency decay $d_i$:** using server-recorded `submittedAt` timestamp relative to `asOf`:
   $$d_i = \exp\!\left(-\frac{\ln(2) \cdot \Delta t_i}{H}\right)$$
   where half-life $H = 30\text{ days}$ (configurable per course policy).
4. **Weighted mastery estimate $M \in [0, 100]$:**
   $$M = 100 \cdot \frac{\sum_{i=1}^{n} s_i \cdot w_i \cdot d_i}{\sum_{i=1}^{n} w_i \cdot d_i}$$
   with a conservative Bayesian prior smoothing option for low sample counts (or explicit `confidence` score so early guesses do not falsely signal mastery):
   $$\text{confidence} = 1 - \exp\!\left(-\frac{\sum_{i=1}^{n} w_i}{K}\right)$$
   with $K = 4.0$ effective observations.
5. **Mastery Band & Risk Classification (deterministic thresholds):**
   - `unassessed`: $n = 0$
   - `critical`: $M < 40$ (or prerequisite blocked)
   - `developing`: $40 \le M < 65$
   - `proficient`: $65 \le M < 85$
   - `mastered`: $M \ge 85$ **and** $\text{confidence} \ge 0.6$
6. **Trend delta:** comparison of current `masteryScore` against the prior snapshot or 14-day window (`improving`, `stable`, `declining`).

All parameters (`halfLifeDays`, `weights`, `thresholds`, `K`) live in an immutable server config object keyed by `formulaVersion`.

---

## 7. Personalized Learning Recovery Plans

Recovery plans combine **deterministic prioritization** with **AI-assisted instructional scaffolding**:

1. **Deterministic Gap & Prerequisite Engine (always runs first):**
   - Reads the student's latest `mastery_snapshot` rows for the course plus the directed acyclic `concept_prerequisite` graph.
   - Identifies weak concepts (`critical` or `developing`, or `declining` trend).
   - Topologically sorts gaps so **root prerequisite deficits come before dependent topics** (e.g., fix "Fractions" before "Rational Equations").
   - Assigns deterministic priority score (severity × prerequisite fan-out × upcoming assessment weight × recency).
   - Allocates ordered `recovery_task` items (review source page citations, targeted misconception exercise, low-stakes mastery check) respecting the student's configured daily study budget.
2. **Gemini Enrichment (optional/async via `FutureCall`):**
   - Sends only anonymized concept titles, mastery bands, prerequisite order, and teacher-approved source excerpts to `GeminiGatewayService`.
   - Generates student-friendly rationale, study tips, and mini-checklist wording validated against a strict JSON schema.
   - If Gemini fails, plan remains fully usable with deterministic template descriptions.
3. **Lifecycle & Closed Loop:**
   - States: `draft` → `active` → `completed` / `superseded`.
   - Teachers can inspect, reorder, add notes, or pin/override tasks (`overriddenByTeacherId`).
   - Completing a recovery mastery check produces new server-graded `attempt_item` rows → triggers deterministic mastery recalculation → refreshes plan progress automatically.

---

## 8. Proposed PostgreSQL Data Model (Summary)

All tables use UUID v7 or bigserial PKs per Serverpod `4.2.0` conventions, `createdAt`/`updatedAt` timestamps, explicit foreign keys, and targeted indexes. (Exact `.spy.yaml` files will be created in implementation Phase 1.)

| Domain | Tables | Key Relationships & Security Notes |
|---|---|---|
| Identity & Access | `app_user` (1:1 `serverpod_auth_core_user`), `teacher_invite`, `audit_log` | `role` (`student`/`teacher`/`admin`) synced with Serverpod scopes; `audit_log` append-only |
| Academic Structure | `course`, `course_enrollment`, `course_invite_code` | Teacher owns `course`; unique `(courseId, studentAuthUserId)` on enrollment |
| Content & PDFs | `document`, `document_chunk`, `concept`, `concept_prerequisite`, `concept_draft` | `document.storagePath` private & server-derived; DAG check prevents cycles in prerequisites |
| Assessments | `assessment`, `question`, `question_option`, `attempt`, `attempt_item` | Answer keys stored on `question`/`question_option` and stripped from student DTOs; `attempt_item` immutable once submitted |
| Mastery & Recovery | `mastery_snapshot`, `mastery_history_event`, `recovery_plan`, `recovery_task` | Every snapshot stores `formulaVersion`, `rawScore`, `confidence`, `band`, `computedAt` |
| AI Governance | `ai_job`, `ai_usage_ledger` | Tracks status, prompt version, token counts, cost guardrails — zero raw PII |

---

## 9. Frontend Architecture (Flutter Web)

### 9.1 Package & Folder Structure (`learnpulse_flutter/lib/`)

```text
lib/
  main.dart                 # App bootstrap, theme, router, auth listener
  driver.dart               # Dev-only Flutter driver entrypoint (existing)
  client.dart               # Serverpod client + cookieAuth = true (existing, update)
  core/
    auth/                   # AuthState controller, RoleGuard, SignIn wrapper
    routing/                # URL-friendly navigation (student vs teacher routes)
    theme/                  # Design system, responsive layout breakpoints
    errors/                 # Safe user-facing error mapping (no raw stack traces)
  features/
    onboarding/             # Profile completion, join course by invite code
    student_dashboard/      # Mastery heatmap, weak concepts, active recovery plan
    assessments/            # Quiz runner, immediate server-graded feedback, hints
    recovery_plan/          # Step-by-step tasks, source citations, progress tracking
    teacher_dashboard/      # Class mastery matrix, at-risk alerts, intervention queue
    course_management/      # Course CRUD, enrollments, PDF upload + draft review
  shared/widgets/           # Responsive shell, charts, status chips, empty/error states
```

### 9.2 Frontend Security & UX Rules

- **No role enforcement purely in UI:** Route guards improve UX, but backend endpoints remain the sole authorization boundary.
- **No answer keys or grading logic in Dart client:** Student DTOs omit `isCorrect`, `answerKey`, and grading weights before submission.
- **No Gemini SDK, prompts, or API keys anywhere in `learnpulse_flutter` or `learnpulse_client`.**
- **Responsive web-first layout:** Support desktop (`>=1200px`), tablet (`>=768px`), and mobile browser widths, clean keyboard navigation, and accessible color contrast for mastery bands (never color-only indicators — pair with labels/icons).
- **Direct upload streaming:** Use Serverpod `FileUploader` with upload progress and cancellation; never base64-encode large PDFs inside RPC calls.
- **Production web serving:** Build Flutter Web via `serverpod run flutter_build` into `learnpulse_server/web/app` and serve behind HTTPS with `enableWasmHeaders` toggled only when building with `--wasm`.

---

## 10. Observability, Testing & Deployment Strategy

- **Logging:** Use `session.log(...)` with structured references; redact PII, tokens, API keys, and PDF bodies. Configure JSON logs in staging/production.
- **Health checks:** Use Serverpod built-in `/livez`, `/readyz`, `/startupz` probes; monitor PostgreSQL connectivity, cloud storage health, and `FutureCall` backlog.
- **Testing pyramid:**
  - Pure Dart unit tests: `MasteryEngine`, prerequisite DAG & cycle detection, recovery prioritization, PDF validator, JSON schema validators for Gemini outputs.
  - Serverpod integration tests (`withServerpod` on embedded PostgreSQL — no Docker): auth/RBAC denial matrix, cross-student isolation, upload/finalize flow, deterministic mastery replay, `FakeLlmService` pipelines, audit logging.
  - Flutter widget & driver tests: sign-in flow, role routing, quiz submission, student & teacher dashboard rendering.
- **Deployment:** Default target is **Serverpod Cloud** (or Docker + managed PostgreSQL + S3/GCS). Update `Dockerfile` to Dart `>=3.14.0` and CI workflows to Flutter `3.50.3` before production CI/CD.
