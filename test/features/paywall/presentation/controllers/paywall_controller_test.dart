import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/paywall/presentation/controllers/paywall_controller.dart';
import 'package:scam_shield/services/billing/billing_service.dart';

void main() {
  test('mock purchase upgrades to family tier', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(paywallControllerProvider.future);
    await container
        .read(paywallControllerProvider.notifier)
        .purchase(SubscriptionTier.family);

    final state = container.read(paywallControllerProvider).value;
    expect(state?.tier, SubscriptionTier.family);
    expect(state?.tier.includesGuardianMode, isTrue);
  });
}
