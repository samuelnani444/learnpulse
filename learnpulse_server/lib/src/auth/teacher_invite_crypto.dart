import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Pure Dart cryptographic token, hashing, and input validation helpers for
/// single-use, email-bound teacher invitations.
abstract final class TeacherInviteCrypto {
  static const int tokenByteLength = 32; // 256 bits of CSPRNG entropy.
  static const int minRawTokenLength = 32;
  static const int maxRawTokenLength = 128;
  static const int maxEmailLength = 254;
  static const int maxNoteLength = 240;
  static const int defaultExpiresInHours = 72;
  static const int minExpiresInHours = 1;
  static const int maxExpiresInHours = 168; // 7 days.

  static final RegExp _emailPattern = RegExp(
    r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$',
  );
  static final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');
  static final RegExp _tokenAllowedChars = RegExp(r'^[A-Za-z0-9\-_]+$');

  /// Generates a cryptographically secure, URL-safe, single-use raw token.
  ///
  /// The returned string must be delivered out-of-band once and never stored
  /// in plaintext or written to logs.
  static String generateRawToken([Random? random]) {
    final rng = random ?? Random.secure();
    final bytes = List<int>.generate(
      tokenByteLength,
      (_) => rng.nextInt(256),
      growable: false,
    );
    return base64Url.encode(bytes).replaceAll('=', '');
  }

  /// Computes the lowercase SHA-256 hex digest of [rawToken].
  static String hashToken(String rawToken) {
    final normalized = rawToken.trim();
    return sha256.convert(utf8.encode(normalized)).toString().toLowerCase();
  }

  /// Compares two strings in constant time to avoid timing side-channels when
  /// verifying stored token digests or normalized email bindings.
  static bool constantTimeEquals(String a, String b) {
    final bytesA = utf8.encode(a);
    final bytesB = utf8.encode(b);
    var diff = bytesA.length ^ bytesB.length;
    final maxLen = bytesA.length > bytesB.length
        ? bytesA.length
        : bytesB.length;
    for (var i = 0; i < maxLen; i++) {
      final byteA = i < bytesA.length ? bytesA[i] : 0;
      final byteB = i < bytesB.length ? bytesB[i] : 0;
      diff |= byteA ^ byteB;
    }
    return diff == 0;
  }

  /// Validates and normalizes an invitation email address to lower-case.
  static String normalizeAndValidateEmail(String raw) {
    final normalized = raw.trim().toLowerCase();
    if (normalized.isEmpty) {
      throw const FormatException('Invitation email address is required.');
    }
    if (normalized.length > maxEmailLength) {
      throw const FormatException(
        'Invitation email address must be at most $maxEmailLength characters.',
      );
    }
    if (_controlChars.hasMatch(normalized)) {
      throw const FormatException(
        'Invitation email address contains unsupported control characters.',
      );
    }
    if (!_emailPattern.hasMatch(normalized)) {
      throw const FormatException('Enter a valid invitation email address.');
    }
    return normalized;
  }

  /// Validates the raw single-use invitation token format without revealing
  /// whether a matching invitation exists.
  static String validateRawToken(String raw) {
    final trimmed = raw.trim();
    if (trimmed.length < minRawTokenLength ||
        trimmed.length > maxRawTokenLength ||
        _controlChars.hasMatch(trimmed) ||
        !_tokenAllowedChars.hasMatch(trimmed)) {
      throw const FormatException('Invalid teacher invitation token format.');
    }
    return trimmed;
  }

  /// Validates invitation expiration window in hours (`1`–`168`).
  static int validateExpiresInHours(int? hours) {
    final effective = hours ?? defaultExpiresInHours;
    if (effective < minExpiresInHours || effective > maxExpiresInHours) {
      throw const FormatException(
        'Invitation expiration must be between '
        '$minExpiresInHours and $maxExpiresInHours hours.',
      );
    }
    return effective;
  }

  /// Validates optional administrative memo text (`<= 240` chars, no control chars).
  static String? validateNote(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxNoteLength) {
      throw const FormatException(
        'Invitation note must be at most $maxNoteLength characters.',
      );
    }
    if (_controlChars.hasMatch(trimmed)) {
      throw const FormatException(
        'Invitation note contains unsupported control characters.',
      );
    }
    return trimmed;
  }

  /// Evaluates whether a stored [TeacherInvite]-like record can be accepted
  /// against [authenticatedEmail] at [nowUtc].
  ///
  /// Returns `null` when eligible or a machine-readable rejection reason.
  static String? evaluateAcceptanceEligibility({
    required String statusName,
    required DateTime expiresAtUtc,
    required String boundEmailNormalized,
    required String authenticatedEmail,
    required DateTime nowUtc,
  }) {
    switch (statusName) {
      case 'revoked':
        return 'revoked';
      case 'accepted':
        return 'alreadyAccepted';
      case 'expired':
        return 'expired';
      case 'pending':
        break;
      default:
        return 'invalidState';
    }

    if (!expiresAtUtc.toUtc().isAfter(nowUtc.toUtc())) {
      return 'expired';
    }

    final candidateEmail = authenticatedEmail.trim().toLowerCase();
    if (candidateEmail.isEmpty ||
        !constantTimeEquals(boundEmailNormalized, candidateEmail)) {
      return 'emailMismatch';
    }

    return null;
  }
}
