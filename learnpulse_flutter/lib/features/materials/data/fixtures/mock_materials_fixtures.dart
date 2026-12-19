import '../../domain/models/extracted_content.dart';
import '../../domain/models/material_document.dart';
import '../../domain/models/student_material.dart';
import '../../domain/repositories/materials_repository.dart';

/// Temporary development fixtures for Learning Materials & PDF Management.
///
/// Used exclusively by [MockMaterialsRepository] while backend Document,
/// Cloud Storage direct-upload, and Draft Review endpoints are built.
abstract final class MockMaterialsFixtures {
  static List<MaterialCourseOption> buildCourseOptions() {
    return const [
      MaterialCourseOption(
        courseId: 'cs-204',
        code: 'CS 204',
        title: 'Data Structures & Algorithms',
        subject: 'Computer Science',
      ),
      MaterialCourseOption(
        courseId: 'cs-312',
        code: 'CS 312',
        title: 'Algorithms & Graph Theory',
        subject: 'Computer Science',
      ),
      MaterialCourseOption(
        courseId: 'data-180',
        code: 'DATA 180',
        title: 'Statistical Learning Foundations',
        subject: 'Data Science',
      ),
      MaterialCourseOption(
        courseId: 'math-210',
        code: 'MATH 210',
        title: 'Linear Algebra & Matrix Methods',
        subject: 'Mathematics',
      ),
    ];
  }

  static List<MaterialDocument> buildInitialDocuments({DateTime? now}) {
    final reference = now ?? DateTime.now();
    return [
      MaterialDocument(
        documentId: 'doc-cs204-dp',
        fileName: 'Week_08_Dynamic_Programming_Notes.pdf',
        fileType: 'PDF',
        byteSize: 2480120,
        courseId: 'cs-204',
        courseCode: 'CS 204',
        courseTitle: 'Data Structures & Algorithms',
        subject: 'Computer Science',
        uploadedAt: reference.subtract(const Duration(hours: 4)),
        processingStage: DocumentProcessingStage.reviewRequired,
        extractionStatus: DocumentExtractionStatus.awaitingReview,
        isSimulatedLocal: true,
        pageCount: 18,
        identifiedConceptCount: 3,
        approvedConceptCount: 0,
      ),
      MaterialDocument(
        documentId: 'doc-cs312-flow',
        fileName: 'Ch06_MaxFlow_MinCut_Lecture.pdf',
        fileType: 'PDF',
        byteSize: 3190440,
        courseId: 'cs-312',
        courseCode: 'CS 312',
        courseTitle: 'Algorithms & Graph Theory',
        subject: 'Computer Science',
        uploadedAt: reference.subtract(const Duration(days: 2)),
        processingStage: DocumentProcessingStage.extractionCompleted,
        extractionStatus: DocumentExtractionStatus.reviewedApproved,
        isSimulatedLocal: true,
        pageCount: 24,
        identifiedConceptCount: 3,
        approvedConceptCount: 3,
      ),
      MaterialDocument(
        documentId: 'doc-data180-bias',
        fileName: 'Bias_Variance_Lab_Guide.pdf',
        fileType: 'PDF',
        byteSize: 1642000,
        courseId: 'data-180',
        courseCode: 'DATA 180',
        courseTitle: 'Statistical Learning Foundations',
        subject: 'Data Science',
        uploadedAt: reference.subtract(const Duration(days: 5)),
        processingStage: DocumentProcessingStage.extractionCompleted,
        extractionStatus: DocumentExtractionStatus.reviewedApproved,
        isSimulatedLocal: true,
        pageCount: 12,
        identifiedConceptCount: 2,
        approvedConceptCount: 2,
      ),
      MaterialDocument(
        documentId: 'doc-math210-eigen',
        fileName: 'Eigenvalues_Diagonalization_Ch4.pdf',
        fileType: 'PDF',
        byteSize: 2110800,
        courseId: 'math-210',
        courseCode: 'MATH 210',
        courseTitle: 'Linear Algebra & Matrix Methods',
        subject: 'Mathematics',
        uploadedAt: reference.subtract(const Duration(minutes: 25)),
        processingStage: DocumentProcessingStage.conceptIdentification,
        extractionStatus: DocumentExtractionStatus.extracting,
        isSimulatedLocal: true,
        pageCount: 16,
        identifiedConceptCount: 0,
        approvedConceptCount: 0,
      ),
      MaterialDocument(
        documentId: 'doc-cs312-scan-fail',
        fileName: 'Handwritten_Reductions_Scan.pdf',
        fileType: 'PDF',
        byteSize: 4820100,
        courseId: 'cs-312',
        courseCode: 'CS 312',
        courseTitle: 'Algorithms & Graph Theory',
        subject: 'Computer Science',
        uploadedAt: reference.subtract(const Duration(days: 1)),
        processingStage: DocumentProcessingStage.failed,
        extractionStatus: DocumentExtractionStatus.failed,
        isSimulatedLocal: true,
        pageCount: 9,
        failureReason:
            'Simulated extraction failure: scanned pages contained insufficient selectable text.',
      ),
    ];
  }

