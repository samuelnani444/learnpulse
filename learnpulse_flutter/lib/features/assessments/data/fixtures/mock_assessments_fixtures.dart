import '../../domain/models/assessment_models.dart';

/// Temporary development fixtures for Assessments & Quiz Management.
///
/// Used exclusively by [MockAssessmentsRepository] while Serverpod assessment
/// and server-authoritative grading endpoints are built.
abstract final class MockAssessmentsFixtures {
  static List<AssessmentCourseOption> buildCourseOptions() {
    return const [
      AssessmentCourseOption(
        courseId: 'cs-204',
        code: 'CS 204',
        title: 'Data Structures & Algorithms',
        subject: 'Computer Science',
      ),
      AssessmentCourseOption(
        courseId: 'cs-312',
        code: 'CS 312',
        title: 'Algorithms & Graph Theory',
        subject: 'Computer Science',
      ),
      AssessmentCourseOption(
        courseId: 'data-180',
        code: 'DATA 180',
        title: 'Statistical Learning Foundations',
        subject: 'Data Science',
      ),
      AssessmentCourseOption(
        courseId: 'math-210',
        code: 'MATH 210',
        title: 'Linear Algebra & Matrix Methods',
        subject: 'Mathematics',
      ),
    ];
  }

  static List<AssessmentDefinition> buildInitialAssessments({DateTime? now}) {
    final ref = now ?? DateTime.now();
    return [
      // Available for students (published, active window)
      AssessmentDefinition(
        assessmentId: 'asm-cs204-dp-quiz',
        title: 'Dynamic Programming & Memoization Quiz',
        description:
            'Formative check on optimal substructure, overlapping subproblems, '
            'and bottom-up tabulation complexity.',
        instructions:
            'Answer all 3 questions within the allotted time. Short-answer prompts '
            'expect concise Big-O or algorithmic terms. Simulated grading runs locally '
            'in development mode.',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        courseTitle: 'Data Structures & Algorithms',
        subject: 'Computer Science',
        durationMinutes: 20,
        totalMarks: 15,
        startDate: ref.subtract(const Duration(days: 1)),
        dueDate: ref.add(const Duration(days: 4)),
        status: AssessmentStatus.published,
        submissionCount: 28,
        isDevelopmentFixture: true,
        updatedAt: ref.subtract(const Duration(hours: 6)),
        questions: const [
          AssessmentQuestion(
            questionId: 'q-dp-1',
            type: QuestionType.multipleChoice,
            prompt:
                'Which two properties justify applying dynamic programming to a problem?',
            options: [
              'Greedy choice property and constant space bound',
              'Optimal substructure and overlapping subproblems',
              'Disjoint partitions and randomized pivots',
              'Acyclic edge weights and DFS timestamps',
            ],
            correctAnswer: '1',
            marks: 5,
            explanation:
                'Dynamic programming caches solutions to recurring subproblems that build optimal global answers.',
          ),
          AssessmentQuestion(
            questionId: 'q-dp-2',
            type: QuestionType.trueFalse,
            prompt:
                'Bottom-up tabulation avoids recursive call-stack overhead compared to top-down memoization.',
            options: ['True', 'False'],
            correctAnswer: '0',
            marks: 5,
            explanation:
                'Tabulation fills a table iteratively, eliminating recursion stack frames.',
          ),
          AssessmentQuestion(
            questionId: 'q-dp-3',
            type: QuestionType.shortAnswer,
            prompt:
                'What is the time complexity of 0/1 Knapsack for N items and capacity W using standard 2D DP? (Example: O(N*W))',
            options: [],
            correctAnswer: 'O(N*W)',
            marks: 5,
            explanation:
                'Filling an (N + 1) x (W + 1) table takes O(1) per cell, yielding O(N*W).',
          ),
        ],
      ),

      // Available for students (published, active window)
      AssessmentDefinition(
        assessmentId: 'asm-cs312-flows',
        title: 'Max-Flow & Residual Graph Checkpoint',
        description:
            'Evaluate understanding of augmenting paths, Ford-Fulkerson cuts, and '
            'bipartite matching reductions.',
        instructions:
            'Review residual capacity definitions before starting. Only one '
            'simulated submission is recorded per session in development mode.',
        courseId: 'cs-312',
        courseCode: 'CS 312',
        courseTitle: 'Algorithms & Graph Theory',
        subject: 'Computer Science',
        durationMinutes: 15,
        totalMarks: 10,
        startDate: ref.subtract(const Duration(hours: 12)),
        dueDate: ref.add(const Duration(days: 6)),
        status: AssessmentStatus.published,
        submissionCount: 19,
        isDevelopmentFixture: true,
        updatedAt: ref.subtract(const Duration(days: 1)),
        questions: const [
          AssessmentQuestion(
            questionId: 'q-flow-1',
            type: QuestionType.multipleChoice,
            prompt:
                'By the Max-Flow Min-Cut Theorem, the maximum s-t flow value equals:',
            options: [
              'The number of vertices reachable from t',
              'The minimum capacity over all s-t cuts',
              'The longest augmenting path length',
              'Half the total network edge capacity',
            ],
            correctAnswer: '1',
            marks: 5,
            explanation:
                'When no augmenting path remains in the residual graph, reachable vs. unreachable vertices form a minimum cut.',
          ),
          AssessmentQuestion(
            questionId: 'q-flow-2',
            type: QuestionType.trueFalse,
            prompt:
                'Backward edges in a residual network allow flow pushed along an edge to be redirected later.',
            options: ['True', 'False'],
            correctAnswer: '0',
            marks: 5,
            explanation:
                'Backward residual edges represent reversible flow capacity.',
          ),
        ],
      ),

      // Upcoming for students (published, startDate in future)
      AssessmentDefinition(
        assessmentId: 'asm-math210-eigen',
        title: 'Eigenvalues & Diagonalization Timed Quiz',
        description:
            'Scheduled assessment covering characteristic polynomials, eigenspaces, '
            'and algebraic vs. geometric multiplicity.',
        instructions:
            'Opens on the scheduled start date. Prepare linear transformation matrices and trace/determinant shortcuts.',
        courseId: 'math-210',
        courseCode: 'MATH 210',
        courseTitle: 'Linear Algebra & Matrix Methods',
        subject: 'Mathematics',
        durationMinutes: 25,
        totalMarks: 15,
        startDate: ref.add(const Duration(days: 3)),
        dueDate: ref.add(const Duration(days: 8)),
        status: AssessmentStatus.published,
        submissionCount: 0,
        isDevelopmentFixture: true,
        updatedAt: ref.subtract(const Duration(days: 2)),
        questions: const [
          AssessmentQuestion(
            questionId: 'q-eig-1',
            type: QuestionType.multipleChoice,
            prompt:
                'An n x n matrix A is diagonalizable over R if and only if:',
            options: [
              'det(A) is non-zero',
              'It possesses n linearly independent eigenvectors',
              'All entries are positive',
              'Its trace equals zero',
            ],
            correctAnswer: '1',
            marks: 5,
            explanation:
                'Diagonalizability requires an eigenbasis of R^n, i.e., n linearly independent eigenvectors.',
          ),
          AssessmentQuestion(
            questionId: 'q-eig-2',
            type: QuestionType.trueFalse,
            prompt:
                'Distinct eigenvalues of a matrix always correspond to linearly independent eigenvectors.',
            options: ['True', 'False'],
            correctAnswer: '0',
            marks: 5,
            explanation:
                'Eigenvectors associated with distinct eigenvalues are guaranteed linearly independent.',
          ),
          AssessmentQuestion(
            questionId: 'q-eig-3',
            type: QuestionType.shortAnswer,
            prompt:
                'For a 2x2 matrix A, the sum of its eigenvalues equals which matrix scalar?',
            options: [],
            correctAnswer: 'Trace',
            marks: 5,
            explanation:
                'The sum of eigenvalues equals the trace (sum of main diagonal entries).',
          ),
        ],
      ),

      // Completed assessment (with historical student attempt)
      AssessmentDefinition(
        assessmentId: 'asm-data180-bias-var',
        title: 'Bias-Variance & Cross-Validation Diagnostic',
        description:
            'Diagnostic check on generalization error decomposition, overfitting, '
            'and k-fold model selection.',
        instructions:
            'Completed diagnostic assessment. Review previous attempt feedback and concept explanations.',
        courseId: 'data-180',
        courseCode: 'DATA 180',
        courseTitle: 'Statistical Learning Foundations',
        subject: 'Data Science',
        durationMinutes: 15,
        totalMarks: 10,
        startDate: ref.subtract(const Duration(days: 9)),
        dueDate: ref.subtract(const Duration(days: 2)),
        status: AssessmentStatus.completed,
        submissionCount: 41,
        isDevelopmentFixture: true,
        updatedAt: ref.subtract(const Duration(days: 2)),
        questions: const [
          AssessmentQuestion(
            questionId: 'q-bv-1',
            type: QuestionType.multipleChoice,
            prompt:
                'Increasing L2 regularization strength (lambda) typically causes:',
            options: [
              'Higher variance and lower bias',
              'Lower variance and higher bias',
              'Zero training error',
              'Higher model degrees of freedom',
            ],
            correctAnswer: '1',
            marks: 5,
            explanation:
                'Stronger shrinkage constrains parameter variance while introducing bias.',
          ),
          AssessmentQuestion(
            questionId: 'q-bv-2',
            type: QuestionType.trueFalse,
            prompt:
                'Cross-validation should wrap feature scaling inside each training fold to prevent data leakage.',
            options: ['True', 'False'],
            correctAnswer: '0',
            marks: 5,
            explanation:
                'Computing scaling statistics on held-out folds leaks distribution information.',
          ),
        ],
      ),

      // Expired unsubmitted assessment for Student "Expired" bucket coverage
      AssessmentDefinition(
        assessmentId: 'asm-cs204-heaps-expired',
        title: 'Priority Queues & Binary Heaps Warmup',
        description:
            'Closed warmup checking heapify complexity and priority queue invariants.',
        instructions: 'Submission window has closed.',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        courseTitle: 'Data Structures & Algorithms',
        subject: 'Computer Science',
        durationMinutes: 10,
        totalMarks: 5,
        startDate: ref.subtract(const Duration(days: 12)),
        dueDate: ref.subtract(const Duration(days: 3)),
        status: AssessmentStatus.published,
        submissionCount: 34,
        isDevelopmentFixture: true,
        updatedAt: ref.subtract(const Duration(days: 3)),
        questions: const [
          AssessmentQuestion(
            questionId: 'q-heap-1',
            type: QuestionType.multipleChoice,
            prompt: 'Building a binary heap from an unsorted array runs in:',
            options: ['O(n)', 'O(n log n)', 'O(log n)', 'O(n^2)'],
            correctAnswer: '0',
            marks: 5,
            explanation:
                'Bottom-up Floyd heapify achieves O(n) tight asymptotic complexity.',
          ),
        ],
      ),

      // Teacher Draft (hidden from students until published)
      AssessmentDefinition(
        assessmentId: 'asm-cs204-greedy-draft',
        title: 'Greedy Interval Scheduling & Huffman Coding',
        description:
            'Draft quiz covering exchange arguments and prefix-free optimal coding trees.',
        instructions:
            'Select the greedy rule carefully and verify counterexamples.',
        courseId: 'cs-204',
        courseCode: 'CS 204',
        courseTitle: 'Data Structures & Algorithms',
        subject: 'Computer Science',
        durationMinutes: 20,
        totalMarks: 10,
        startDate: ref.add(const Duration(days: 5)),
        dueDate: ref.add(const Duration(days: 10)),
        status: AssessmentStatus.draft,
        submissionCount: 0,
        isDevelopmentFixture: true,
        updatedAt: ref.subtract(const Duration(hours: 2)),
        questions: const [
          AssessmentQuestion(
            questionId: 'q-gr-1',
            type: QuestionType.multipleChoice,
            prompt:
                'Which greedy rule maximizes the number of non-overlapping intervals scheduled?',
            options: [
              'Earliest start time first',
              'Shortest duration first',
              'Earliest finish time first',
              'Fewest conflicts first',
            ],
            correctAnswer: '2',
            marks: 5,
            explanation:
                'Earliest finish time leaves maximum remaining room for subsequent intervals.',
          ),
          AssessmentQuestion(
            questionId: 'q-gr-2',
            type: QuestionType.trueFalse,
            prompt:
                'A Huffman code guarantees no codeword is a prefix of another codeword.',
            options: ['True', 'False'],
            correctAnswer: '0',
            marks: 5,
            explanation:
                'All symbols reside strictly at leaf nodes, producing a prefix-free binary tree.',
          ),
        ],
      ),
    ];
  }

