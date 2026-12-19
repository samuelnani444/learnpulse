import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_route.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/materials/data/repositories/mock_materials_repository.dart';
import 'package:learnpulse/features/materials/data/repositories/serverpod_materials_repository.dart';
import 'package:learnpulse/features/materials/domain/models/extracted_content.dart';
import 'package:learnpulse/features/materials/domain/models/material_document.dart';
import 'package:learnpulse/features/materials/domain/models/materials_error.dart';
import 'package:learnpulse/features/materials/domain/models/picked_pdf_file.dart';
import 'package:learnpulse/features/materials/domain/repositories/materials_repository.dart';
import 'package:learnpulse/features/materials/presentation/controllers/student_materials_controller.dart';
import 'package:learnpulse/features/materials/presentation/controllers/teacher_materials_controller.dart';
import 'package:learnpulse/features/materials/presentation/screens/student_materials_screen.dart';
import 'package:learnpulse/features/materials/presentation/screens/teacher_materials_screen.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;
import 'package:learnpulse_client/learnpulse_client.dart'
    as client_dto
    show MasteryBand;
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import 'helpers/fake_auth_gateway.dart';

class _FakeMaterialsClient extends Client {
  _FakeMaterialsClient() : super('http://localhost:8080/');

  final List<({String endpoint, String method, Map<String, dynamic> args})>
  calls = [];
  final Map<String, Future<dynamic> Function(Map<String, dynamic> args)>
  handlers = {};

  int countCalls(String endpoint, String method) =>
      calls.where((c) => c.endpoint == endpoint && c.method == method).length;

  @override
  Future<T> callServerEndpoint<T>(
    String endpoint,
    String method,
    Map<String, dynamic> args, {
    bool authenticated = true,
  }) async {
    calls.add((endpoint: endpoint, method: method, args: args));
    final key = '$endpoint.$method';
    final handler = handlers[key];
    if (handler == null) {
      throw UnimplementedError('No fake handler registered for $key');
    }
    return (await handler(args)) as T;
  }
}

class _SwitchableMaterialsAuthGateway extends FakeAuthGateway {
  _SwitchableMaterialsAuthGateway();

  String activeUserKey = 'teacher-a';
  String activeAuthUserId = '01944c9b-2c45-7000-8000-0000000000a1';

  void configureUser({
    required String userKey,
    required String authUserId,
    required AppRole role,
  }) {
    activeUserKey = userKey;
    activeAuthUserId = authUserId;
    verifiedRole = role;
    onboardingComplete = true;
  }

  @override
  Future<AuthSuccess> finishOtpLogin({required String otpLoginToken}) async {
    return (await super.finishOtpLogin(otpLoginToken: otpLoginToken)).copyWith(
      token: 'jwt-$activeUserKey',
      refreshToken: 'refresh-$activeUserKey',
      authUserId: UuidValue.fromString(activeAuthUserId),
    );
  }
}

Uint8List _validPdfBytes([String body = 'LearnPulse sample']) =>
    Uint8List.fromList(utf8.encode('%PDF-1.4\n$body\n'));

class _ConfigurableMaterialsRepository implements MaterialsRepository {
  _ConfigurableMaterialsRepository({this.shouldFail = false})
    : _delegate = MockMaterialsRepository(
        stageDelay: const Duration(milliseconds: 1),
      );

  bool shouldFail;
  bool returnEmpty = false;
  Completer<void>? pendingLoad;
  final MockMaterialsRepository _delegate;

  @override
  Future<TeacherMaterialsOverview> getTeacherMaterials({
    String? courseId,
    String? subject,
    DocumentProcessingStage? stage,
    String? query,
  }) async {
    if (pendingLoad != null && !pendingLoad!.isCompleted) {
      await pendingLoad!.future;
    }
    if (shouldFail) {
      throw StateError('Simulated teacher materials load failure');
    }
    if (returnEmpty) {
      return const TeacherMaterialsOverview(
        documents: [],
        courses: [
          MaterialCourseOption(
            courseId: 'cs-204',
            code: 'CS 204',
            title: 'Data Structures & Algorithms',
            subject: 'Computer Science',
          ),
        ],
        metrics: MaterialsOverviewMetrics(
          totalDocuments: 0,
          processedDocuments: 0,
          processingDocuments: 0,
          reviewRequiredDocuments: 0,
        ),
        isDevelopmentFixture: true,
        notice: 'Empty development fixture state.',
      );
    }
    return _delegate.getTeacherMaterials(
      courseId: courseId,
      subject: subject,
      stage: stage,
      query: query,
    );
  }

  @override
  Future<MaterialDocument> getDocumentDetail(String documentId) =>
      _delegate.getDocumentDetail(documentId);

