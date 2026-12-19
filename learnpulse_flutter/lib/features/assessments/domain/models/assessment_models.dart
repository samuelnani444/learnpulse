import 'package:flutter/foundation.dart';

/// Lifecycle status of a teacher-authored assessment.
enum AssessmentStatus {
  draft('Draft'),
  published('Published'),
  completed('Completed');

  const AssessmentStatus(this.label);

  final String label;
}

/// Student-facing availability bucket for an assessment.
enum StudentAssessmentBucket {
  available('Available'),
  upcoming('Upcoming'),
  completed('Completed'),
  expired('Expired');

  const StudentAssessmentBucket(this.label);

  final String label;
}

/// Supported question formats in the assessment builder and runner.
enum QuestionType {
  multipleChoice('Multiple Choice'),
  trueFalse('True / False'),
  shortAnswer('Short Answer');

  const QuestionType(this.label);

  final String label;
}

/// Course metadata used for assessment association and filtering.
@immutable
class AssessmentCourseOption {
  const AssessmentCourseOption({
    required this.courseId,
    required this.code,
    required this.title,
    required this.subject,
  });

  final String courseId;
  final String code;
  final String title;
  final String subject;
}

/// Full question definition visible only in teacher authoring/preview and
/// post-submission review (never leaked to active student attempts).
@immutable
class AssessmentQuestion {
  const AssessmentQuestion({
    required this.questionId,
    required this.type,
    required this.prompt,
    required this.options,
    required this.correctAnswer,
    required this.marks,
    this.explanation,
  });

  final String questionId;
  final QuestionType type;
  final String prompt;

  /// For MCQ: option labels. For True/False: `['True', 'False']`. Empty for Short Answer.
  final List<String> options;

  /// For MCQ/TrueFalse: zero-based option index as string (e.g., `'0'`).
  /// For Short Answer: canonical answer text for simulated comparison.
  final String correctAnswer;

  final int marks;
  final String? explanation;

  String get correctAnswerDisplay {
    if (type == QuestionType.shortAnswer) return correctAnswer;
    final idx = int.tryParse(correctAnswer);
    if (idx != null && idx >= 0 && idx < options.length) {
      return options[idx];
    }
    return correctAnswer;
  }

  AssessmentQuestion copyWith({
    String? questionId,
    QuestionType? type,
    String? prompt,
    List<String>? options,
    String? correctAnswer,
    int? marks,
    String? explanation,
    bool clearExplanation = false,
  }) {
    return AssessmentQuestion(
      questionId: questionId ?? this.questionId,
      type: type ?? this.type,
      prompt: prompt ?? this.prompt,
      options: options ?? this.options,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      marks: marks ?? this.marks,
      explanation: clearExplanation ? null : (explanation ?? this.explanation),
    );
  }
}

/// Complete teacher-managed assessment entity.
@immutable
class AssessmentDefinition {
  const AssessmentDefinition({
    required this.assessmentId,
    required this.title,
    required this.description,
    required this.instructions,
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.subject,
    required this.durationMinutes,
    required this.totalMarks,
    required this.startDate,
    required this.dueDate,
    required this.status,
    required this.questions,
    required this.isDevelopmentFixture,
    this.submissionCount = 0,
    this.updatedAt,
  });

  final String assessmentId;
  final String title;
  final String description;
  final String instructions;
  final String courseId;
  final String courseCode;
  final String courseTitle;
  final String subject;
  final int durationMinutes;
  final int totalMarks;
  final DateTime startDate;
  final DateTime dueDate;
  final AssessmentStatus status;
  final List<AssessmentQuestion> questions;
  final bool isDevelopmentFixture;
  final int submissionCount;
  final DateTime? updatedAt;

  int get computedQuestionMarks =>
      questions.fold<int>(0, (sum, q) => sum + q.marks);

