import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/app_theme.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/teacher_invite/data/teacher_invite_error_mapper.dart';
import 'package:learnpulse/features/teacher_invite/data/teacher_invite_gateway.dart';
import 'package:learnpulse/features/teacher_invite/presentation/teacher_invite_controller.dart';
import 'package:learnpulse/features/teacher_invite/presentation/teacher_invite_screen.dart';
import 'package:learnpulse/shared/states/status_banner.dart';
import 'package:learnpulse_client/learnpulse_client.dart';

import 'helpers/fake_auth_gateway.dart';

class _FakeTeacherInviteGateway implements TeacherInviteGateway {
  _FakeTeacherInviteGateway({
    this.reauthenticationRequired = true,
  });

  bool reauthenticationRequired;
  Object? error;
  Completer<TeacherInviteAcceptanceDto>? pending;
  int calls = 0;
  String? lastToken;

  @override
  Future<TeacherInviteAcceptanceDto> acceptInvite(String token) async {
    calls += 1;
    lastToken = token;
    if (pending != null) {
      return pending!.future;
    }
    if (error != null) {
      throw error!;
    }
    return TeacherInviteAcceptanceDto(
      inviteId: '11111111-1111-4111-8111-111111111111',
      role: AppRole.teacher,
      acceptedAt: DateTime.utc(2026, 12, 20, 12, 0),
      reauthenticationRequired: reauthenticationRequired,
    );
  }
}

