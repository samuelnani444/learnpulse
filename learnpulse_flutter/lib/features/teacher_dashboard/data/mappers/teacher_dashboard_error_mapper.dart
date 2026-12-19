import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart'
    show
        CourseErrorReason,
        CourseException,
        ServerpodClientException,
        ServerpodClientNetworkException,
        ServerpodClientUnauthorized,
        TeacherAnalyticsErrorReason,
        TeacherAnalyticsException;

import '../../domain/models/teacher_dashboard_error.dart';

/// Maps Serverpod teacher analytics, course, authorization, and network
/// exceptions into safe [TeacherDashboardRepositoryException] instances.
abstract final class TeacherDashboardErrorMapper {
  static TeacherDashboardRepositoryException map(Object error) {
    if (error is TeacherDashboardRepositoryException) {
      return error;
    }

    if (error is ServerpodClientUnauthorized) {
      return const TeacherDashboardRepositoryException(
        kind: TeacherDashboardFailureKind.unauthorized,
        userMessage: 'Your session has expired. Please sign in again.',
        cause: null,
      );
    }

    if (error is TeacherAnalyticsException) {
      final kind = switch (error.reason) {
        TeacherAnalyticsErrorReason.forbidden =>
          TeacherDashboardFailureKind.forbidden,
        TeacherAnalyticsErrorReason.notFound =>
          TeacherDashboardFailureKind.notFound,
        TeacherAnalyticsErrorReason.invalidInput =>
          TeacherDashboardFailureKind.invalidInput,
      };
      return TeacherDashboardRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to load teacher analytics right now.',
        cause: error,
      );
    }

    if (error is CourseException) {
      final kind = switch (error.reason) {
        CourseErrorReason.invalidInput =>
          TeacherDashboardFailureKind.invalidInput,
        CourseErrorReason.notFound => TeacherDashboardFailureKind.notFound,
        CourseErrorReason.forbidden => TeacherDashboardFailureKind.forbidden,
        CourseErrorReason.alreadyExists ||
        CourseErrorReason.unpublished ||
        CourseErrorReason.invalidState => TeacherDashboardFailureKind.server,
      };
      return TeacherDashboardRepositoryException(
        kind: kind,
        userMessage: error.message.trim().isNotEmpty
            ? error.message
            : 'Unable to load course analytics right now.',
        cause: error,
      );
    }

    if (error is FormatException) {
      return TeacherDashboardRepositoryException(
        kind: TeacherDashboardFailureKind.invalidInput,
        userMessage: error.message,
        cause: error,
      );
    }

    if (error is TimeoutException) {
      return const TeacherDashboardRepositoryException(
        kind: TeacherDashboardFailureKind.network,
        userMessage:
            'The server took too long to respond. Please check your connection and try again.',
      );
    }

    if (error is ServerpodClientNetworkException) {
      return const TeacherDashboardRepositoryException(
        kind: TeacherDashboardFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check that the backend is running and try again.',
      );
    }

    if (error is ServerpodClientException) {
      final trimmed = error.message.trim();
      return TeacherDashboardRepositoryException(
        kind: TeacherDashboardFailureKind.server,
        userMessage: trimmed.isNotEmpty
            ? trimmed
            : 'Unable to load teacher analytics right now. Please try again.',
        cause: error,
      );
    }

    final text = error.toString().toLowerCase();
    if (text.contains('socketexception') ||
        text.contains('failed host lookup') ||
        text.contains('xmlhttprequest') ||
        text.contains('clientexception')) {
      return const TeacherDashboardRepositoryException(
        kind: TeacherDashboardFailureKind.network,
        userMessage:
            'Cannot reach the LearnPulse server. Check your connection and try again.',
      );
    }

    return TeacherDashboardRepositoryException(
      kind: TeacherDashboardFailureKind.unknown,
      userMessage: 'Unable to load teacher analytics right now.',
      cause: error,
    );
  }
}
