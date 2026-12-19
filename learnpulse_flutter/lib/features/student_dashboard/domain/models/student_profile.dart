import 'package:flutter/foundation.dart';

/// Student profile summary returned by `studentProfile.getMyProfile()`.
@immutable
class StudentProfileSummary {
  const StudentProfileSummary({
    required this.userId,
    required this.displayName,
    required this.email,
    required this.academicTrack,
    required this.termLabel,
    this.avatarUrl,
  });

  final String userId;
  final String displayName;
  final String email;
  final String academicTrack;
  final String termLabel;
  final String? avatarUrl;

  String get initials {
    final parts = displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'LP';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