  @override
  Stream<MaterialDocument> uploadAndProcessPdf({
    required PickedPdfFile file,
    required MaterialCourseOption course,
    String? subjectId,
    bool simulateUploadFailure = false,
  }) => _delegate.uploadAndProcessPdf(
    file: file,
    course: course,
    subjectId: subjectId,
    simulateUploadFailure: simulateUploadFailure,
  );

  @override
  Future<AiExtractionJobSummary> triggerConceptExtraction(String documentId) =>
      _delegate.triggerConceptExtraction(documentId);

  @override
  Future<DocumentDownloadLink> getDocumentDownloadUrl(String documentId) =>
      _delegate.getDocumentDownloadUrl(documentId);

  @override
  Stream<MaterialDocument> retryProcessing(String documentId) =>
      _delegate.retryProcessing(documentId);

  @override
  Future<void> deleteDocument(String documentId) =>
      _delegate.deleteDocument(documentId);

  @override
  Future<DocumentReviewBundle> getExtractedContentForReview(
    String documentId,
  ) => _delegate.getExtractedContentForReview(documentId);

  @override
  Future<DocumentReviewBundle> saveConceptReview({
    required String documentId,
    required List<ConceptDraftItem> updatedDrafts,
  }) => _delegate.saveConceptReview(
    documentId: documentId,
    updatedDrafts: updatedDrafts,
  );

  @override
  Future<StudentMaterialsOverview> getStudentMaterials({
    String? courseId,
    String? query,
  }) async {
    if (shouldFail) {
      throw StateError('Simulated student materials load failure');
    }
    if (returnEmpty) {
      return const StudentMaterialsOverview(
        materials: [],
        courses: [],
        isDevelopmentFixture: true,
        notice: 'Empty student fixture.',
      );
    }
    return _delegate.getStudentMaterials(courseId: courseId, query: query);
  }
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('PdfValidator', () {
    test(
      'rejects non-pdf extension, empty buffer, oversized, bad header, and duplicate',
      () {
        const targetCourseId = 'cs-204';
        final existing = [
          MaterialDocument(
            documentId: 'doc-1',
            fileName: 'Lecture1.pdf',
            fileType: 'PDF',
            byteSize: _validPdfBytes().length,
            courseId: targetCourseId,
            courseCode: 'CS 204',
            courseTitle: 'Data Structures & Algorithms',
            subject: 'Computer Science',
            uploadedAt: DateTime(2026),
            processingStage: DocumentProcessingStage.extractionCompleted,
            extractionStatus: DocumentExtractionStatus.reviewedApproved,
            isSimulatedLocal: true,
          ),
        ];

        expect(
          PdfValidator.validate(
            PickedPdfFile(fileName: 'notes.docx', bytes: _validPdfBytes()),
            targetCourseId: targetCourseId,
          ).isValid,
          isFalse,
        );

        expect(
          PdfValidator.validate(
            PickedPdfFile(fileName: 'empty.pdf', bytes: Uint8List(0)),
            targetCourseId: targetCourseId,
          ).isValid,
          isFalse,
        );

        final oversized = Uint8List(PdfValidator.maxBytes + 1);
        oversized.setRange(0, 5, utf8.encode('%PDF-'));
        expect(
          PdfValidator.validate(
            PickedPdfFile(fileName: 'huge.pdf', bytes: oversized),
            targetCourseId: targetCourseId,
          ).isValid,
          isFalse,
        );

        expect(
          PdfValidator.validate(
            PickedPdfFile(
              fileName: 'fake.pdf',
              bytes: Uint8List.fromList(utf8.encode('NOT_A_PDF')),
            ),
            targetCourseId: targetCourseId,
          ).isValid,
          isFalse,
        );

        expect(
          PdfValidator.validate(
            PickedPdfFile(fileName: 'Lecture1.pdf', bytes: _validPdfBytes()),
            targetCourseId: targetCourseId,
            existingDocuments: existing,
          ).isValid,
          isFalse,
        );

        expect(
          PdfValidator.validate(
            PickedPdfFile(fileName: 'Lecture2.pdf', bytes: _validPdfBytes()),
            targetCourseId: targetCourseId,
            existingDocuments: existing,
          ).isValid,
          isTrue,
        );
      },
    );
  });

