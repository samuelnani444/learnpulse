import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'core/routing/app_route.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/assessments/data/repositories/mock_assessments_repository.dart';
import 'features/assessments/data/repositories/serverpod_assessments_repository.dart';
import 'features/assessments/domain/repositories/assessments_repository.dart';
import 'features/assessments/presentation/controllers/student_assessments_controller.dart';
import 'features/assessments/presentation/controllers/teacher_assessments_controller.dart';
import 'features/assessments/presentation/screens/student_assessments_screen.dart';
import 'features/assessments/presentation/screens/teacher_assessments_screen.dart';
import 'features/authentication/data/auth_gateway.dart';
import 'features/authentication/presentation/auth_controller.dart';
import 'features/authentication/presentation/auth_screen.dart';
import 'features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'features/student_dashboard/data/repositories/serverpod_student_dashboard_repository.dart';
import 'features/student_dashboard/domain/repositories/student_dashboard_repository.dart';
import 'features/materials/data/repositories/mock_materials_repository.dart';
import 'features/materials/data/repositories/serverpod_materials_repository.dart';
import 'features/materials/domain/repositories/materials_repository.dart';
import 'features/materials/presentation/controllers/student_materials_controller.dart';
import 'features/materials/presentation/controllers/teacher_materials_controller.dart';
import 'features/materials/presentation/screens/student_materials_screen.dart';
import 'features/materials/presentation/screens/teacher_materials_screen.dart';
import 'features/student_dashboard/presentation/controllers/student_dashboard_controller.dart';
import 'features/student_dashboard/presentation/screens/student_dashboard_screen.dart';
import 'features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'features/teacher_dashboard/data/repositories/serverpod_teacher_dashboard_repository.dart';
import 'features/teacher_dashboard/domain/repositories/teacher_dashboard_repository.dart';
import 'features/teacher_dashboard/presentation/controllers/teacher_dashboard_controller.dart';
import 'features/teacher_dashboard/presentation/screens/teacher_dashboard_screen.dart';
import 'shared/layouts/app_shell.dart';
import 'shared/widgets/foundation_placeholder_page.dart';

const bool _useServerpodStudentDashboard = bool.fromEnvironment(
  'USE_SERVERPOD_STUDENT_DASHBOARD',
);

const bool _useServerpodTeacherDashboard = bool.fromEnvironment(
  'USE_SERVERPOD_TEACHER_DASHBOARD',
);

const bool _useServerpodMaterials = bool.fromEnvironment(
  'USE_SERVERPOD_MATERIALS',
);

const bool _useServerpodAssessments = bool.fromEnvironment(
  'USE_SERVERPOD_ASSESSMENTS',
);

const bool _allowDemoPreview = bool.fromEnvironment('ALLOW_DEMO_PREVIEW');

/// Root LearnPulse Flutter Web application.
class LearnPulseApp extends StatefulWidget {
  const LearnPulseApp({
    super.key,
    this.router,
    this.themeController,
    this.authController,
    this.studentDashboardRepository,
    this.studentDashboardController,
    this.teacherDashboardRepository,
    this.teacherDashboardController,
    this.materialsRepository,
    this.teacherMaterialsController,
    this.studentMaterialsController,
    this.assessmentsRepository,
    this.teacherAssessmentsController,
    this.studentAssessmentsController,
    this.allowDemoPreview = _allowDemoPreview,
  });

  final AppRouter? router;
  final ThemeController? themeController;
  final AuthController? authController;
  final StudentDashboardRepository? studentDashboardRepository;
  final StudentDashboardController? studentDashboardController;
  final TeacherDashboardRepository? teacherDashboardRepository;
  final TeacherDashboardController? teacherDashboardController;
  final MaterialsRepository? materialsRepository;
  final TeacherMaterialsController? teacherMaterialsController;
  final StudentMaterialsController? studentMaterialsController;
  final AssessmentsRepository? assessmentsRepository;
  final TeacherAssessmentsController? teacherAssessmentsController;
  final StudentAssessmentsController? studentAssessmentsController;
  final bool allowDemoPreview;

