import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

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
import 'package:learnpulse/features/materials/domain/models/picked_pdf_file.dart';
import 'package:learnpulse/features/materials/domain/repositories/materials_repository.dart';
import 'package:learnpulse/features/materials/presentation/controllers/student_materials_controller.dart';
import 'package:learnpulse/features/materials/presentation/controllers/teacher_materials_controller.dart';
import 'package:learnpulse/features/materials/presentation/screens/student_materials_screen.dart';
import 'package:learnpulse/features/materials/presentation/screens/teacher_materials_screen.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse/features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'package:learnpulse_client/learnpulse_client.dart';

import 'helpers/fake_auth_gateway.dart';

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
    bool simulateUploadFailure = false,
  }) => _delegate.uploadAndProcessPdf(
    file: file,
    course: course,
    simulateUploadFailure: simulateUploadFailure,
  );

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

    test('ServerpodMaterialsRepository throws UnimplementedError clearly', () {
      final repo = ServerpodMaterialsRepository(
        Client('http://localhost:8080/'),
      );
      expect(() => repo.getTeacherMaterials(), throwsUnimplementedError);
      expect(() => repo.getStudentMaterials(), throwsUnimplementedError);
      expect(() => repo.deleteDocument('doc-1'), throwsUnimplementedError);
    });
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
  });
}