  static Map<String, DocumentReviewBundle> buildInitialReviews({
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    return {
      'doc-cs204-dp': const DocumentReviewBundle(
        documentId: 'doc-cs204-dp',
        isSimulatedFixture: true,
        excerpts: [
          ExtractedTextExcerpt(
            id: 'ex-dp-1',
            pageNumber: 3,
            sectionTitle: '1. Optimal Substructure & Overlapping Subproblems',
            content:
                'A problem exhibits optimal substructure when an optimal solution '
                'can be constructed from optimal solutions to its subproblems. '
                'Memoization caches top-down recursive calls, whereas tabulation '
                'fills a dependency table bottom-up.',
          ),
          ExtractedTextExcerpt(
            id: 'ex-dp-2',
            pageNumber: 9,
            sectionTitle: '2. State Transition Design',
            content:
                'Define dp[i][w] carefully with explicit base cases before '
                'writing recurrence transitions. Incorrect boundary initialization '
                'is the most common source of off-by-one errors in knapsack variants.',
          ),
        ],
        conceptDrafts: [
          ConceptDraftItem(
            draftId: 'cd-dp-1',
            label: 'Optimal Substructure & Memoization',
            learningObjective:
                'Distinguish divide-and-conquer from dynamic programming by identifying overlapping subproblems.',
            pageReferences: [2, 3, 4],
            confidencePercent: 94,
            decision: ConceptDraftDecision.pending,
          ),
          ConceptDraftItem(
            draftId: 'cd-dp-2',
            label: 'Dynamic Programming State Transitions',
            learningObjective:
                'Formulate recurrence relations and base cases for 1D and 2D DP tables.',
            pageReferences: [8, 9, 11],
            confidencePercent: 89,
            decision: ConceptDraftDecision.pending,
          ),
          ConceptDraftItem(
            draftId: 'cd-dp-3',
            label: 'Space-Optimized Tabulation',
            learningObjective:
                'Reduce 2D DP space complexity when transitions depend only on the previous row.',
            pageReferences: [15, 16],
            confidencePercent: 82,
            decision: ConceptDraftDecision.pending,
          ),
        ],
      ),
      'doc-cs312-flow': DocumentReviewBundle(
        documentId: 'doc-cs312-flow',
        isSimulatedFixture: true,
        lastReviewedAt: reference.subtract(const Duration(days: 1)),
        excerpts: const [
          ExtractedTextExcerpt(
            id: 'ex-flow-1',
            pageNumber: 5,
            sectionTitle: 'Residual Networks & Augmenting Paths',
            content:
                'Given a flow f on directed graph G, the residual graph G_f '
                'captures remaining forward capacity c(u,v) - f(u,v) and backward '
                'cancellation capacity f(u,v).',
          ),
          ExtractedTextExcerpt(
            id: 'ex-flow-2',
            pageNumber: 14,
            sectionTitle: 'Max-Flow Min-Cut Theorem',
            content:
                'The value of a maximum s-t flow equals the capacity of a minimum '
                's-t cut separating source s from sink t.',
          ),
        ],
        conceptDrafts: const [
          ConceptDraftItem(
            draftId: 'cd-flow-1',
            label: 'Residual Networks',
            learningObjective:
                'Construct residual capacities and backward edges for a given flow.',
            pageReferences: [4, 5],
            confidencePercent: 96,
            decision: ConceptDraftDecision.approved,
          ),
          ConceptDraftItem(
            draftId: 'cd-flow-2',
            label: 'Max-Flow Min-Cut Augmenting Paths',
            learningObjective:
                'Apply Ford-Fulkerson and Edmonds-Karp BFS path selection to reach max flow.',
            pageReferences: [10, 14],
            confidencePercent: 92,
            decision: ConceptDraftDecision.approved,
          ),
          ConceptDraftItem(
            draftId: 'cd-flow-3',
            label: 'Bipartite Matching Reduction',
            learningObjective:
                'Model maximum bipartite matching as a unit-capacity s-t flow problem.',
            pageReferences: [20, 21],
            confidencePercent: 88,
            decision: ConceptDraftDecision.approved,
          ),
        ],
      ),
      'doc-data180-bias': DocumentReviewBundle(
        documentId: 'doc-data180-bias',
        isSimulatedFixture: true,
        lastReviewedAt: reference.subtract(const Duration(days: 4)),
        excerpts: const [
          ExtractedTextExcerpt(
            id: 'ex-bias-1',
            pageNumber: 4,
            sectionTitle: 'Bias-Variance Decomposition',
            content:
                'Expected squared prediction error decomposes into irreducible '
                'noise, squared bias from model assumptions, and variance across '
                'training samples.',
          ),
        ],
        conceptDrafts: const [
          ConceptDraftItem(
            draftId: 'cd-bias-1',
            label: 'Bias-Variance Tradeoff',
            learningObjective:
                'Diagnose underfitting vs. overfitting from training and validation learning curves.',
            pageReferences: [3, 4, 5],
            confidencePercent: 95,
            decision: ConceptDraftDecision.approved,
          ),
          ConceptDraftItem(
            draftId: 'cd-bias-2',
            label: 'Regularization & Cross-Validation Tuning',
            learningObjective:
                'Select L1/L2 penalty strength using k-fold cross-validation.',
            pageReferences: [8, 10],
            confidencePercent: 91,
            decision: ConceptDraftDecision.approved,
          ),
        ],
      ),
    };
  }

  /// Generates default simulated excerpts and drafts for newly uploaded local PDFs.
  static DocumentReviewBundle buildSimulatedUploadReview(
    MaterialDocument doc,
  ) {
    return DocumentReviewBundle(
      documentId: doc.documentId,
      isSimulatedFixture: true,
      excerpts: [
        ExtractedTextExcerpt(
          id: 'ex-${doc.documentId}-1',
          pageNumber: 1,
          sectionTitle: 'Simulated Excerpt · Opening Section',
          content:
              'Representative development excerpt generated locally for '
              '"${doc.fileName}" (${doc.courseCode}). Real PDF text extraction '
              'runs asynchronously on the Serverpod backend once integrated.',
        ),
        ExtractedTextExcerpt(
          id: 'ex-${doc.documentId}-2',
          pageNumber: 4,
          sectionTitle: 'Simulated Excerpt · Core Worked Example',
          content:
              'Draft learning checkpoints and page references shown here are '
              'temporary fixtures for teacher review workflow verification.',
        ),
      ],
      conceptDrafts: [
        ConceptDraftItem(
          draftId: 'cd-${doc.documentId}-1',
          label: '${doc.courseCode} Core Principle Draft',
          learningObjective:
              'Review and refine the extracted concept label before publishing to students.',
          pageReferences: const [1, 2],
          confidencePercent: 87,
          decision: ConceptDraftDecision.pending,
        ),
        ConceptDraftItem(
          draftId: 'cd-${doc.documentId}-2',
          label: '${doc.courseCode} Applied Problem Pattern',
          learningObjective:
              'Verify page citations and alignment with course objectives.',
          pageReferences: const [4, 5],
          confidencePercent: 81,
          decision: ConceptDraftDecision.pending,
        ),
      ],
    );
  }

  static StudentMaterialItem toStudentMaterial(
    MaterialDocument doc,
    DocumentReviewBundle? review,
  ) {
    final isApproved =
        doc.extractionStatus == DocumentExtractionStatus.reviewedApproved;
    final approvedLabels = (review?.conceptDrafts ?? const [])
        .where((c) => c.decision == ConceptDraftDecision.approved)
        .map((c) => c.label)
        .toList(growable: false);

    return StudentMaterialItem(
      documentId: doc.documentId,
      title: doc.fileName,
      fileType: doc.fileType,
      byteSize: doc.byteSize,
      courseId: doc.courseId,
      courseCode: doc.courseCode,
      courseTitle: doc.courseTitle,
      subject: doc.subject,
      uploadedAt: doc.uploadedAt,
      availability: isApproved
          ? StudentMaterialAvailability.available
          : StudentMaterialAvailability.processing,
      summary: isApproved
          ? 'Instructor-reviewed reference material with ${approvedLabels.length} published concept(s).'
          : 'Material is currently undergoing instructor extraction and concept review.',
      approvedConceptLabels: approvedLabels,
      previewExcerpts: isApproved ? (review?.excerpts ?? const []) : const [],
      pageCount: doc.pageCount,
    );
  }
}
