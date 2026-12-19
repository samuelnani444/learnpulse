import '../models/course_models.dart';

/// Client-side course & subject validator aligned with backend `CourseValidator`.
abstract final class CourseInputValidator {
  static const int minCodeLength = 2;
  static const int maxCodeLength = 24;
  static const int minCourseTitleLength = 3;
  static const int minSubjectTitleLength = 2;
  static const int maxTitleLength = 120;
  static const int maxDescriptionLength = 1000;
  static const int minInstructorNameLength = 2;
  static const int maxInstructorNameLength = 80;
  static const int minSortOrder = 0;
  static const int maxSortOrder = 1000;

  static final RegExp _codePattern = RegExp(r'^[A-Z0-9][A-Z0-9_-]*$');
  static final RegExp _singleLineControlChars = RegExp(r'[\x00-\x1F\x7F]');
  static final RegExp _multiLineControlChars = RegExp(
    r'[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]',
  );
  static final RegExp _uuidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  static String? validateUuid(String raw, {required String fieldName}) {
    final trimmed = raw.trim();
    if (!_uuidPattern.hasMatch(trimmed)) {
      return '$fieldName must be a valid UUID.';
    }
    return null;
  }

  static String? validateCode(String? raw, {required String fieldName}) {
    final normalized = (raw ?? '').trim().toUpperCase();
    if (normalized.length < minCodeLength ||
        normalized.length > maxCodeLength) {
      return '$fieldName must be between $minCodeLength and $maxCodeLength characters.';
    }
    if (!_codePattern.hasMatch(normalized)) {
      return '$fieldName may contain only letters, numbers, hyphens, and underscores.';
    }
    return null;
  }

  static String? validateCourseTitle(String? raw) => _validateSingleLine(
    raw,
    fieldName: 'Course title',
    minLength: minCourseTitleLength,
    maxLength: maxTitleLength,
  );

  static String? validateSubjectTitle(String? raw) => _validateSingleLine(
    raw,
    fieldName: 'Subject title',
    minLength: minSubjectTitleLength,
    maxLength: maxTitleLength,
  );

  static String? validateDescription(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxDescriptionLength) {
      return 'Description must be at most $maxDescriptionLength characters.';
    }
    if (_multiLineControlChars.hasMatch(trimmed)) {
      return 'Description contains unsupported control characters.';
    }
    return null;
  }

  static String? validateInstructorDisplayName(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return _validateSingleLine(
      trimmed,
      fieldName: 'Instructor display name',
      minLength: minInstructorNameLength,
      maxLength: maxInstructorNameLength,
    );
  }

  static String? validateSortOrder(String? raw) {
    final trimmed = (raw ?? '').trim();
    if (trimmed.isEmpty) return 'Sort order is required.';
    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < minSortOrder || parsed > maxSortOrder) {
      return 'Sort order must be between $minSortOrder and $maxSortOrder.';
    }
    return null;
  }

  /// Normalizes and validates [CourseFormInput], throwing [FormatException]
  /// if any field is invalid.
  static CourseFormInput normalizeAndValidateCourse(CourseFormInput input) {
    final codeError = validateCode(input.code, fieldName: 'Course code');
    if (codeError != null) throw FormatException(codeError);

    final titleError = validateCourseTitle(input.title);
    if (titleError != null) throw FormatException(titleError);

    final descriptionError = validateDescription(input.description);
    if (descriptionError != null) throw FormatException(descriptionError);

    final instructorError = validateInstructorDisplayName(
      input.instructorDisplayName,
    );
    if (instructorError != null) throw FormatException(instructorError);

    final trimmedDescription = input.description?.trim();
    final trimmedInstructor = input.instructorDisplayName?.trim();

    return CourseFormInput(
      code: input.code.trim().toUpperCase(),
      title: input.title.trim(),
      description: (trimmedDescription == null || trimmedDescription.isEmpty)
          ? null
          : trimmedDescription,
      instructorDisplayName:
          (trimmedInstructor == null || trimmedInstructor.isEmpty)
          ? null
          : trimmedInstructor,
    );
  }

  /// Normalizes and validates [SubjectFormInput], throwing [FormatException]
  /// if any field is invalid.
  static SubjectFormInput normalizeAndValidateSubject(SubjectFormInput input) {
    final codeError = validateCode(input.code, fieldName: 'Subject code');
    if (codeError != null) throw FormatException(codeError);

    final titleError = validateSubjectTitle(input.title);
    if (titleError != null) throw FormatException(titleError);

    final descriptionError = validateDescription(input.description);
    if (descriptionError != null) throw FormatException(descriptionError);

    if (input.sortOrder < minSortOrder || input.sortOrder > maxSortOrder) {
      throw const FormatException(
        'Sort order must be between $minSortOrder and $maxSortOrder.',
      );
    }

    final trimmedDescription = input.description?.trim();
    return SubjectFormInput(
      code: input.code.trim().toUpperCase(),
      title: input.title.trim(),
      description: (trimmedDescription == null || trimmedDescription.isEmpty)
          ? null
          : trimmedDescription,
      sortOrder: input.sortOrder,
    );
  }

  static String? _validateSingleLine(
    String? raw, {
    required String fieldName,
    required int minLength,
    required int maxLength,
  }) {
    final trimmed = (raw ?? '').trim();
    if (trimmed.length < minLength || trimmed.length > maxLength) {
      return '$fieldName must be between $minLength and $maxLength characters.';
    }
    if (_singleLineControlChars.hasMatch(trimmed)) {
      return '$fieldName contains unsupported control characters.';
    }
    return null;
  }
}
