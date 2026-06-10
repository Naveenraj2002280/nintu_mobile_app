import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/alerts/view/alerts_screen.dart';
import '../features/analytics/view/analytics_screen.dart';
import '../features/assistant/view/assistant_screen.dart';
import '../features/auth/view/login_screen.dart';
import '../features/auth/view/onboarding_screen.dart';
import '../features/auth/view/splash_screen.dart';
import '../features/history/view/report_history_screen.dart';
import '../features/home/view/home_screen.dart';
import '../features/profile/view/profile_screen.dart';
import '../features/shell/main_shell.dart';
import '../features/summary/view/executive_summary_screen.dart';
import '../features/upload/view/upload_report_screen.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const analytics = '/analytics';
  static const assistant = '/assistant';
  static const alerts = '/alerts';
  static const profile = '/profile';
  static const upload = '/upload';
  static const summary = '/summary';
  static const history = '/history';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(path: AppRoutes.onboarding, builder: (_, _) => const OnboardingScreen()),
      GoRoute(path: AppRoutes.upload, builder: (_, _) => const UploadReportScreen()),
      GoRoute(path: AppRoutes.summary, builder: (_, _) => const ExecutiveSummaryScreen()),
      GoRoute(path: AppRoutes.history, builder: (_, _) => const ReportHistoryScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.home, builder: (_, _) => const HomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.analytics, builder: (_, _) => const AnalyticsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.assistant, builder: (_, _) => const AssistantScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.alerts, builder: (_, _) => const AlertsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.profile, builder: (_, _) => const ProfileScreen()),
          ]),
        ],
      ),
    ],
  );
});
