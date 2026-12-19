import 'package:flutter/foundation.dart';

/// Teacher profile summary returned by `teacherProfile.getMyProfile()`.
@immutable
class TeacherProfileSummary {
  const TeacherProfileSummary({
    required this.userId,
    required this.displayName,
    required this.email,
    required this.department,
    required this.termLabel,
  });

  final String userId;
  final String displayName;
  final String email;
  final String department;
  final String termLabel;

  String get initials {
    final parts = displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .where((part) => !part.endsWith('.'))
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
