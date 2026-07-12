import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../services/billing/billing_service.dart';

class PaywallState {
  const PaywallState({required this.tier, required this.b2bHooksEnabled});

  final SubscriptionTier tier;
  final bool b2bHooksEnabled;
}

final paywallControllerProvider =
    AsyncNotifierProvider<PaywallController, PaywallState>(
      PaywallController.new,
    );

class PaywallController extends AsyncNotifier<PaywallState> {
  @override
  Future<PaywallState> build() async {
    final billing = ref.watch(billingServiceProvider);
    return PaywallState(
      tier: await billing.currentTier(),
      b2bHooksEnabled: ref.watch(remoteConfigServiceProvider).b2bHooksEnabled,
    );
  }

  Future<void> purchase(SubscriptionTier tier) async {
    final previous = state.value;
    state = const AsyncValue.loading();
    final billing = ref.read(billingServiceProvider);
    final updated = await billing.purchase(tier);
    state = AsyncValue.data(
      PaywallState(
        tier: updated,
        b2bHooksEnabled:
            previous?.b2bHooksEnabled ??
            ref.read(remoteConfigServiceProvider).b2bHooksEnabled,
      ),
    );
  }

  Future<void> restore() async {
    final billing = ref.read(billingServiceProvider);
    await billing.restorePurchases();
    state = AsyncValue.data(
      PaywallState(
        tier: await billing.currentTier(),
        b2bHooksEnabled: ref.read(remoteConfigServiceProvider).b2bHooksEnabled,
      ),
    );
  }
}
