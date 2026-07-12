abstract interface class AnalyticsService {
  Future<void> logScreenView(String name);
  Future<void> logCheckSubmitted(String inputType);
}

class MockAnalyticsService implements AnalyticsService {
  @override
  Future<void> logCheckSubmitted(String inputType) async {}

  @override
  Future<void> logScreenView(String name) async {}
}