  static List<AssessmentAttemptResult> buildInitialHistory({DateTime? now}) {
    final ref = now ?? DateTime.now();
    return [
      AssessmentAttemptResult(
        attemptId: 'att-hist-bias-var',
        assessmentId: 'asm-data180-bias-var',
        assessmentTitle: 'Bias-Variance & Cross-Validation Diagnostic',
        courseCode: 'DATA 180',
        courseTitle: 'Statistical Learning Foundations',
        submittedAt: ref.subtract(const Duration(days: 3)),
        scoreEarned: 10,
        totalMarks: 10,
        isSimulatedGrading: true,
        feedback: const [
          QuestionFeedbackItem(
            questionId: 'q-bv-1',
            type: QuestionType.multipleChoice,
            prompt:
                'Increasing L2 regularization strength (lambda) typically causes:',
            marksEarned: 5,
            maxMarks: 5,
            submittedAnswerDisplay: 'Lower variance and higher bias',
            correctAnswerDisplay: 'Lower variance and higher bias',
            isCorrect: true,
            explanation:
                'Stronger shrinkage constrains parameter variance while introducing bias.',
          ),
          QuestionFeedbackItem(
            questionId: 'q-bv-2',
            type: QuestionType.trueFalse,
            prompt:
                'Cross-validation should wrap feature scaling inside each training fold to prevent data leakage.',
            marksEarned: 5,
            maxMarks: 5,
            submittedAnswerDisplay: 'True',
            correctAnswerDisplay: 'True',
            isCorrect: true,
            explanation:
                'Computing scaling statistics on held-out folds leaks distribution information.',
          ),
        ],
      ),
    ];
  }
}
