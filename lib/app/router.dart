import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/check/presentation/screens/home_screen.dart';
import '../features/check/presentation/screens/verdict_screen.dart';
import '../features/community/presentation/screens/awareness_feed_screen.dart';
import '../features/guardian/presentation/screens/guardian_screen.dart';
import '../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../features/paywall/presentation/screens/paywall_screen.dart';
import '../features/protection/presentation/screens/protection_status_screen.dart';
import '../features/reports/presentation/screens/report_review_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';

abstract final class AppRoutes {
  static const onboarding = '/onboarding';
  static const home = '/';
  static const verdict = '/verdict';
  static const report = '/report';
  static const guardian = '/guardian';
  static const protection = '/protection';
  static const awareness = '/awareness';
  static const paywall = '/paywall';
  static const settings = '/settings';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.onboarding,
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.verdict,
        builder: (context, state) => const VerdictScreen(),
      ),
      GoRoute(
        path: AppRoutes.report,
        builder: (context, state) => const ReportReviewScreen(),
      ),
      GoRoute(
        path: AppRoutes.guardian,
        builder: (context, state) => const GuardianScreen(),
      ),
      GoRoute(
        path: AppRoutes.protection,
        builder: (context, state) => const ProtectionStatusScreen(),
      ),
      GoRoute(
        path: AppRoutes.awareness,
        builder: (context, state) => const AwarenessFeedScreen(),
      ),
      GoRoute(
        path: AppRoutes.paywall,
        builder: (context, state) => const PaywallScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
