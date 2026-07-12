import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/analytics/analytics_service.dart';
import '../services/auth/auth_service.dart';
import '../services/billing/billing_service.dart';
import '../services/crash/crash_reporting_service.dart';
import '../services/notifications/notification_service.dart';
import '../services/remote_config/remote_config_service.dart';

final authServiceProvider = Provider<AuthService>((ref) => MockAuthService());
final notificationServiceProvider = Provider<NotificationService>(
  (ref) => MockNotificationService(),
);
final analyticsServiceProvider = Provider<AnalyticsService>(
  (ref) => MockAnalyticsService(),
);
final billingServiceProvider = Provider<BillingService>(
  (ref) => MockBillingService(),
);
final remoteConfigServiceProvider = Provider<RemoteConfigService>(
  (ref) => MockRemoteConfigService(),
);
final crashReportingServiceProvider = Provider<CrashReportingService>(
  (ref) => MockCrashReportingService(),
);
