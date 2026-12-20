import 'package:flutter/foundation.dart';
import 'package:learnpulse_client/learnpulse_client.dart';

import '../data/teacher_invite_error_mapper.dart';
import '../data/teacher_invite_gateway.dart';

/// Lifecycle states for redeeming a single-use teacher invitation token.
enum TeacherInviteFlowStatus {
  idle,
  submitting,
  accepted,
  error,
}

/// Manages manual teacher invitation token validation and submission against
/// [TeacherInviteGateway].
///
/// Security invariants:
/// - Never logs, caches, or persists raw invitation tokens.
/// - Never exposes any role selector or arbitrary role-assignment call.
/// - Enforces duplicate-submission protection while a request is in flight.
class TeacherInviteController extends ChangeNotifier {
  TeacherInviteController({required this.gateway});

  static const int minTokenLength = 32;
  static const int maxTokenLength = 128;

  static final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');
  static final RegExp _tokenAllowedChars = RegExp(r'^[A-Za-z0-9\-_]+$');

  final TeacherInviteGateway gateway;

  TeacherInviteFlowStatus _status = TeacherInviteFlowStatus.idle;
  TeacherInviteAcceptanceDto? _acceptanceResult;
  String? _errorMessage;
  bool _isUnauthorizedError = false;
  bool _isDisposed = false;

  TeacherInviteFlowStatus get status => _status;
  bool get isSubmitting => _status == TeacherInviteFlowStatus.submitting;
  TeacherInviteAcceptanceDto? get acceptanceResult => _acceptanceResult;
  String? get errorMessage => _errorMessage;
  bool get isUnauthorizedError => _isUnauthorizedError;
  bool get requiresReauthentication =>
      _acceptanceResult?.reauthenticationRequired ?? false;

  /// Validates the raw single-use invitation token format locally without
  /// revealing token contents in error messages.
  static String? validateToken(String? rawValue) {
    final trimmed = rawValue?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter the teacher invitation token from your administrator.';
    }
    if (trimmed.length < minTokenLength ||
        trimmed.length > maxTokenLength ||
        _controlChars.hasMatch(trimmed) ||
        !_tokenAllowedChars.hasMatch(trimmed)) {
      return 'Invalid invitation token format. Paste the full token without spaces.';
    }
    return null;
  }

  /// Submits [rawToken] to `teacherInvite.acceptInvite`.
  ///
  /// The token string is trimmed locally and never stored on the controller.
  Future<bool> acceptInvite(String rawToken) async {
    if (isSubmitting || _isDisposed) return false;

    final validationError = validateToken(rawToken);
    if (validationError != null) {
      _status = TeacherInviteFlowStatus.error;
      _errorMessage = validationError;
      _isUnauthorizedError = false;
      _notifySafely();
      return false;
    }

    _status = TeacherInviteFlowStatus.submitting;
    _errorMessage = null;
    _isUnauthorizedError = false;
    _notifySafely();

    try {
      final result = await gateway.acceptInvite(rawToken.trim());
      if (_isDisposed) return false;

      _acceptanceResult = result;
      _status = TeacherInviteFlowStatus.accepted;
      _errorMessage = null;
      _isUnauthorizedError = false;
      _notifySafely();
      return true;
    } catch (error) {
      if (_isDisposed) return false;

      _acceptanceResult = null;
      _status = TeacherInviteFlowStatus.error;
      _isUnauthorizedError =
          error is ServerpodClientUnauthorized ||
          (error is TeacherInviteException &&
              error.reason == TeacherInviteErrorReason.forbidden);
      _errorMessage = TeacherInviteErrorMapper.toUserMessage(error);
      _notifySafely();
      return false;
    }
  }

  /// Clears transient acceptance/error state without persisting any token.
  void reset() {
    if (_isDisposed) return;
    _status = TeacherInviteFlowStatus.idle;
    _acceptanceResult = null;
    _errorMessage = null;
    _isUnauthorizedError = false;
    _notifySafely();
  }

  void _notifySafely() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
