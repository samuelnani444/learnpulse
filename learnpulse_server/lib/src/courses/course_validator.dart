/// Validated, normalized input for creating or updating a course.
class ValidatedCourseInput {
  final String code;
  final String title;
  final String? description;
  final String? instructorDisplayName;

  const ValidatedCourseInput({
    required this.code,
    required this.title,
    required this.description,
    required this.instructorDisplayName,
  });
}

/// Validated, normalized input for creating or updating a subject.
class ValidatedSubjectInput {
  final String code;
  final String title;
  final String? description;
  final int sortOrder;

  const ValidatedSubjectInput({
    required this.code,
    required this.title,
    required this.description,
    required this.sortOrder,
  });
}

/// Pure Dart validator for course, subject, and UUID inputs.
///
/// Kept independent of generated Serverpod classes so validation logic is
/// directly unit-testable without database or codegen dependencies.
abstract final class CourseValidator {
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

  /// Validates canonical UUID format and returns the lowercase string.
  static String validateUuid(String raw, {required String fieldName}) {
    final trimmed = raw.trim();
    if (!_uuidPattern.hasMatch(trimmed)) {
      throw FormatException('$fieldName must be a valid UUID.');
    }
    return trimmed.toLowerCase();
  }

  /// Validates and normalizes course fields.
  static ValidatedCourseInput validateCourse({
    required String code,
    required String title,
    String? description,
    String? instructorDisplayName,
  }) {
    final normalizedCode = _validateCode(code, fieldName: 'Course code');
    final normalizedTitle = _validateSingleLine(
      title,
      fieldName: 'Course title',
      minLength: minCourseTitleLength,
      maxLength: maxTitleLength,
    );
    final normalizedDescription = _validateDescription(description);
    final normalizedInstructor = _validateOptionalSingleLine(
      instructorDisplayName,
      fieldName: 'Instructor display name',
      minLength: minInstructorNameLength,
      maxLength: maxInstructorNameLength,
    );

    return ValidatedCourseInput(
      code: normalizedCode,
      title: normalizedTitle,
      description: normalizedDescription,
      instructorDisplayName: normalizedInstructor,
    );
  }

  /// Validates and normalizes subject fields.
  static ValidatedSubjectInput validateSubject({
    required String code,
    required String title,
    String? description,
    required int sortOrder,
  }) {
    final normalizedCode = _validateCode(code, fieldName: 'Subject code');
    final normalizedTitle = _validateSingleLine(
      title,
      fieldName: 'Subject title',
      minLength: minSubjectTitleLength,
      maxLength: maxTitleLength,
    );
    final normalizedDescription = _validateDescription(description);
    if (sortOrder < minSortOrder || sortOrder > maxSortOrder) {
      throw const FormatException(
        'Sort order must be between 0 and 1000.',
      );
    }

    return ValidatedSubjectInput(
      code: normalizedCode,
      title: normalizedTitle,
      description: normalizedDescription,
      sortOrder: sortOrder,
    );
  }

  static String _validateCode(String value, {required String fieldName}) {
    final normalized = value.trim().toUpperCase();
    if (normalized.length < minCodeLength ||
        normalized.length > maxCodeLength) {
      throw FormatException(
        '$fieldName must be between $minCodeLength and $maxCodeLength characters.',
      );
    }
    if (!_codePattern.hasMatch(normalized)) {
      throw FormatException(
        '$fieldName may contain only letters, numbers, hyphens, and underscores.',
      );
    }
    return normalized;
  }

  static String _validateSingleLine(
    String value, {
    required String fieldName,
    required int minLength,
    required int maxLength,
  }) {
    final trimmed = value.trim();
    if (trimmed.length < minLength || trimmed.length > maxLength) {
      throw FormatException(
        '$fieldName must be between $minLength and $maxLength characters.',
      );
    }
    if (_singleLineControlChars.hasMatch(trimmed)) {
      throw FormatException(
        '$fieldName contains unsupported control characters.',
      );
    }
    return trimmed;
  }

  static String? _validateOptionalSingleLine(
    String? value, {
    required String fieldName,
    required int minLength,
    required int maxLength,
  }) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return _validateSingleLine(
      trimmed,
      fieldName: fieldName,
      minLength: minLength,
      maxLength: maxLength,
    );
  }

  static String? _validateDescription(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxDescriptionLength) {
      throw const FormatException(
        'Description must be at most 1000 characters.',
      );
    }
    if (_multiLineControlChars.hasMatch(trimmed)) {
      throw const FormatException(
        'Description contains unsupported control characters.',
      );
    }
    return trimmed;
  }
}
