enum SubscriptionTier { free, pro, family }

extension SubscriptionTierX on SubscriptionTier {
  String get label => switch (this) {
    SubscriptionTier.free => 'Free',
    SubscriptionTier.pro => 'Pro',
    SubscriptionTier.family => 'Family',
  };

  bool get includesAutomaticProtection => this != SubscriptionTier.free;
  bool get includesGuardianMode => this == SubscriptionTier.family;
}

abstract interface class BillingService {
  Future<void> initialize();
  Future<SubscriptionTier> currentTier();
  Future<SubscriptionTier> purchase(SubscriptionTier tier);
  Future<void> restorePurchases();
}

class MockBillingService implements BillingService {
  SubscriptionTier _tier = SubscriptionTier.free;

  @override
  Future<void> initialize() async {}

  @override
  Future<SubscriptionTier> currentTier() async => _tier;

  @override
  Future<SubscriptionTier> purchase(SubscriptionTier tier) async {
    _tier = tier;
    return _tier;
  }

  @override
  Future<void> restorePurchases() async {
    _tier = SubscriptionTier.free;
  }
}
