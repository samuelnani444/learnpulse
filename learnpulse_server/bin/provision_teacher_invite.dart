import 'dart:io';

import 'package:learnpulse_server/src/auth/teacher_invite_crypto.dart';
import 'package:learnpulse_server/src/auth/teacher_invite_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:learnpulse_server/src/generated/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

/// Trusted operator-only CLI for issuing, listing, and revoking single-use,
/// email-bound teacher invitations.
///
/// Usage (run from `learnpulse_server/`):
///
/// ```sh
/// # Issue a teacher invitation (token written to file; stdout never leaks it):
/// dart run bin/provision_teacher_invite.dart issue \
///   --mode development \
///   --email <teacher-email> \
///   --expires-in-hours 72 \
///   --output-file <path> \
///   --note "Dedicated dev test teacher"
///
/// # List invitations (summaries only — never prints tokens or hashes):
/// dart run bin/provision_teacher_invite.dart list --mode development
///
/// # Revoke a pending invitation:
/// dart run bin/provision_teacher_invite.dart revoke \
///   --mode development \
///   --invite-id <uuid>
/// ```
///
/// Security notes:
/// - Refuses to run in `production` mode unless `--confirm-production` is passed.
/// - Never hardcodes email addresses, passwords, tokens, or secrets.
/// - Never writes raw tokens to Serverpod logs (`enableLogging: false`).
/// - Requires direct database/server configuration access (never exposed over HTTP).
Future<void> main(List<String> args) async {
  if (args.isEmpty || args.contains('--help') || args.contains('-h')) {
    _printUsage();
    return;
  }

  final command = args.first;
  final flags = _parseFlags(args.sublist(1));
  final mode = flags['mode'] ?? 'development';

  const allowedModes = {'development', 'staging', 'production'};
  if (!allowedModes.contains(mode)) {
    stderr.writeln(
      'Invalid --mode "$mode". Expected one of: development, staging, production.',
    );
    exitCode = 64;
    return;
  }

  if (mode == 'production' && !flags.containsKey('confirm-production')) {
    stderr.writeln(
      'Refusing to run in production mode without explicit --confirm-production.',
    );
    exitCode = 64;
    return;
  }

  final pod = Serverpod(['--mode', mode]);
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
  );

  try {
    await pod.withSession(
      enableLogging: false,
      (session) async {
        switch (command) {
          case 'issue':
            await _handleIssue(session, flags);
          case 'list':
            await _handleList(session, flags);
          case 'revoke':
            await _handleRevoke(session, flags);
          default:
            stderr.writeln('Unknown command "$command".');
            _printUsage();
            exitCode = 64;
        }
      },
    );
  } on TeacherInviteException catch (e) {
    stderr.writeln('Error (${e.reason.name}): ${e.message}');
    exitCode = 1;
  } on FormatException catch (e) {
    stderr.writeln('Invalid input: ${e.message}');
    exitCode = 64;
  } finally {
    await pod.shutdown(exitProcess: false);
  }
}

Future<void> _handleIssue(Session session, Map<String, String> flags) async {
  final email = flags['email'];
  if (email == null || email.trim().isEmpty) {
    throw const FormatException('--email <address> is required.');
  }

  final expiresRaw = flags['expires-in-hours'];
  final expiresInHours = expiresRaw == null
      ? TeacherInviteCrypto.defaultExpiresInHours
      : int.parse(expiresRaw);

  final outputFilePath = flags['output-file'];
  final note = flags['note'];

  final result = await TeacherInviteService.createInvite(
    session,
    email: email,
    issuedBySource: TeacherInviteService.sourceServerCli,
    expiresInHours: expiresInHours,
    note: note,
  );

  stdout.writeln('Teacher invitation created.');
  stdout.writeln('  inviteId : ${result.invite.inviteId}');
  stdout.writeln('  email    : ${result.invite.email}');
  stdout.writeln('  status   : ${result.invite.status.name}');
  stdout.writeln(
    '  expiresAt: ${result.invite.expiresAt.toUtc().toIso8601String()}',
  );

  if (outputFilePath != null && outputFilePath.trim().isNotEmpty) {
    final file = File(outputFilePath.trim());
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(result.rawToken, flush: true);
    stdout.writeln(
      '  tokenFile: ${file.path} (deliver out-of-band once, then delete this file)',
    );
  } else {
    stdout.writeln(
      '  oneTimeToken: ${result.rawToken}',
    );
    stdout.writeln(
      '  NOTE: Save this token securely now. It is stored only as a SHA-256 hash and cannot be retrieved again.',
    );
  }
}

Future<void> _handleList(Session session, Map<String, String> flags) async {
  final statusRaw = flags['status'];
  TeacherInviteStatus? status;
  if (statusRaw != null) {
    status = TeacherInviteStatus.values.byName(statusRaw);
  }

  final invites = await TeacherInviteService.listInvites(
    session,
    actorSource: TeacherInviteService.sourceServerCli,
    status: status,
  );

  if (invites.isEmpty) {
    stdout.writeln('No teacher invitations found.');
    return;
  }

  for (final invite in invites) {
    stdout.writeln(
      '${invite.inviteId} | ${invite.status.name} | ${invite.email} | '
      'expires=${invite.expiresAt.toUtc().toIso8601String()} | '
      'source=${invite.issuedBySource}',
    );
  }
}

Future<void> _handleRevoke(Session session, Map<String, String> flags) async {
  final inviteIdRaw = flags['invite-id'];
  if (inviteIdRaw == null || inviteIdRaw.trim().isEmpty) {
    throw const FormatException('--invite-id <uuid> is required.');
  }

  final revoked = await TeacherInviteService.revokeInvite(
    session,
    inviteId: UuidValue.fromString(inviteIdRaw.trim()),
    actorSource: TeacherInviteService.sourceServerCli,
  );

  stdout.writeln('Teacher invitation revoked.');
  stdout.writeln('  inviteId : ${revoked.inviteId}');
  stdout.writeln('  email    : ${revoked.email}');
  stdout.writeln('  status   : ${revoked.status.name}');
  stdout.writeln(
    '  revokedAt: ${revoked.revokedAt?.toUtc().toIso8601String()}',
  );
}

Map<String, String> _parseFlags(List<String> args) {
  final flags = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (!arg.startsWith('--')) {
      throw FormatException('Unexpected positional argument "$arg".');
    }
    final key = arg.substring(2);
    final eqIndex = key.indexOf('=');
    if (eqIndex != -1) {
      flags[key.substring(0, eqIndex)] = key.substring(eqIndex + 1);
      continue;
    }
    if (key == 'confirm-production') {
      flags[key] = 'true';
      continue;
    }
    if (i + 1 >= args.length || args[i + 1].startsWith('--')) {
      throw FormatException('Missing value for flag "--$key".');
    }
    flags[key] = args[++i];
  }
  return flags;
}

void _printUsage() {
  stdout.writeln(
    'Usage: dart run bin/provision_teacher_invite.dart <issue|list|revoke> [options]',
  );
  stdout.writeln('Options:');
  stdout.writeln(
    '  --mode <development|staging|production>   (default: development)',
  );
  stdout.writeln(
    '  --confirm-production                      (required for production)',
  );
  stdout.writeln(
    '  issue  --email <addr> [--expires-in-hours 1..168] [--output-file <path>] [--note <text>]',
  );
  stdout.writeln('  list   [--status <pending|accepted|revoked|expired>]');
  stdout.writeln('  revoke --invite-id <uuid>');
}
