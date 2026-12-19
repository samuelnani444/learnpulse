import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart'
    show
        ConceptErrorReason,
        ConceptException,
        CourseErrorReason,
        CourseException,
        DocumentErrorReason,
        DocumentException,
        ServerpodClientException,
        ServerpodClientNetworkException,
        ServerpodClientUnauthorized;

import '../../domain/models/materials_error.dart';

/// Maps Serverpod document, concept, course, authorization, and network
/// errors into safe [MaterialsRepositoryException] instances.
abstract final class MaterialsErrorMapper {
  static MaterialsRepositoryException map(Object error) {
    if (error is MaterialsRepositoryException) {
      return error;
    }

    if (error is ServerpodClientUnauthorized) {
      return const MaterialsRepositoryException(
        kind: MaterialsFailureKind.unauthorized,
        userMessage: 'Your session has expired. Please sign in again.',
      );
    }

    if (error is DocumentException) {
      final kind = switch (error.reason) {
        DocumentErrorReason.invalidInput => MaterialsFailureKind.invalidInput,
        DocumentErrorReason.notFound => MaterialsFailureKind.notFound,
        DocumentErrorReason.alreadyExists => MaterialsFailureKind.alreadyExists,
        DocumentErrorReason.forbidden => MaterialsFailureKind.forbidden,
        DocumentErrorReason.invalidFile => MaterialsFailureKind.invalidFile,
        DocumentErrorReason.invalidState => MaterialsFailureKind.invalidState,
        DocumentErrorReason.storageError => MaterialsFailureKind.storageError,
        DocumentErrorReason.extractionFailed =>
          MaterialsFailureKind.extractionFailed,
      };
      return MaterialsRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to complete the document request right now.',
        cause: error,
      );
    }

    if (error is ConceptException) {
      final kind = switch (error.reason) {
        ConceptErrorReason.invalidInput => MaterialsFailureKind.invalidInput,
        ConceptErrorReason.notFound => MaterialsFailureKind.notFound,
        ConceptErrorReason.alreadyExists => MaterialsFailureKind.alreadyExists,
        ConceptErrorReason.forbidden => MaterialsFailureKind.forbidden,
        ConceptErrorReason.invalidState => MaterialsFailureKind.invalidState,
        ConceptErrorReason.cycleDetected => MaterialsFailureKind.invalidState,
        ConceptErrorReason.llmError => MaterialsFailureKind.extractionFailed,
      };
      return MaterialsRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to complete the concept operation right now.',
        cause: error,
      );
    }

    if (error is CourseException) {
      final kind = switch (error.reason) {
        CourseErrorReason.invalidInput => MaterialsFailureKind.invalidInput,
        CourseErrorReason.notFound => MaterialsFailureKind.notFound,
        CourseErrorReason.forbidden => MaterialsFailureKind.forbidden,
        CourseErrorReason.alreadyExists => MaterialsFailureKind.alreadyExists,
        CourseErrorReason.unpublished ||
        CourseErrorReason.invalidState => MaterialsFailureKind.invalidState,
      };
      return MaterialsRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to access the requested course.',
        cause: error,
      );
    }

    if (error is FormatException) {
      return MaterialsRepositoryException(
        kind: MaterialsFailureKind.invalidInput,
        userMessage: error.message,
        cause: error,
      );
    }

    if (error is TimeoutException) {
      return const MaterialsRepositoryException(
        kind: MaterialsFailureKind.network,
        userMessage:
            'The server took too long to respond. Please check your connection and try again.',
      );
    }

    if (error is ServerpodClientNetworkException) {
      return const MaterialsRepositoryException(
        kind: MaterialsFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check that the backend is running and try again.',
      );
    }

    if (error is ServerpodClientException) {
      final trimmed = error.message.trim();
      return MaterialsRepositoryException(
        kind: MaterialsFailureKind.server,
        userMessage: trimmed.isNotEmpty
            ? trimmed
            : 'A server error occurred while accessing learning materials.',
        cause: error,
      );
    }

    final text = error.toString().toLowerCase();
    if (text.contains('socketexception') ||
        text.contains('clientexception') ||
        text.contains('failed host lookup') ||
        text.contains('xmlhttprequest')) {
      return const MaterialsRepositoryException(
        kind: MaterialsFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check your connection and try again.',
      );
    }

    return MaterialsRepositoryException(
      kind: MaterialsFailureKind.unknown,
      userMessage: 'Unable to load learning materials right now.',
      cause: error,
    );
  }
}