void main() {
  const validToken = 'AbCdEfGhIjKlMnOpQrStUvWxYz0123456789_-abcdef';

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('TeacherInviteController & ErrorMapper unit tests', () {
    test('validates token format locally without echoing raw tokens', () async {
      final gateway = _FakeTeacherInviteGateway();
      final controller = TeacherInviteController(gateway: gateway);
      addTearDown(controller.dispose);

      for (final invalid in [
        '',
        '   ',
        'too-short',
        'a' * 129,
        '${'a' * 36} bad!',
        '${'a' * 36}\nnewline',
      ]) {
        final ok = await controller.acceptInvite(invalid);
        expect(ok, isFalse);
        expect(controller.status, TeacherInviteFlowStatus.error);
        expect(controller.errorMessage, isNotNull);
        if (invalid.trim().isNotEmpty) {
          expect(controller.errorMessage, isNot(contains(invalid.trim())));
        }
      }
      expect(gateway.calls, 0);
    });

    test('prevents duplicate submissions while request is in flight', () async {
      final gateway = _FakeTeacherInviteGateway();
      final completer = Completer<TeacherInviteAcceptanceDto>();
      gateway.pending = completer;

      final controller = TeacherInviteController(gateway: gateway);
      addTearDown(controller.dispose);

      final first = controller.acceptInvite('  $validToken  ');
      expect(controller.isSubmitting, isTrue);

      final duplicate = await controller.acceptInvite(validToken);
      expect(duplicate, isFalse);
      expect(gateway.calls, 1);
      expect(gateway.lastToken, validToken);

      completer.complete(
        TeacherInviteAcceptanceDto(
          inviteId: '11111111-1111-4111-8111-111111111111',
          role: AppRole.teacher,
          acceptedAt: DateTime.utc(2026, 12, 20, 12, 0),
          reauthenticationRequired: true,
        ),
      );

      expect(await first, isTrue);
      expect(controller.status, TeacherInviteFlowStatus.accepted);
      expect(controller.requiresReauthentication, isTrue);
    });

    test(
      'maps every TeacherInviteErrorReason and transport failure safely',
      () {
        final cases = <TeacherInviteErrorReason, String>{
          TeacherInviteErrorReason.invalidToken: 'invalid',
          TeacherInviteErrorReason.expired: 'expired',
          TeacherInviteErrorReason.revoked: 'revoked',
          TeacherInviteErrorReason.alreadyAccepted: 'already been used',
          TeacherInviteErrorReason.emailMismatch: 'different email address',
          TeacherInviteErrorReason.invalidState: 'current account role',
          TeacherInviteErrorReason.forbidden: 'verified email session',
          TeacherInviteErrorReason.invalidInput: 'token format',
          TeacherInviteErrorReason.notFound: 'No matching',
          TeacherInviteErrorReason.alreadyExists: 'already exists',
        };

        for (final entry in cases.entries) {
          final msg = TeacherInviteErrorMapper.toUserMessage(
            TeacherInviteException(
              reason: entry.key,
              message: 'raw $validToken',
            ),
          );
          expect(msg.toLowerCase(), contains(entry.value.toLowerCase()));
          expect(msg, isNot(contains(validToken)));
        }

        expect(
          TeacherInviteErrorMapper.toUserMessage(ServerpodClientUnauthorized()),
          contains('session has expired'),
        );
        expect(
          TeacherInviteErrorMapper.toUserMessage(
            ServerpodClientNetworkException('Connection refused'),
          ),
          contains('Unable to connect'),
        );
        expect(
          TeacherInviteErrorMapper.toUserMessage(TimeoutException('timeout')),
          contains('timed out'),
        );
      },
    );
  });

  group('TeacherInviteScreen & LearnPulseApp flow tests', () {
    testWidgets(
      'unauthenticated teacher signs in via OTP, skips student onboarding, redeems invite, reauthenticates, and lands on TeacherDashboard',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final authGateway = FakeAuthGateway(
          verifiedRole: AppRole.student,
          onboardingComplete: false,
        );
        final authController = AuthController(
          gateway: authGateway,
          resendCooldown: Duration.zero,
        );
        final inviteGateway = _FakeTeacherInviteGateway(
          reauthenticationRequired: true,
        );
        final router = AppRouter();
        final themeController = ThemeController();
        addTearDown(() {
          authController.dispose();
          authGateway.dispose();
          router.dispose();
          themeController.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            router: router,
            themeController: themeController,
            teacherInviteGateway: inviteGateway,
          ),
        );
        await tester.pumpAndSettle();

        // 1. Open teacher invitation screen from AuthScreen.
        expect(find.text('Faculty & Instructors'), findsOneWidget);
        expect(find.text('Teacher? Accept an Invitation'), findsOneWidget);
        await tester.tap(
          find.byKey(const ValueKey('auth_open_teacher_invite_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Accept Teacher Invitation'), findsOneWidget);
        expect(find.text('Step 1 of 2: Verify your email'), findsOneWidget);

        // 2. Return to OTP sign-in.
        await tester.tap(
          find.byKey(const ValueKey('teacher_invite_sign_in_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
        expect(
          find.textContaining('email address your teacher invitation'),
          findsOneWidget,
        );

        // 3. Complete OTP login as the invited user (initially student, un-onboarded).
        await tester.enterText(
          find.byKey(const ValueKey('auth_email_field')),
          'faculty@example.edu',
        );
        await tester.tap(find.byKey(const ValueKey('auth_request_otp_button')));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey('auth_otp_field')),
          '123456',
        );
        await tester.tap(find.byKey(const ValueKey('auth_verify_otp_button')));
        await tester.pumpAndSettle();

        // Lands directly on TeacherInviteScreen, bypassing student OnboardingScreen.
        expect(find.text('Accept Teacher Invitation'), findsOneWidget);
        expect(find.text('Complete Your Student Profile'), findsNothing);
        expect(find.textContaining('faculty@example.edu'), findsOneWidget);

        // 4. Token field starts obscured; show/hide toggle works.
        final tokenEditable = tester.widget<EditableText>(
          find.descendant(
            of: find.byKey(const ValueKey('teacher_invite_token_field')),
            matching: find.byType(EditableText),
          ),
        );
        expect(tokenEditable.obscureText, isTrue);

        await tester.tap(
          find.byKey(const ValueKey('teacher_invite_toggle_visibility')),
        );
        await tester.pumpAndSettle();
        final revealedEditable = tester.widget<EditableText>(
          find.descendant(
            of: find.byKey(const ValueKey('teacher_invite_token_field')),
            matching: find.byType(EditableText),
          ),
        );
        expect(revealedEditable.obscureText, isFalse);

        // 5. Enter token and accept invitation.
        await tester.enterText(
          find.byKey(const ValueKey('teacher_invite_token_field')),
          validToken,
        );
        await tester.tap(
          find.byKey(const ValueKey('teacher_invite_accept_button')),
        );
        await tester.pumpAndSettle();

        expect(inviteGateway.calls, 1);
        expect(inviteGateway.lastToken, validToken);
        expect(find.text('Teacher Access Activated'), findsOneWidget);
        expect(find.text('Continue to Sign In'), findsOneWidget);

        // 6. Reauthenticate -> server now reports AppRole.teacher.
        authGateway.verifiedRole = AppRole.teacher;
        await tester.tap(
          find.byKey(const ValueKey('teacher_invite_continue_button')),
        );
        await tester.pumpAndSettle();

        expect(authController.isAuthenticated, isFalse);
        expect(find.text('Sign in to LearnPulse'), findsOneWidget);
        expect(
          find.textContaining('Teacher access activated. Sign in again'),
          findsOneWidget,
        );

        await tester.enterText(
          find.byKey(const ValueKey('auth_email_field')),
          'faculty@example.edu',
        );
        await tester.tap(find.byKey(const ValueKey('auth_request_otp_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('auth_otp_field')),
          '654321',
        );
        await tester.tap(find.byKey(const ValueKey('auth_verify_otp_button')));
        await tester.pumpAndSettle();

        expect(authController.verifiedRole, AppRole.teacher);
        expect(find.text('TEACHER WORKSPACE'), findsOneWidget);
        expect(find.text('Complete Your Student Profile'), findsNothing);
      },
    );

    testWidgets(
      'supports opening invite screen from OnboardingScreen and cancelling back to onboarding',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 860);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final authGateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(
            role: AppRole.student,
          ),
          verifiedRole: AppRole.student,
          onboardingComplete: false,
        );
        final authController = AuthController(gateway: authGateway);
        final inviteGateway = _FakeTeacherInviteGateway(
          reauthenticationRequired: false,
        );
        addTearDown(() {
          authController.dispose();
          authGateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            teacherInviteGateway: inviteGateway,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Complete Your Student Profile'), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey('onboarding_open_teacher_invite_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Accept Teacher Invitation'), findsOneWidget);

        // Cancel returns cleanly to student onboarding.
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(find.text('Complete Your Student Profile'), findsOneWidget);

        // Re-open, redeem without reauth -> routes straight to TeacherDashboard.
        await tester.tap(
          find.byKey(const ValueKey('onboarding_open_teacher_invite_button')),
        );
        await tester.pumpAndSettle();

        authGateway.verifiedRole = AppRole.teacher;
        await tester.enterText(
          find.byKey(const ValueKey('teacher_invite_token_field')),
          validToken,
        );
        await tester.tap(
          find.byKey(const ValueKey('teacher_invite_accept_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Open Teacher Dashboard'), findsOneWidget);
        await tester.tap(
          find.byKey(const ValueKey('teacher_invite_continue_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('TEACHER WORKSPACE'), findsOneWidget);
      },
    );

    testWidgets(
      'displays clear error banners for rejected tokens and renders cleanly on mobile dark theme',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final inviteGateway = _FakeTeacherInviteGateway()
          ..error = TeacherInviteException(
            reason: TeacherInviteErrorReason.emailMismatch,
            message: 'secret $validToken',
          );
        final controller = TeacherInviteController(gateway: inviteGateway);
        final themeController = ThemeController(initialMode: ThemeMode.dark);
        addTearDown(() {
          controller.dispose();
          themeController.dispose();
        });

        await tester.pumpWidget(
          MaterialApp(
            themeMode: ThemeMode.dark,
            darkTheme: AppTheme.dark(),
            theme: AppTheme.light(),
            home: TeacherInviteScreen(
              controller: controller,
              themeController: themeController,
              isAuthenticated: true,
              signedInEmail: 'wrong@example.edu',
              onBack: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey('teacher_invite_token_field')),
          validToken,
        );
        await tester.tap(
          find.byKey(const ValueKey('teacher_invite_accept_button')),
        );
        await tester.pumpAndSettle();

        expect(
          find.textContaining('different email address'),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byType(StatusBanner),
            matching: find.textContaining(validToken),
          ),
          findsNothing,
        );
        expect(tester.takeException(), isNull);
      },
    );
  });
}