  @override
  State<LearnPulseApp> createState() => _LearnPulseAppState();
}

class _LearnPulseAppState extends State<LearnPulseApp> {
  late final AppRouter _router;
  late final ThemeController _themeController;
  late final AuthController _authController;
  late final StudentDashboardController _studentDashboardController;
  late final TeacherDashboardController _teacherDashboardController;
  late final TeacherMaterialsController _teacherMaterialsController;
  late final StudentMaterialsController _studentMaterialsController;
  late final TeacherAssessmentsController _teacherAssessmentsController;
  late final StudentAssessmentsController _studentAssessmentsController;

  late final bool _ownsRouter;
  late final bool _ownsThemeController;
  late final bool _ownsAuthController;
  late final bool _ownsDashboardController;
  late final bool _ownsTeacherDashboardController;
  late final bool _ownsTeacherMaterialsController;
  late final bool _ownsStudentMaterialsController;
  late final bool _ownsTeacherAssessmentsController;
  late final bool _ownsStudentAssessmentsController;

  bool _isDemoPreviewActive = false;

  @override
  void initState() {
    super.initState();
    _ownsRouter = widget.router == null;
    _ownsThemeController = widget.themeController == null;
    _ownsAuthController = widget.authController == null;
    _ownsDashboardController = widget.studentDashboardController == null;
    _ownsTeacherDashboardController = widget.teacherDashboardController == null;
    _ownsTeacherMaterialsController = widget.teacherMaterialsController == null;
    _ownsStudentMaterialsController = widget.studentMaterialsController == null;
    _ownsTeacherAssessmentsController =
        widget.teacherAssessmentsController == null;
    _ownsStudentAssessmentsController =
        widget.studentAssessmentsController == null;

    _router = widget.router ?? AppRouter();
    _themeController = widget.themeController ?? ThemeController();
    _authController =
        widget.authController ??
        AuthController(gateway: ServerpodAuthGateway(client));

    final repository =
        widget.studentDashboardRepository ??
        (_useServerpodStudentDashboard
            ? ServerpodStudentDashboardRepository(client)
            : MockStudentDashboardRepository());

    _studentDashboardController =
        widget.studentDashboardController ??
        StudentDashboardController(repository: repository);

    final teacherRepository =
        widget.teacherDashboardRepository ??
        (_useServerpodTeacherDashboard
            ? ServerpodTeacherDashboardRepository(client)
            : MockTeacherDashboardRepository());

    _teacherDashboardController =
        widget.teacherDashboardController ??
        TeacherDashboardController(repository: teacherRepository);

    final materialsRepository =
        widget.materialsRepository ??
        (_useServerpodMaterials
            ? ServerpodMaterialsRepository(client)
            : MockMaterialsRepository());

    _teacherMaterialsController =
        widget.teacherMaterialsController ??
        TeacherMaterialsController(repository: materialsRepository);

    _studentMaterialsController =
        widget.studentMaterialsController ??
        StudentMaterialsController(repository: materialsRepository);

    final assessmentsRepository =
        widget.assessmentsRepository ??
        (_useServerpodAssessments
            ? ServerpodAssessmentsRepository(client)
            : MockAssessmentsRepository());

    _teacherAssessmentsController =
        widget.teacherAssessmentsController ??
        TeacherAssessmentsController(repository: assessmentsRepository);

    _studentAssessmentsController =
        widget.studentAssessmentsController ??
        StudentAssessmentsController(repository: assessmentsRepository);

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
    if (_ownsDashboardController) {
      _studentDashboardController.dispose();
    }
    if (_ownsTeacherDashboardController) {
      _teacherDashboardController.dispose();
    }
    if (_ownsTeacherMaterialsController) {
      _teacherMaterialsController.dispose();
    }
    if (_ownsStudentMaterialsController) {
      _studentMaterialsController.dispose();
    }
    if (_ownsTeacherAssessmentsController) {
      _teacherAssessmentsController.dispose();
    }
    if (_ownsStudentAssessmentsController) {
      _studentAssessmentsController.dispose();
    }
    super.dispose();
  }

