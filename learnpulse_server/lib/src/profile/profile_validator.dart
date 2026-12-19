/// Validated, normalized student profile input ready for persistence.
class ValidatedStudentProfileInput {
  final String displayName;
  final String? institution;
  final String? program;
  final int? yearOfStudy;

  const ValidatedStudentProfileInput({
    required this.displayName,
    required this.institution,
    required this.program,
    required this.yearOfStudy,
  });
}

/// Pure Dart validator for student profile onboarding and update payloads.
///
/// Kept free of generated Serverpod dependencies so validation rules can be
/// unit-tested directly without database or codegen runtime dependencies.
abstract final class ProfileValidator {
  static const int minDisplayNameLength = 2;
  static const int maxDisplayNameLength = 80;
  static const int maxInstitutionLength = 120;
  static const int maxProgramLength = 120;
  static const int minYearOfStudy = 1;
  static const int maxYearOfStudy = 10;

  static final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');

  /// Validates and normalizes student profile fields.
  ///
  /// Throws a [FormatException] with a safe user-facing message when any field
  /// violates length, range, or character constraints.
  static ValidatedStudentProfileInput validate({
    required String displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
  }) {
    final normalizedDisplayName = displayName.trim();
    if (normalizedDisplayName.length < minDisplayNameLength ||
        normalizedDisplayName.length > maxDisplayNameLength) {
      throw const FormatException(
        'Display name must be between 2 and 80 characters.',
      );
    }
    if (_controlChars.hasMatch(normalizedDisplayName)) {
      throw const FormatException(
        'Display name contains unsupported control characters.',
      );
    }

    final normalizedInstitution = _validateOptionalText(
      institution,
      fieldName: 'Institution',
      maxLength: maxInstitutionLength,
    );
    final normalizedProgram = _validateOptionalText(
      program,
      fieldName: 'Program',
      maxLength: maxProgramLength,
    );

    if (yearOfStudy != null &&
        (yearOfStudy < minYearOfStudy || yearOfStudy > maxYearOfStudy)) {
      throw const FormatException(
        'Year of study must be between 1 and 10.',
      );
    }

    return ValidatedStudentProfileInput(
      displayName: normalizedDisplayName,
      institution: normalizedInstitution,
      program: normalizedProgram,
      yearOfStudy: yearOfStudy,
    );
  }

  static String? _validateOptionalText(
    String? value, {
    required String fieldName,
    required int maxLength,
  }) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxLength) {
      throw FormatException(
        '$fieldName must be at most $maxLength characters.',
      );
    }
    if (_controlChars.hasMatch(trimmed)) {
      throw FormatException(
        '$fieldName contains unsupported control characters.',
      );
    }
    return trimmed;
  }
}
