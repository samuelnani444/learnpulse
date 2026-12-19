import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/authentication/data/auth_gateway.dart';
import 'features/authentication/presentation/auth_controller.dart';
import 'features/authentication/presentation/auth_screen.dart';
import 'shared/layouts/app_shell.dart';
import 'shared/widgets/foundation_placeholder_page.dart';

/// Root LearnPulse Flutter Web application.
class LearnPulseApp extends StatefulWidget {
  const LearnPulseApp({
    super.key,
    this.router,
    this.themeController,
    this.authController,
  });

  final AppRouter? router;
  final ThemeController? themeController;
  final AuthController? authController;

  @override
  State<LearnPulseApp> createState() => _LearnPulseAppState();
}

class _LearnPulseAppState extends State<LearnPulseApp> {
  late final AppRouter _router;
  late final ThemeController _themeController;
  late final AuthController _authController;
  late final bool _ownsRouter;
  late final bool _ownsThemeController;
  late final bool _ownsAuthController;

  @override
  void initState() {
    super.initState();
    _ownsRouter = widget.router == null;
    _ownsThemeController = widget.themeController == null;
    _ownsAuthController = widget.authController == null;
    _router = widget.router ?? AppRouter();
    _themeController = widget.themeController ?? ThemeController();
    _authController =
        widget.authController ??
        AuthController(gateway: ServerpodAuthGateway(client));

    if (!_authController.isInitialized) {
      unawaited(_authController.initialize());
    }
  }

  @override
  void dispose() {
    if (_ownsRouter) {
      _router.dispose();
    }
    if (_ownsThemeController) {
      _themeController.dispose();
    }
    if (_ownsAuthController) {
      _authController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        _router,
        _themeController,
        _authController,
      ]),
      builder: (context, _) {
        return MaterialApp(
          title: 'LearnPulse',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _themeController.themeMode,
          home: _authController.isAuthenticated
              ? AppShell(
                  router: _router,
                  themeController: _themeController,
                  isAuthenticated: true,
                  userLabel: _authController.accountDisplayLabel,
                  onSignOut: _authController.isBusy
                      ? null
                      : _authController.signOut,
                  body: FoundationPlaceholderPage(
                    route: _router.currentRoute,
                    onSwitchWorkspace: _router.setRole,
                    accountLabel: _authController.accountDisplayLabel,
                  ),
                )
              : AuthScreen(
                  controller: _authController,
                  themeController: _themeController,
                ),
        );
      },
    );
  }
}
