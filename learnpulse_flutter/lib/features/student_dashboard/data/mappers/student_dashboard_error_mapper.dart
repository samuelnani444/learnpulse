import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart'
    show
        CourseErrorReason,
        CourseException,
        DashboardErrorReason,
        DashboardException,
        ProfileErrorReason,
        ProfileException,
        ServerpodClientException,
        ServerpodClientNetworkException,
        ServerpodClientUnauthorized;

import '../../domain/models/student_dashboard_error.dart';

/// Maps Serverpod dashboard, course, profile, authorization, and network
/// exceptions into safe [StudentDashboardRepositoryException] instances.
abstract final class StudentDashboardErrorMapper {
  static StudentDashboardRepositoryException map(Object error) {
    if (error is StudentDashboardRepositoryException) {
      return error;
    }

    if (error is ServerpodClientUnauthorized) {
      return const StudentDashboardRepositoryException(
        kind: DashboardFailureKind.unauthorized,
        userMessage: 'Your session has expired. Please sign in again.',
      );
    }

    if (error is DashboardException) {
      final kind = switch (error.reason) {
        DashboardErrorReason.invalidInput => DashboardFailureKind.invalidInput,
        DashboardErrorReason.forbidden => DashboardFailureKind.forbidden,
      };
      return StudentDashboardRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to load student dashboard data right now.',
      );
    }

    if (error is CourseException) {
      final kind = switch (error.reason) {
        CourseErrorReason.invalidInput => DashboardFailureKind.invalidInput,
        CourseErrorReason.notFound => DashboardFailureKind.notFound,
        CourseErrorReason.forbidden => DashboardFailureKind.forbidden,
        CourseErrorReason.alreadyExists ||
        CourseErrorReason.unpublished ||
        CourseErrorReason.invalidState => DashboardFailureKind.unexpected,
      };
      return StudentDashboardRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to load course details right now.',
      );
    }

    if (error is ProfileException) {
      final kind = switch (error.reason) {
        ProfileErrorReason.invalidInput => DashboardFailureKind.invalidInput,
        ProfileErrorReason.notFound => DashboardFailureKind.notFound,
        ProfileErrorReason.forbidden => DashboardFailureKind.forbidden,
        ProfileErrorReason.alreadyExists => DashboardFailureKind.unexpected,
      };
      return StudentDashboardRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to load student profile details right now.',
      );
    }

    if (error is FormatException) {
      return StudentDashboardRepositoryException(
        kind: DashboardFailureKind.invalidInput,
        userMessage: error.message,
      );
    }

    if (error is TimeoutException) {
      return const StudentDashboardRepositoryException(
        kind: DashboardFailureKind.network,
        userMessage:
            'The server took too long to respond. Please check your connection and try again.',
      );
    }

    if (error is ServerpodClientNetworkException) {
      return const StudentDashboardRepositoryException(
        kind: DashboardFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check that the backend is running and try again.',
      );
    }

    if (error is ServerpodClientException) {
      return const StudentDashboardRepositoryException(
        kind: DashboardFailureKind.unexpected,
        userMessage:
            'Unable to load student dashboard data right now. Please try again.',
      );
    }

    final text = error.toString().toLowerCase();
    if (text.contains('socketexception') ||
        text.contains('clientexception') ||
        text.contains('failed host lookup') ||
        text.contains('connection refused') ||
        text.contains('xmlhttprequest error')) {
      return const StudentDashboardRepositoryException(
        kind: DashboardFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check that the backend is running and try again.',
      );
    }

    return const StudentDashboardRepositoryException(
      kind: DashboardFailureKind.unexpected,
      userMessage:
          'Unable to load student dashboard data right now. Please try again.',
    );
  }
}
