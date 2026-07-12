abstract interface class CrashReportingService {
  Future<void> recordError(Object error, StackTrace stackTrace);
}

class MockCrashReportingService implements CrashReportingService {
  @override
  Future<void> recordError(Object error, StackTrace stackTrace) async {}
}
