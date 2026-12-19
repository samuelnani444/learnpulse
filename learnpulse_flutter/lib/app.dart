// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'shared/layouts/app_shell.dart';
import 'shared/widgets/foundation_placeholder_page.dart';

/// Root LearnPulse Flutter Web application.
class LearnPulseApp extends StatefulWidget {
  const LearnPulseApp({
    super.key,
    this.router,
    this.themeController,
  });

  final AppRouter? router;
  final ThemeController? themeController;

  @override
  State<LearnPulseApp> createState() => _LearnPulseAppState();
}

class _LearnPulseAppState extends State<LearnPulseApp> {
  late final AppRouter _router;
  late final ThemeController _themeController;
  late final bool _ownsRouter;
  late final bool _ownsThemeController;

  @override
  void initState() {
    super.initState();
    _ownsRouter = widget.router == null;
    _ownsThemeController = widget.themeController == null;
    _router = widget.router ?? AppRouter();
    _themeController = widget.themeController ?? ThemeController();
  }

  @override
  void dispose() {
    if (_ownsRouter) {
      _router.dispose();
    }
    if (_ownsThemeController) {
      _themeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_router, _themeController]),
      builder: (context, _) {
        return MaterialApp(
          title: 'LearnPulse',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _themeController.themeMode,
          home: AppShell(
            router: _router,
            themeController: _themeController,
            body: FoundationPlaceholderPage(
              route: _router.currentRoute,
              onSwitchWorkspace: _router.setRole,
            ),
          ),
        );
      },
    );
  }
}