  AssessmentDefinition copyWith({
    String? assessmentId,
    String? title,
    String? description,
    String? instructions,
    String? courseId,
    String? courseCode,
    String? courseTitle,
    String? subject,
    int? durationMinutes,
    int? totalMarks,
    DateTime? startDate,
    DateTime? dueDate,
    AssessmentStatus? status,
    List<AssessmentQuestion>? questions,
    bool? isDevelopmentFixture,
    int? submissionCount,
    DateTime? updatedAt,
  }) {
    return AssessmentDefinition(
      assessmentId: assessmentId ?? this.assessmentId,
      title: title ?? this.title,
      description: description ?? this.description,
      instructions: instructions ?? this.instructions,
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      courseTitle: courseTitle ?? this.courseTitle,
      subject: subject ?? this.subject,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      totalMarks: totalMarks ?? this.totalMarks,
      startDate: startDate ?? this.startDate,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      questions: questions ?? this.questions,
      isDevelopmentFixture: isDevelopmentFixture ?? this.isDevelopmentFixture,
      submissionCount: submissionCount ?? this.submissionCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Overview counts shown at the top of the Teacher Assessments dashboard.
@immutable
class TeacherAssessmentsMetrics {
  const TeacherAssessmentsMetrics({
    required this.totalAssessments,
    required this.publishedAssessments,
    required this.draftAssessments,
    required this.completedAssessments,
  });

  final int totalAssessments;
  final int publishedAssessments;
  final int draftAssessments;
  final int completedAssessments;

  factory TeacherAssessmentsMetrics.fromAssessments(
    List<AssessmentDefinition> assessments,
  ) {
    var published = 0;
    var draft = 0;
    var completed = 0;

    for (final item in assessments) {
      switch (item.status) {
        case AssessmentStatus.published:
          published += 1;
        case AssessmentStatus.draft:
          draft += 1;
        case AssessmentStatus.completed:
          completed += 1;
      }
    }

    return TeacherAssessmentsMetrics(
      totalAssessments: assessments.length,
      publishedAssessments: published,
      draftAssessments: draft,
      completedAssessments: completed,
    );
  }
}

/// Student-safe question projection containing zero answer keys or rubrics.
@immutable
class StudentQuestionItem {
  const StudentQuestionItem({
    required this.questionId,
    required this.type,
    required this.prompt,
    required this.options,
    required this.marks,
  });

  final String questionId;
  final QuestionType type;
  final String prompt;
  final List<String> options;
  final int marks;
}

/// Student-facing summary for available, upcoming, completed, or expired assessments.
@immutable
class StudentAssessmentSummary {
  const StudentAssessmentSummary({
    required this.assessmentId,
    required this.title,
    required this.description,
    required this.instructions,
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.subject,
    required this.durationMinutes,
    required this.totalMarks,
    required this.questionCount,
    required this.startDate,
    required this.dueDate,
    required this.bucket,
    required this.isDevelopmentFixture,
    this.latestAttempt,
  });

  final String assessmentId;
  final String title;
  final String description;
  final String instructions;
  final String courseId;
  final String courseCode;
  final String courseTitle;
  final String subject;
  final int durationMinutes;
  final int totalMarks;
  final int questionCount;
  final DateTime startDate;
  final DateTime dueDate;
  final StudentAssessmentBucket bucket;
  final bool isDevelopmentFixture;
  final AssessmentAttemptResult? latestAttempt;
}

/// Active student assessment attempt session (answer keys intentionally omitted).
@immutable
class StudentAssessmentSession {
  const StudentAssessmentSession({
    required this.assessment,
    required this.questions,
    required this.startedAt,
  });

  final StudentAssessmentSummary assessment;
  final List<StudentQuestionItem> questions;
  final DateTime startedAt;
}

/// Graded feedback for one question returned strictly after submission.
@immutable
class QuestionFeedbackItem {
  const QuestionFeedbackItem({
    required this.questionId,
    required this.type,
    required this.prompt,
    required this.marksEarned,
    required this.maxMarks,
    required this.submittedAnswerDisplay,
    required this.correctAnswerDisplay,
    required this.isCorrect,
    this.explanation,
  });

  final String questionId;
  final QuestionType type;
  final String prompt;
  final int marksEarned;
  final int maxMarks;
  final String submittedAnswerDisplay;
  final String correctAnswerDisplay;
  final bool isCorrect;
  final String? explanation;
}

/// Authoritative (or simulated development) attempt grading summary.
@immutable
class AssessmentAttemptResult {
  const AssessmentAttemptResult({
    required this.attemptId,
    required this.assessmentId,
    required this.assessmentTitle,
    required this.courseCode,
    required this.courseTitle,
    required this.submittedAt,
    required this.scoreEarned,
    required this.totalMarks,
    required this.isSimulatedGrading,
    required this.feedback,
  });

  final String attemptId;
  final String assessmentId;
  final String assessmentTitle;
  final String courseCode;
  final String courseTitle;
  final DateTime submittedAt;
  final int scoreEarned;
  final int totalMarks;
  final bool isSimulatedGrading;
  final List<QuestionFeedbackItem> feedback;

  double get percentage =>
      totalMarks <= 0 ? 0 : (scoreEarned / totalMarks) * 100;
}