  void _enterDemoPreview() {
    if (!widget.allowDemoPreview) return;
    setState(() => _isDemoPreviewActive = true);
  }

  void _exitDemoPreview() {
    setState(() => _isDemoPreviewActive = false);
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
        final isAuthenticated = _authController.isAuthenticated;
        final showWorkspace = isAuthenticated || _isDemoPreviewActive;
        final isOfflinePreview = !isAuthenticated && _isDemoPreviewActive;

        return MaterialApp(
          title: 'LearnPulse',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _themeController.themeMode,
          home: showWorkspace
              ? AppShell(
                  router: _router,
                  themeController: _themeController,
                  isAuthenticated: true,
                  userLabel: isOfflinePreview
                      ? 'Offline Demo Preview'
                      : _authController.accountDisplayLabel,
                  signOutLabel: isOfflinePreview ? 'Exit Preview' : 'Sign out',
                  onSignOut: isOfflinePreview
                      ? _exitDemoPreview
                      : (_authController.isBusy
                            ? null
                            : _authController.signOut),
                  body: _buildProtectedBody(
                    context,
                    isOfflinePreview: isOfflinePreview,
                  ),
                )
              : AuthScreen(
                  controller: _authController,
                  themeController: _themeController,
                  onPreviewWithoutBackend: widget.allowDemoPreview
                      ? _enterDemoPreview
                      : null,
                ),
        );
      },
    );
  }

  Widget _buildProtectedBody(
    BuildContext context, {
    required bool isOfflinePreview,
  }) {
    if (_router.currentRoute == AppRoute.studentDashboard) {
      return StudentDashboardScreen(
        controller: _studentDashboardController,
        onNavigate: _router.goTo,
        authenticatedEmail: isOfflinePreview
            ? 'Offline Demo Preview (No Auth)'
            : _authController.signedInEmail,
        onToggleTheme: () => _themeController.setThemeMode(
          _themeController.themeMode == ThemeMode.dark
              ? ThemeMode.light
              : ThemeMode.dark,
        ),
        onSignOut: isOfflinePreview
            ? _exitDemoPreview
            : (_authController.isBusy ? null : _authController.signOut),
      );
    }

    if (_router.currentRoute == AppRoute.studentMaterials) {
      return StudentMaterialsScreen(controller: _studentMaterialsController);
    }

    if (_router.currentRoute == AppRoute.studentAssessments) {
      return StudentAssessmentsScreen(
        controller: _studentAssessmentsController,
      );
    }

    if (_router.currentRoute == AppRoute.teacherDashboard) {
      return TeacherDashboardScreen(
        controller: _teacherDashboardController,
        onNavigate: _router.goTo,
        authenticatedEmail: isOfflinePreview
            ? 'Offline Demo Preview (No Auth)'
            : _authController.signedInEmail,
        onToggleTheme: () => _themeController.setThemeMode(
          _themeController.themeMode == ThemeMode.dark
              ? ThemeMode.light
              : ThemeMode.dark,
        ),
        onSignOut: isOfflinePreview
            ? _exitDemoPreview
            : (_authController.isBusy ? null : _authController.signOut),
      );
    }

    if (_router.currentRoute == AppRoute.teacherMaterials) {
      return TeacherMaterialsScreen(controller: _teacherMaterialsController);
    }

    if (_router.currentRoute == AppRoute.teacherAssessments) {
      return TeacherAssessmentsScreen(
        controller: _teacherAssessmentsController,
      );
    }

    return FoundationPlaceholderPage(
      route: _router.currentRoute,
      onSwitchWorkspace: _router.setRole,
      accountLabel: isOfflinePreview
          ? 'Offline Demo Preview'
          : _authController.accountDisplayLabel,
    );
  }
}