  group('MockMaterialsRepository & ServerpodMaterialsRepository', () {
    test(
      'uploadAndProcessPdf emits all 8 stages and supports failure + retry',
      () async {
        final repo = MockMaterialsRepository(
          stageDelay: const Duration(milliseconds: 1),
        );
        final overview = await repo.getTeacherMaterials();
        final course = overview.courses.first;

        final successStages = <DocumentProcessingStage>[];
        await for (final snapshot in repo.uploadAndProcessPdf(
          file: PickedPdfFile(
            fileName: 'Unit_Testing_Guide.pdf',
            bytes: _validPdfBytes('unit testing'),
          ),
          course: course,
        )) {
          successStages.add(snapshot.processingStage);
        }
        expect(
          successStages.toSet().toList(),
          DocumentProcessingStage.pipelineOrder,
        );

        final failedSnapshots = await repo
            .uploadAndProcessPdf(
              file: PickedPdfFile(
                fileName: 'Broken_Upload.pdf',
                bytes: _validPdfBytes('broken'),
              ),
              course: course,
              simulateUploadFailure: true,
            )
            .toList();
        expect(
          failedSnapshots.last.processingStage,
          DocumentProcessingStage.failed,
        );

        final retrySnapshots = await repo
            .retryProcessing(failedSnapshots.last.documentId)
            .toList();
        expect(
          retrySnapshots.last.processingStage,
          DocumentProcessingStage.reviewRequired,
        );
      },
    );

    test(
      'ServerpodMaterialsRepository integrates SHA-256 upload, finalization, bounded status polling, duplicate-safe AI extraction, concept review, and signed downloads',
      () async {
        final fakeClient = _FakeMaterialsClient();
        final now = DateTime.utc(2026, 12, 19, 16);
        const courseId = '11111111-1111-4111-8111-111111111101';
        const subjectId = '22222222-2222-4222-8222-222222222101';
        const docId = '33333333-3333-4333-8333-333333333101';
        const conceptAId = '44444444-4444-4444-8444-444444444101';
        const conceptBId = '44444444-4444-4444-8444-444444444102';
        const prereqId = '44444444-4444-4444-8444-444444444100';

        final uploadedBytesList = <Uint8List>[];
        final pdfBytes = _validPdfBytes(
          'Dynamic Programming & Memoization%%EOF',
        );
        final expectedHash = sha256.convert(pdfBytes).toString().toLowerCase();

        var docStatusPollCount = 0;
        var currentConcepts = [
          ConceptDto(
            conceptId: conceptAId,
            courseId: courseId,
            title: 'Dynamic Programming',
            slug: 'dynamic-programming',
            description:
                'Optimal substructure and overlapping subproblem memoization.',
            difficulty: DifficultyLevel.medium,
            status: ConceptStatus.draft,
            sourceReferences: [
              ConceptSourceRefDto(
                documentId: docId,
                documentFileName: 'DP_Lecture.pdf',
                pageNumber: 3,
                excerpt:
                    'A problem exhibits optimal substructure when an optimal solution contains optimal subsolutions.',
              ),
            ],
            createdAt: now,
            updatedAt: now,
          ),
          ConceptDto(
            conceptId: conceptBId,
            courseId: courseId,
            title: 'Tabulation',
            slug: 'tabulation',
            description: 'Bottom-up iterative table population strategy.',
            difficulty: DifficultyLevel.easy,
            status: ConceptStatus.approved,
            sourceReferences: [
              ConceptSourceRefDto(
                documentId: docId,
                documentFileName: 'DP_Lecture.pdf',
                pageNumber: 5,
                excerpt:
                    'Bottom-up tabulation avoids recursion stack overhead.',
              ),
            ],
            createdAt: now,
            updatedAt: now,
          ),
          ConceptDto(
            conceptId: prereqId,
            courseId: courseId,
            title: 'Recursion Trees',
            slug: 'recursion-trees',
            description: 'Analyzing recursive call branching and subproblems.',
            difficulty: DifficultyLevel.easy,
            status: ConceptStatus.approved,
            sourceReferences: const [],
            createdAt: now,
            updatedAt: now,
          ),
        ];

        fakeClient.handlers['course.getTeacherCourses'] = (_) async => [
          TeacherCourseSummaryDto(
            courseId: courseId,
            code: 'CS301',
            title: 'Algorithms',
            instructorName: 'Dr. Turing',
            isPublished: true,
            subjectCount: 1,
            activeEnrollmentCount: 24,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        fakeClient.handlers['course.getCourseSubjects'] = (_) async => [
          SubjectDto(
            subjectId: subjectId,
            courseId: courseId,
            code: 'DP',
            title: 'Dynamic Programming',
            sortOrder: 1,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        fakeClient.handlers['document.getCourseDocuments'] = (_) async => [
          CourseDocumentDto(
            documentId: docId,
            courseId: courseId,
            subjectId: subjectId,
            fileName: 'DP_Lecture.pdf',
            fileSizeBytes: pdfBytes.length,
            pageCount: 6,
            status: DocumentStatus.completed,
            chunkCount: 12,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        fakeClient.handlers['concept.getCourseConcepts'] = (args) async {
          final includeDrafts = args['includeDrafts'] as bool;
          return includeDrafts
              ? currentConcepts
              : currentConcepts
                    .where((c) => c.status == ConceptStatus.approved)
                    .toList();
        };
        fakeClient.handlers['concept.getConceptGraph'] = (_) async =>
            ConceptGraphDto(
              courseId: courseId,
              concepts: currentConcepts,
              edges: [
                ConceptPrerequisiteEdgeDto(
                  edgeId: '55555555-5555-4555-8555-555555555101',
                  courseId: courseId,
                  conceptId: conceptAId,
                  prerequisiteConceptId: prereqId,
                  rationale: 'Requires recursion base understanding',
                ),
              ],
            );
        fakeClient.handlers['document.requestUpload'] = (args) async {
          expect(args['sha256Hex'], expectedHash);
          expect(args['byteSize'], pdfBytes.length);
          expect(args['subjectId'], subjectId);
          return DocumentUploadTicketDto(
            documentId: docId,
            uploadDescription: '{"signed":"upload-ticket"}',
            expiresInSeconds: 600,
            maxFileSizeBytes: 10 * 1024 * 1024,
          );
        };
        fakeClient.handlers['document.finalizeUpload'] = (_) async =>
            DocumentStatusDto(
              documentId: docId,
              status: DocumentStatus.uploaded,
              chunkCount: 0,
              updatedAt: now,
            );
        fakeClient.handlers['document.getDocumentStatus'] = (_) async {
          docStatusPollCount += 1;
          return DocumentStatusDto(
            documentId: docId,
            status: docStatusPollCount == 1
                ? DocumentStatus.processing
                : DocumentStatus.completed,
            pageCount: docStatusPollCount == 1 ? null : 6,
            chunkCount: docStatusPollCount == 1 ? 0 : 12,
            updatedAt: now,
          );
        };
        fakeClient.handlers['concept.triggerExtraction'] = (_) async =>
            AiJobDto(
              jobId: '66666666-6666-4666-8666-666666666101',
              documentId: docId,
              jobType: 'concept_extraction',
              status: AiJobStatus.pending,
              attemptCount: 1,
            );
        fakeClient.handlers['concept.reviewConcept'] = (args) async {
          final conceptId = args['conceptId'] as String;
          final nextStatus = args['status'] as ConceptStatus;
          final edits = args['edits'] as ConceptReviewRequest?;
          currentConcepts = [
            for (final c in currentConcepts)
              if (c.conceptId == conceptId)
                c.copyWith(
                  title: edits?.title ?? c.title,
                  description: edits?.description ?? c.description,
                  difficulty: edits?.difficulty ?? c.difficulty,
                  status: nextStatus,
                )
              else
                c,
          ];
          return currentConcepts.firstWhere((c) => c.conceptId == conceptId);
        };
        fakeClient.handlers['document.getDownloadUrl'] = (_) async =>
            DocumentDownloadUrlDto(
              documentId: docId,
              url: 'https://storage.learnpulse.example/signed/$docId.pdf',
              expiresInSeconds: 300,
            );

        final repo = ServerpodMaterialsRepository(
          fakeClient,
          statusPollInterval: Duration.zero,
          pdfUploader: (desc, bytes) async {
            expect(desc, '{"signed":"upload-ticket"}');
            uploadedBytesList.add(bytes);
            return true;
          },
        );

        // 1. Upload with SHA-256 -> FileUploader -> finalizeUpload -> bounded status poll
        final snapshots = await repo
            .uploadAndProcessPdf(
              file: PickedPdfFile(
                fileName: 'DP_New_Upload.pdf',
                bytes: pdfBytes,
                mimeType: 'application/pdf',
              ),
              course: const MaterialCourseOption(
                courseId: courseId,
                code: 'CS301',
                title: 'Algorithms',
                subject: 'Dynamic Programming',
                subjectId: subjectId,
              ),
            )
            .toList();

        expect(uploadedBytesList.single, orderedEquals(pdfBytes));
        expect(fakeClient.countCalls('document', 'requestUpload'), 1);
        expect(fakeClient.countCalls('document', 'finalizeUpload'), 1);
        expect(fakeClient.countCalls('document', 'getDocumentStatus'), 2);
        expect(fakeClient.countCalls('concept', 'triggerExtraction'), 0);
        expect(
          snapshots.map((s) => s.processingStage),
          containsAllInOrder([
            DocumentProcessingStage.uploading,
            DocumentProcessingStage.documentReceived,
            DocumentProcessingStage.textExtraction,
            DocumentProcessingStage.extractionCompleted,
          ]),
        );
        expect(snapshots.last.isSimulatedLocal, isFalse);
        expect(snapshots.last.supportsProcessingRetry, isFalse);

        // Failed PDF ingestion retry is explicitly unsupported.
        await expectLater(
          repo.retryProcessing(docId).toList(),
          throwsA(
            isA<MaterialsRepositoryException>().having(
              (e) => e.kind,
              'kind',
              MaterialsFailureKind.invalidState,
            ),
          ),
        );

        // 2. Duplicate AI extraction request prevention: repeated call while pending reuses tracked job without extra RPC.
        final firstJob = await repo.triggerConceptExtraction(docId);
        final secondJob = await repo.triggerConceptExtraction(docId);
        expect(firstJob.status, AiExtractionStatus.pending);
        expect(secondJob.jobId, firstJob.jobId);
        expect(fakeClient.countCalls('concept', 'triggerExtraction'), 1);

        // 3. Load teacher materials, prerequisites, grounded excerpts (no fake confidence), and save review edits
        final overview = await repo.getTeacherMaterials();
        expect(overview.isDevelopmentFixture, isFalse);
        expect(
          overview.documents.single.processingStage,
          DocumentProcessingStage.reviewRequired,
        );
        final bundle = await repo.getExtractedContentForReview(docId);
        expect(bundle.isSimulatedFixture, isFalse);
        expect(bundle.supportsStandaloneExcerpts, isFalse);
        expect(bundle.conceptDrafts, hasLength(2));
        expect(bundle.conceptDrafts.first.confidencePercent, isNull);
        expect(
          bundle.conceptDrafts.first.prerequisiteTitles,
          ['Recursion Trees'],
        );

        final updatedDrafts = [
          bundle.conceptDrafts.first.copyWith(
            label: 'Dynamic Programming Fundamentals',
            decision: ConceptDraftDecision.approved,
            difficulty: ConceptDifficulty.hard,
          ),
          bundle.conceptDrafts.last,
        ];
        final savedBundle = await repo.saveConceptReview(
          documentId: docId,
          updatedDrafts: updatedDrafts,
        );
        expect(fakeClient.countCalls('concept', 'reviewConcept'), 1);
        expect(
          savedBundle.conceptDrafts.first.decision,
          ConceptDraftDecision.approved,
        );

        // 4. Student listing uses includeDrafts: false + signed download URL
        fakeClient.handlers['course.getMyCourses'] = (_) async => [
          EnrolledCourseSummaryDto(
            courseId: courseId,
            code: 'CS301',
            title: 'Algorithms',
            instructorName: 'Dr. Turing',
            completionPercent: 50,
            averageMasteryPercent: 75,
            masteryBand: client_dto.MasteryBand.proficient,
            totalConcepts: 3,
            masteredConcepts: 2,
            upcomingAssessmentCount: 0,
          ),
        ];
        final studentOverview = await repo.getStudentMaterials();
        expect(studentOverview.isDevelopmentFixture, isFalse);
        expect(studentOverview.materials.single.supportsSignedDownload, isTrue);
        expect(
          studentOverview.materials.single.prerequisiteConceptLabels,
          ['Recursion Trees'],
        );

        final download = await repo.getDocumentDownloadUrl(docId);
        expect(download.url, contains(docId));
        expect(download.expiresInSeconds, 300);
      },
    );

    test(
      'ServerpodMaterialsRepository triggers onUnauthorized on 401 and prevents duplicate concurrent triggerExtraction',
      () async {
        final fakeClient = _FakeMaterialsClient();
        var unauthorizedCalls = 0;
        const docId = '33333333-3333-4333-8333-333333333101';

        final completer = Completer<AiJobDto>();
        fakeClient.handlers['concept.triggerExtraction'] = (_) =>
            completer.future;
        fakeClient.handlers['course.getTeacherCourses'] = (_) async {
          throw ServerpodClientUnauthorized();
        };

        final repo = ServerpodMaterialsRepository(
          fakeClient,
          onUnauthorized: () async => unauthorizedCalls += 1,
        );

        await expectLater(
          repo.getTeacherMaterials(),
          throwsA(
            isA<MaterialsRepositoryException>().having(
              (e) => e.isUnauthorized,
              'isUnauthorized',
              isTrue,
            ),
          ),
        );
        expect(unauthorizedCalls, 1);

        final firstCall = repo.triggerConceptExtraction(docId);
        await expectLater(
          repo.triggerConceptExtraction(docId),
          throwsA(
            isA<MaterialsRepositoryException>().having(
              (e) => e.kind,
              'kind',
              MaterialsFailureKind.invalidState,
            ),
          ),
        );
        completer.complete(
          AiJobDto(
            jobId: 'job-concurrent-1',
            documentId: docId,
            jobType: 'concept_extraction',
            status: AiJobStatus.failed,
            attemptCount: 1,
            errorMessage: 'LLM quota exceeded',
          ),
        );
        final failedResult = await firstCall;
        expect(failedResult.status, AiExtractionStatus.failed);
        expect(fakeClient.countCalls('concept', 'triggerExtraction'), 1);

        // Failed job may be explicitly retried once.
        fakeClient.handlers['concept.triggerExtraction'] = (_) async =>
            AiJobDto(
              jobId: 'job-concurrent-1',
              documentId: docId,
              jobType: 'concept_extraction',
              status: AiJobStatus.completed,
              attemptCount: 2,
            );
        final retried = await repo.triggerConceptExtraction(docId);
        expect(retried.status, AiExtractionStatus.completed);
        expect(fakeClient.countCalls('concept', 'triggerExtraction'), 2);
      },
    );
  });

  group('TeacherMaterialsScreen', () {
    testWidgets(
      'renders overview, handles upload + 8-stage pipeline, search, delete, and concept review',
      (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1440, 1000);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final repo = MockMaterialsRepository(
          stageDelay: const Duration(milliseconds: 1),
        );
        final controller = TeacherMaterialsController(repository: repo);
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: TeacherMaterialsScreen(controller: controller),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Overview KPIs and fixture disclosure
        expect(
          find.text('Learning Materials & PDF Management'),
          findsOneWidget,
        );
        expect(find.text('Total Documents'), findsOneWidget);
        expect(find.text('Review Required'), findsOneWidget);
        expect(find.text('Simulated Local Upload'), findsOneWidget);
        expect(
          find.text('Week_08_Dynamic_Programming_Notes.pdf'),
          findsOneWidget,
        );

        // Select invalid file via controller and verify error feedback
        controller.selectFileForUpload(
          PickedPdfFile(
            fileName: 'invalid.txt',
            bytes: Uint8List.fromList(utf8.encode('hello')),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.textContaining('Only PDF files (.pdf) are supported.'),
          findsOneWidget,
        );

        // Load valid sample PDF fixture and run simulated upload
        await tester.tap(find.text('Use Sample PDF Fixture'));
        await tester.pumpAndSettle();
        expect(find.text('Start Simulated Upload'), findsOneWidget);

        await tester.tap(find.text('Start Simulated Upload'));
        await tester.pumpAndSettle();
        expect(find.text('8. Review required'), findsWidgets);

        // Edit draft label, approve, and save review
        await tester.ensureVisible(find.text('Edit').first);
        await tester.tap(find.text('Edit').first);
        await tester.pumpAndSettle();
        expect(find.text('Edit Draft Concept'), findsOneWidget);

        final textFields = find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        );
        await tester.enterText(textFields.first, 'Edited Concept Title');
        await tester.tap(find.text('Apply'));
        await tester.pumpAndSettle();
        expect(find.text('Edited Concept Title'), findsOneWidget);

        await tester.ensureVisible(find.text('Approve').first);
        await tester.tap(find.text('Approve').first);
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Save Review Changes'));
        await tester.tap(find.text('Save Review Changes'));
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Saved concept review decisions in local development state.',
          ),
          findsOneWidget,
        );

        // Search documents
        final searchField = find.widgetWithText(
          TextField,
          'Search documents by filename, course, or subject...',
        );
        await tester.ensureVisible(searchField);
        await tester.enterText(searchField, 'MaxFlow');
        await tester.pumpAndSettle();
        expect(find.text('Ch06_MaxFlow_MinCut_Lecture.pdf'), findsOneWidget);
        expect(
          find.text('Week_08_Dynamic_Programming_Notes.pdf'),
          findsNothing,
        );

        await tester.tap(find.text('Reset Filters'));
        await tester.pumpAndSettle();

        // Delete confirmation dialog
        await tester.ensureVisible(find.text('Delete').first);
        await tester.tap(find.text('Delete').first);
        await tester.pumpAndSettle();
        expect(find.text('Delete Document?'), findsOneWidget);
        await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets('handles loading, empty, and error/retry states safely', (
      tester,
    ) async {
      final repo = _ConfigurableMaterialsRepository(shouldFail: true);
      repo.pendingLoad = Completer<void>();
      final controller = TeacherMaterialsController(repository: repo);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: TeacherMaterialsScreen(controller: controller),
          ),
        ),
      );
      await tester.pump();
      expect(
        find.text('Loading course materials and pipeline state...'),
        findsOneWidget,
      );

      repo.pendingLoad!.complete();
      await tester.pumpAndSettle();
      expect(find.text('Unable to load learning materials'), findsOneWidget);

      repo.shouldFail = false;
      repo.returnEmpty = true;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('No course documents yet'), findsOneWidget);
      expect(find.text('Upload Course Material (PDF)'), findsOneWidget);
    });

    testWidgets('renders cleanly across tablet, mobile, and dark theme', (
      tester,
    ) async {
      for (final entry in <(Size, ThemeData)>[
        (const Size(900, 1024), AppTheme.light()),
        (const Size(390, 844), AppTheme.dark()),
      ]) {
        tester.view.physicalSize = entry.$1;
        tester.view.devicePixelRatio = 1.0;

        final controller = TeacherMaterialsController(
          repository: MockMaterialsRepository(
            stageDelay: const Duration(milliseconds: 1),
          ),
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: entry.$2,
            home: Scaffold(
              body: TeacherMaterialsScreen(controller: controller),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  });

  group('StudentMaterialsScreen & Workspace Navigation', () {
    testWidgets(
      'student materials supports filtering and material preview dialog',
      (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final controller = StudentMaterialsController(
          repository: MockMaterialsRepository(
            stageDelay: const Duration(milliseconds: 1),
          ),
        );
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: Scaffold(
              body: StudentMaterialsScreen(controller: controller),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Course Learning Materials'), findsOneWidget);
        expect(
          find.text('Ch06_MaxFlow_MinCut_Lecture.pdf'),
          findsOneWidget,
        );

        await tester.enterText(
          find.widgetWithText(
            TextField,
            'Search materials by title, course, or concept...',
          ),
          'Bias_Variance',
        );
        await tester.pumpAndSettle();
        expect(find.text('Bias_Variance_Lab_Guide.pdf'), findsOneWidget);
        expect(
          find.text('Ch06_MaxFlow_MinCut_Lecture.pdf'),
          findsNothing,
        );

        await tester.tap(find.text('Reset Filters'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Open Material Preview').first);
        await tester.pumpAndSettle();
        expect(find.text('Approved Key Concepts'), findsOneWidget);
        await tester.tap(find.text('Close Preview'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'routes cleanly to both Student and Teacher Materials inside AppShell',
      (
        tester,
      ) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final router = AppRouter(initialRoute: AppRoute.studentMaterials);
        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
          verifiedRole: AppRole.student,
        );
        final authController = AuthController(gateway: gateway);
        addTearDown(() {
          router.dispose();
          authController.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            router: router,
            themeController: ThemeController(),
            authController: authController,
            materialsRepository: MockMaterialsRepository(
              stageDelay: const Duration(milliseconds: 1),
            ),
            studentDashboardRepository: MockStudentDashboardRepository(),
            teacherDashboardRepository: MockTeacherDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Course Learning Materials'), findsOneWidget);
        expect(tester.takeException(), isNull);

        gateway.verifiedRole = AppRole.teacher;
        await authController.refreshCurrentUserState();
        await tester.pumpAndSettle();
        router.goTo(AppRoute.teacherMaterials);
        await tester.pumpAndSettle();
        expect(
          find.text('Learning Materials & PDF Management'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'isolates production materials across users, enforces role access, signs out on 401, and triggers extraction & signed download in UI',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final gateway = _SwitchableMaterialsAuthGateway();
        final fakeClient = _FakeMaterialsClient();
        final now = DateTime.utc(2026, 12, 19, 17);
        const courseAId = '11111111-1111-4111-8111-111111111101';
        const docAId = '33333333-3333-4333-8333-333333333101';

        fakeClient.handlers['course.getTeacherCourses'] = (_) async => [
          TeacherCourseSummaryDto(
            courseId: courseAId,
            code: 'CS301',
            title: 'Algorithms',
            instructorName: 'Prof. Turing',
            isPublished: true,
            subjectCount: 0,
            activeEnrollmentCount: 5,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        fakeClient.handlers['course.getMyCourses'] = (_) async => [
          EnrolledCourseSummaryDto(
            courseId: courseAId,
            code: 'CS301',
            title: 'Algorithms',
            instructorName: 'Prof. Turing',
            completionPercent: 50,
            averageMasteryPercent: 80,
            masteryBand: client_dto.MasteryBand.mastered,
            totalConcepts: 1,
            masteredConcepts: 1,
            upcomingAssessmentCount: 0,
          ),
        ];
        fakeClient.handlers['course.getCourseSubjects'] = (_) async =>
            const <SubjectDto>[];
        fakeClient.handlers['document.getCourseDocuments'] = (_) async {
          if (gateway.activeUserKey == 'teacher-a') {
            return [
              CourseDocumentDto(
                documentId: docAId,
                courseId: courseAId,
                fileName: 'Teacher_A_Algorithms.pdf',
                fileSizeBytes: 4096,
                pageCount: 8,
                status: DocumentStatus.completed,
                chunkCount: 14,
                createdAt: now,
                updatedAt: now,
              ),
            ];
          }
          return [
            CourseDocumentDto(
              documentId: '33333333-3333-4333-8333-333333333202',
              courseId: courseAId,
              fileName: 'Student_B_Approved_Notes.pdf',
              fileSizeBytes: 2048,
              pageCount: 4,
              status: DocumentStatus.completed,
              chunkCount: 6,
              createdAt: now,
              updatedAt: now,
            ),
          ];
        };
        fakeClient.handlers['concept.getCourseConcepts'] = (_) async =>
            const <ConceptDto>[];
        fakeClient.handlers['concept.getConceptGraph'] = (_) async =>
            ConceptGraphDto(
              courseId: courseAId,
              concepts: const [],
              edges: const [],
            );
        fakeClient.handlers['concept.triggerExtraction'] = (_) async =>
            AiJobDto(
              jobId: 'job-ui-1',
              documentId: docAId,
              jobType: 'concept_extraction',
              status: AiJobStatus.running,
              attemptCount: 1,
            );
        fakeClient.handlers['document.getDownloadUrl'] = (_) async =>
            DocumentDownloadUrlDto(
              documentId: '33333333-3333-4333-8333-333333333202',
              url: 'https://storage.learnpulse.example/signed/student.pdf',
              expiresInSeconds: 300,
            );

        final auth = AuthController(
          gateway: gateway,
          resendCooldown: Duration.zero,
        );
        final router = AppRouter();
        final theme = ThemeController();
        final prodMaterialsRepo = ServerpodMaterialsRepository(
          fakeClient,
          onUnauthorized: auth.handleSessionExpired,
        );
        addTearDown(() {
          auth.dispose();
          router.dispose();
          theme.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: auth,
            router: router,
            themeController: theme,
            materialsRepository: prodMaterialsRepo,
            studentDashboardRepository: MockStudentDashboardRepository(),
            teacherDashboardRepository: MockTeacherDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        Future<void> signIn(String email) async {
          await tester.enterText(
            find.byKey(const ValueKey('auth_email_field')),
            email,
          );
          await tester.tap(
            find.byKey(const ValueKey('auth_request_otp_button')),
          );
          await tester.pumpAndSettle();
          await tester.enterText(
            find.byKey(const ValueKey('auth_otp_field')),
            '123456',
          );
          await tester.tap(
            find.byKey(const ValueKey('auth_verify_otp_button')),
          );
          await tester.pumpAndSettle();
        }

        // 1. Teacher A signs in and navigates to Materials
        gateway.configureUser(
          userKey: 'teacher-a',
          authUserId: '01944c9b-2c45-7000-8000-0000000000a1',
          role: AppRole.teacher,
        );
        await signIn('teachera@school.edu');
        router.goTo(AppRoute.teacherMaterials);
        await tester.pumpAndSettle();

        expect(find.text('Private Server Storage'), findsOneWidget);
        expect(find.text('Simulated Local Upload'), findsNothing);
        expect(find.text('Teacher_A_Algorithms.pdf'), findsOneWidget);

        // Inspect document & trigger AI extraction -> button disables cleanly to prevent duplicate triggers.
        await tester.ensureVisible(find.text('Inspect & Review').first);
        await tester.tap(find.text('Inspect & Review').first);
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(
            const ValueKey('teacher_materials_extract_concepts_button'),
          ),
        );
        await tester.tap(
          find.byKey(
            const ValueKey('teacher_materials_extract_concepts_button'),
          ),
        );
        await tester.pumpAndSettle();
        expect(fakeClient.countCalls('concept', 'triggerExtraction'), 1);

        // Sign out Teacher A -> sign in Student B -> Teacher documents must never leak.
        await tester.tap(find.byKey(const ValueKey('shell_sign_out_button')));
        await tester.pumpAndSettle();

        gateway.configureUser(
          userKey: 'student-b',
          authUserId: '01944c9b-2c45-7000-8000-0000000000b2',
          role: AppRole.student,
        );
        await signIn('studentb@school.edu');
        router.goTo(AppRoute.studentMaterials);
        await tester.pumpAndSettle();

        expect(find.text('Student_B_Approved_Notes.pdf'), findsOneWidget);
        expect(find.text('Teacher_A_Algorithms.pdf'), findsNothing);

        // Signed PDF download button calls getDownloadUrl cleanly.
        await tester.tap(
          find.byKey(
            const ValueKey(
              'student_download_pdf_33333333-3333-4333-8333-333333333202',
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(fakeClient.countCalls('document', 'getDownloadUrl'), 1);
        expect(find.text('Download ready'), findsOneWidget);

        // 401 on refresh expires session back to Sign In screen.
        fakeClient.handlers['course.getMyCourses'] = (_) async {
          throw ServerpodClientUnauthorized();
        };
        await tester.tap(find.text('Refresh'));
        await tester.pumpAndSettle();
        expect(auth.isAuthenticated, isFalse);
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
      },
    );
  });
}
