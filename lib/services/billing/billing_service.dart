abstract interface class BillingService {
  Future<void> initialize();
  Future<bool> isSubscribed();
  Future<void> restorePurchases();
}

class MockBillingService implements BillingService {
  @override
  Future<void> initialize() async {}

  @override
  Future<bool> isSubscribed() async => false;

  @override
  Future<void> restorePurchases() async {}
}
