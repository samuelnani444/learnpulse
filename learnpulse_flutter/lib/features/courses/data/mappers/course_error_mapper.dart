import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;

import '../../domain/models/course_models.dart';

/// Maps Serverpod course, enrollment, authorization, and network exceptions
/// into safe [CourseRepositoryException] instances.
abstract final class CourseErrorMapper {
  static CourseRepositoryException map(Object error) {
    if (error is CourseRepositoryException) {
      return error;
    }

    if (error is ServerpodClientUnauthorized) {
      return const CourseRepositoryException(
        kind: CourseFailureKind.unauthorized,
        userMessage: 'Your session has expired. Please sign in again.',
      );
    }

    if (error is CourseException) {
      final kind = switch (error.reason) {
        CourseErrorReason.invalidInput => CourseFailureKind.invalidInput,
        CourseErrorReason.notFound => CourseFailureKind.notFound,
        CourseErrorReason.alreadyExists => CourseFailureKind.alreadyExists,
        CourseErrorReason.forbidden => CourseFailureKind.forbidden,
        CourseErrorReason.unpublished => CourseFailureKind.unpublished,
        CourseErrorReason.invalidState => CourseFailureKind.invalidState,
      };
      return CourseRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : _defaultMessageForKind(kind),
      );
    }

    if (error is FormatException) {
      return CourseRepositoryException(
        kind: CourseFailureKind.invalidInput,
        userMessage: error.message,
      );
    }

    if (error is TimeoutException) {
      return const CourseRepositoryException(
        kind: CourseFailureKind.network,
        userMessage:
            'The server took too long to respond. Please check your connection and try again.',
      );
    }

    if (error is ServerpodClientNetworkException) {
      return const CourseRepositoryException(
        kind: CourseFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check that the backend is running and try again.',
      );
    }

    if (error is ServerpodClientException) {
      return CourseRepositoryException(
        kind: CourseFailureKind.unexpected,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to complete the course request right now.',
      );
    }

    final text = error.toString().toLowerCase();
    if (text.contains('socketexception') ||
        text.contains('clientexception') ||
        text.contains('failed host lookup') ||
        text.contains('connection refused') ||
        text.contains('xmlhttprequest error')) {
      return const CourseRepositoryException(
        kind: CourseFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check that the backend is running and try again.',
      );
    }

    return const CourseRepositoryException(
      kind: CourseFailureKind.unexpected,
      userMessage: 'Unable to complete the course request right now.',
    );
  }

  static String _defaultMessageForKind(CourseFailureKind kind) {
    return switch (kind) {
      CourseFailureKind.invalidInput =>
        'Please check the course details and try again.',
      CourseFailureKind.notFound => 'The requested course was not found.',
      CourseFailureKind.alreadyExists =>
        'A duplicate course or enrollment already exists.',
      CourseFailureKind.forbidden =>
        'You are not authorized to access or modify this course.',
      CourseFailureKind.unpublished =>
        'This course is not currently published for enrollment.',
      CourseFailureKind.invalidState =>
        'This course action is not valid in the current state.',
      CourseFailureKind.unauthorized =>
        'Your session has expired. Please sign in again.',
      CourseFailureKind.network =>
        'Network error communicating with LearnPulse.',
      CourseFailureKind.unexpected =>
        'Unable to complete the course request right now.',
    };
  }
}
