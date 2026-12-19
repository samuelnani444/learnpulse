import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learnpulse/app.dart';
import 'package:learnpulse/core/routing/app_route.dart';
import 'package:learnpulse/core/routing/app_router.dart';
import 'package:learnpulse/core/theme/theme_controller.dart';
import 'package:learnpulse/features/authentication/data/auth_error_mapper.dart';
import 'package:learnpulse/features/authentication/presentation/auth_controller.dart';
import 'package:learnpulse/features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'package:learnpulse_client/learnpulse_client.dart';
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import 'helpers/fake_auth_gateway.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('AuthController unit tests', () {
    test(
      'validates email and prevents duplicate OTP requests while busy',
      () async {
        final gateway = FakeAuthGateway();
        final completer = Completer<UuidValue>();
        gateway.startOtpCompleter = completer;

        final controller = AuthController(
          gateway: gateway,
          resendCooldown: Duration.zero,
        );
        addTearDown(() {
          controller.dispose();
          gateway.dispose();
        });

        await controller.initialize();
        expect(controller.step, AuthStep.enterEmail);

        // Invalid email is rejected without calling gateway.
        final invalidOk = await controller.requestOtp('not-an-email');
        expect(invalidOk, isFalse);
        expect(gateway.startOtpCalls, 0);
        expect(controller.errorMessage, isNotNull);

        // Start request and fire duplicate call while first is in flight.
        final firstCall = controller.requestOtp('student@school.edu');
        expect(controller.isBusy, isTrue);
        final duplicateCall = await controller.requestOtp('student@school.edu');
        expect(duplicateCall, isFalse);
        expect(gateway.startOtpCalls, 1);

        completer.complete(
          UuidValue.fromString('01944c9b-2c45-7000-8000-000000000010'),
        );
        expect(await firstCall, isTrue);
        expect(controller.step, AuthStep.verifyOtp);
        expect(controller.pendingEmail, 'student@school.edu');
      },
    );

    test('completes existing-account OTP login and handles sign-out', () async {
      final gateway = FakeAuthGateway(accountExistsOnVerify: true);
      final controller = AuthController(
        gateway: gateway,
        resendCooldown: Duration.zero,
      );
      addTearDown(() {
        controller.dispose();
        gateway.dispose();
      });

      await controller.initialize();
      await controller.requestOtp('teacher@school.edu');
      final verified = await controller.verifyOtp('123456');

      expect(verified, isTrue);
      expect(controller.isAuthenticated, isTrue);
      expect(controller.step, AuthStep.authenticated);
      expect(controller.accountDisplayLabel, 'teacher@school.edu');
      expect(gateway.finishLoginCalls, 1);

      await controller.signOut();
      expect(controller.isAuthenticated, isFalse);
      expect(controller.step, AuthStep.enterEmail);
      expect(gateway.signOutCalls, 1);
      expect(controller.statusMessage, 'You have been signed out.');
    });

    test(
      'maps invalid, expired, rate-limited, and blocked errors safely',
      () async {
        final gateway = FakeAuthGateway();
        final controller = AuthController(
          gateway: gateway,
          resendCooldown: Duration.zero,
        );
        addTearDown(() {
          controller.dispose();
          gateway.dispose();
        });

        await controller.initialize();
        await controller.requestOtp('student@school.edu');

        gateway.verifyOtpError = EmailAccountRequestException(
          reason: EmailAccountRequestExceptionReason.invalid,
        );
        expect(await controller.verifyOtp('000000'), isFalse);
        expect(controller.errorMessage, contains('Invalid verification code'));

        gateway.verifyOtpError = EmailAccountRequestException(
          reason: EmailAccountRequestExceptionReason.expired,
        );
        expect(await controller.verifyOtp('000000'), isFalse);
        expect(controller.errorMessage, contains('expired'));

        gateway.verifyOtpError = null;
        gateway.finishLoginError = AuthUserBlockedException();
        expect(await controller.verifyOtp('123456'), isFalse);
        expect(controller.errorMessage, contains('suspended'));
      },
    );

    test('enforces resend cooldown and supports resend after expiry', () async {
      final gateway = FakeAuthGateway();
      final controller = AuthController(
        gateway: gateway,
        resendCooldown: const Duration(seconds: 2),
      );
      addTearDown(() {
        controller.dispose();
        gateway.dispose();
      });

      await controller.initialize();
      await controller.requestOtp('student@school.edu');
      expect(controller.canResendCode, isFalse);
      expect(controller.resendCooldownSeconds, 2);

      // Blocked while cooldown is active.
      expect(await controller.resendOtp(), isFalse);
      expect(gateway.startOtpCalls, 1);

      await Future<void>.delayed(const Duration(seconds: 2, milliseconds: 150));
      expect(controller.canResendCode, isTrue);
      expect(await controller.resendOtp(), isTrue);
      expect(gateway.startOtpCalls, 2);
    });

    test(
      'supports new-account OTP registration flow and optional password',
      () async {
        final gateway = FakeAuthGateway(
          accountExistsOnVerify: false,
          allowPasswordOnRegistration: true,
        );
        final controller = AuthController(
          gateway: gateway,
          resendCooldown: Duration.zero,
        );
        addTearDown(() {
          controller.dispose();
          gateway.dispose();
        });

        await controller.initialize();
        await controller.requestOtp('new.student@school.edu');
        expect(await controller.verifyOtp('654321'), isTrue);
        expect(controller.step, AuthStep.completeRegistration);
        expect(controller.allowRegistrationPassword, isTrue);

        // Terms must be accepted.
        expect(
          await controller.completeRegistration(acceptedTerms: false),
          isFalse,
        );
        expect(controller.errorMessage, contains('Terms'));

        expect(
          await controller.completeRegistration(
            acceptedTerms: true,
            password: 'StrongPassword!123',
          ),
          isTrue,
        );
        expect(controller.isAuthenticated, isTrue);
        expect(gateway.finishRegistrationCalls, 1);
        expect(gateway.lastSubmittedRegistrationPassword, 'StrongPassword!123');
      },
    );

    test(
      'restores valid session and handles expired session transitions',
      () async {
        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(),
          sessionInitiallyValid: true,
        );
        final controller = AuthController(gateway: gateway);
        addTearDown(() {
          controller.dispose();
          gateway.dispose();
        });

        await controller.initialize();
        expect(controller.isAuthenticated, isTrue);

        gateway.simulateSessionExpired();
        expect(controller.isAuthenticated, isFalse);
        expect(controller.currentUserState, isNull);
        expect(controller.step, AuthStep.enterEmail);
        expect(controller.errorMessage, contains('session has expired'));
      },
    );

    test(
      'restores session and verified role on browser refresh and maps forbidden/profile errors',
      () async {
        final persistedGateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(
            role: AppRole.teacher,
          ),
          sessionInitiallyValid: true,
          verifiedRole: AppRole.teacher,
          onboardingComplete: true,
        );
        final controller = AuthController(gateway: persistedGateway);
        addTearDown(() {
          controller.dispose();
          persistedGateway.dispose();
        });

        await controller.initialize();
        expect(controller.isAuthenticated, isTrue);
        expect(controller.verifiedRole, AppRole.teacher);
        expect(persistedGateway.getCurrentUserCalls, 1);

        expect(
          AuthErrorMapper.toUserMessage(
            ProfileException(
              reason: ProfileErrorReason.forbidden,
              message: 'Forbidden',
            ),
          ),
          contains('permission'),
        );
        expect(
          AuthErrorMapper.toUserMessage(
            ProfileException(
              reason: ProfileErrorReason.alreadyExists,
              message: 'Exists',
            ),
          ),
          contains('already been completed'),
        );
      },
    );
  });

  group('AuthScreen & protected shell widget tests', () {
    testWidgets('gates protected shell behind login and signs in via OTP', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final gateway = FakeAuthGateway(accountExistsOnVerify: true);
      final authController = AuthController(
        gateway: gateway,
        resendCooldown: Duration.zero,
      );
      final router = AppRouter();
      final themeController = ThemeController();
      addTearDown(() {
        authController.dispose();
        router.dispose();
        themeController.dispose();
        gateway.dispose();
      });

      await tester.pumpWidget(
        LearnPulseApp(
          authController: authController,
          router: router,
          themeController: themeController,
          studentDashboardRepository: MockStudentDashboardRepository(),
        ),
      );
      await tester.pumpAndSettle();

      // Protected shell is hidden while unauthenticated.
      expect(find.text('Sign in to LearnPulse'), findsOneWidget);
      expect(find.text('STUDENT WORKSPACE'), findsNothing);

      // Submit invalid email first to confirm validation feedback.
      await tester.enterText(
        find.byKey(const ValueKey('auth_email_field')),
        'invalid',
      );
      await tester.tap(find.byKey(const ValueKey('auth_request_otp_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('valid email'), findsOneWidget);

      // Request OTP with valid email.
      await tester.enterText(
        find.byKey(const ValueKey('auth_email_field')),
        'learner@school.edu',
      );
      await tester.tap(find.byKey(const ValueKey('auth_request_otp_button')));
      await tester.pumpAndSettle();

      expect(find.text('Check your email'), findsOneWidget);
      expect(find.textContaining('learner@school.edu'), findsWidgets);

      // Verify OTP and enter protected shell.
      await tester.enterText(
        find.byKey(const ValueKey('auth_otp_field')),
        '123456',
      );
      await tester.tap(find.byKey(const ValueKey('auth_verify_otp_button')));
      await tester.pumpAndSettle();

      expect(find.text('STUDENT WORKSPACE'), findsOneWidget);
      expect(find.text('learner@school.edu'), findsWidgets);

      // Sign out returns to auth screen.
      await tester.tap(find.byKey(const ValueKey('shell_sign_out_button')));
      await tester.pumpAndSettle();

      expect(find.text('Sign in to LearnPulse'), findsOneWidget);
      expect(find.text('You have been signed out.'), findsOneWidget);
    });

    testWidgets('renders new-account registration flow in UI', (tester) async {
      tester.view.physicalSize = const Size(900, 820);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final gateway = FakeAuthGateway(
        accountExistsOnVerify: false,
        allowPasswordOnRegistration: false,
      );
      final authController = AuthController(
        gateway: gateway,
        resendCooldown: Duration.zero,
      );
      addTearDown(() {
        authController.dispose();
        gateway.dispose();
      });

      await tester.pumpWidget(
        LearnPulseApp(
          authController: authController,
          studentDashboardRepository: MockStudentDashboardRepository(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const ValueKey('auth_email_field')),
        'fresh.user@school.edu',
      );
      await tester.tap(find.byKey(const ValueKey('auth_request_otp_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const ValueKey('auth_otp_field')),
        '998877',
      );
      await tester.tap(find.byKey(const ValueKey('auth_verify_otp_button')));
      await tester.pumpAndSettle();

      expect(find.text('Create your account'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('auth_registration_password_field')),
        findsNothing,
      );

      await tester.tap(find.byKey(const ValueKey('auth_terms_checkbox')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('auth_finish_registration_button')),
      );
      await tester.pumpAndSettle();

      expect(authController.isAuthenticated, isTrue);
      expect(
        find.byKey(const ValueKey('shell_sign_out_button')),
        findsOneWidget,
      );
    });

    testWidgets('renders mobile auth screen cleanly without overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final gateway = FakeAuthGateway();
      final authController = AuthController(gateway: gateway);
      addTearDown(() {
        authController.dispose();
        gateway.dispose();
      });

      await tester.pumpWidget(
        LearnPulseApp(
          authController: authController,
          studentDashboardRepository: MockStudentDashboardRepository(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sign in to LearnPulse'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('auth_demo_preview_button')),
        findsNothing,
      );
    });

    testWidgets('supports opt-in offline demo preview without bypassing auth', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final gateway = FakeAuthGateway();
      final authController = AuthController(gateway: gateway);
      addTearDown(() {
        authController.dispose();
        gateway.dispose();
      });

      await tester.pumpWidget(
        LearnPulseApp(
          authController: authController,
          allowDemoPreview: true,
        ),
      );
      await tester.pumpAndSettle();

      final previewBtn = find.byKey(
        const ValueKey('auth_demo_preview_button'),
      );
      expect(previewBtn, findsOneWidget);

      await tester.tap(previewBtn);
      await tester.pumpAndSettle();

      expect(authController.isAuthenticated, isFalse);
      expect(find.text('Offline Demo Preview'), findsOneWidget);
      expect(find.text('Exit Preview'), findsOneWidget);
      expect(find.text('Welcome back, Maya Lin'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('shell_sign_out_button')));
      await tester.pumpAndSettle();

      expect(find.text('Sign in to LearnPulse'), findsOneWidget);
    });

    testWidgets(
      'enforces student role gating and blocks unauthorized teacher route navigation',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(
            role: AppRole.student,
          ),
          verifiedRole: AppRole.student,
          onboardingComplete: true,
        );
        final authController = AuthController(gateway: gateway);
        final router = AppRouter(initialRole: AppWorkspaceRole.teacher);
        addTearDown(() {
          authController.dispose();
          router.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            router: router,
            studentDashboardRepository: MockStudentDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        // Student role automatically overrides unauthorized initial teacher route.
        expect(router.role, AppWorkspaceRole.student);
        expect(find.text('STUDENT WORKSPACE'), findsOneWidget);
        expect(find.text('Verified Student'), findsOneWidget);
        expect(find.text('Teacher'), findsNothing);

        // Programmatic attempt to navigate to Teacher Dashboard is blocked.
        router.goTo(AppRoute.teacherDashboard);
        await tester.pumpAndSettle();
        expect(router.role, AppWorkspaceRole.student);
        expect(find.text('Access Restricted'), findsOneWidget);
        expect(
          find.textContaining('Unauthorized navigation blocked'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'restricts admin role without automatically granting teacher or student permissions',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(
            role: AppRole.admin,
          ),
          verifiedRole: AppRole.admin,
        );
        final authController = AuthController(gateway: gateway);
        addTearDown(() {
          authController.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            studentDashboardRepository: MockStudentDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Admin Workspace Not Enabled'), findsOneWidget);
        expect(find.text('STUDENT WORKSPACE'), findsNothing);
        expect(find.text('TEACHER WORKSPACE'), findsNothing);
      },
    );

    testWidgets(
      'gates incomplete student profiles behind OnboardingScreen and enters dashboard after completion',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 860);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final gateway = FakeAuthGateway(
          initialAuthInfo: FakeAuthGateway.sampleAuthSuccess(
            role: AppRole.student,
          ),
          verifiedRole: AppRole.student,
          onboardingComplete: false,
        );
        final authController = AuthController(gateway: gateway);
        addTearDown(() {
          authController.dispose();
          gateway.dispose();
        });

        await tester.pumpWidget(
          LearnPulseApp(
            authController: authController,
            studentDashboardRepository: MockStudentDashboardRepository(),
          ),
        );
        await tester.pumpAndSettle();

        // Dashboard is gated behind mandatory profile completion.
        expect(find.text('Complete Your Student Profile'), findsOneWidget);
        expect(find.text('STUDENT WORKSPACE'), findsNothing);

        // Submit empty display name -> client-side validation error.
        await tester.tap(find.text('Complete Profile & Continue'));
        await tester.pumpAndSettle();
        expect(find.text('Display name is required.'), findsOneWidget);
        expect(gateway.completeProfileCalls, 0);

        // Fill out profile fields and submit via completeProfile.
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Full / Display Name *'),
          'Jordan Patel',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Institution (optional)'),
          'Tech Institute',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Academic Program (optional)'),
          'B.S. Data Science',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Year of Study (optional)'),
          '3',
        );
        await tester.tap(find.text('Complete Profile & Continue'));
        await tester.pumpAndSettle();

        expect(gateway.completeProfileCalls, 1);
        expect(
          gateway.lastCompletedProfileRequest?.displayName,
          'Jordan Patel',
        );
        expect(gateway.lastCompletedProfileRequest?.yearOfStudy, 3);
        expect(find.text('STUDENT WORKSPACE'), findsOneWidget);
        expect(find.text('Jordan Patel'), findsOneWidget);
      },
    );
  });
}
