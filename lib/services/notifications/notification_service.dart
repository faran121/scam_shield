abstract interface class NotificationService {
  Future<void> initialize();
  Future<void> showGuardianAlert(String summary);
}

class MockNotificationService implements NotificationService {
  @override
  Future<void> initialize() async {}

  @override
  Future<void> showGuardianAlert(String summary) async {}
}
