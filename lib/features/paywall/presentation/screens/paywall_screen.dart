import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../../../../services/billing/billing_service.dart';
import '../controllers/paywall_controller.dart';

class PaywallScreen extends ConsumerWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(paywallControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upgrade'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.settings),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PremiumBackground(
        child: state.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) =>
              const Center(child: Text('Could not load subscriptions.')),
          data: (data) => ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              const ScreenHero(
                icon: Icons.workspace_premium_outlined,
                title: 'Protection plans',
                body:
                    'Manual checks stay free. Upgrade for automatic protection and family coverage.',
              ),
              const SizedBox(height: AppSpacing.lg),
              for (final tier in SubscriptionTier.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: _TierCard(
                    tier: tier,
                    selected: data.tier == tier,
                    onPressed: tier == SubscriptionTier.free
                        ? null
                        : () => ref
                              .read(paywallControllerProvider.notifier)
                              .purchase(tier),
                  ),
                ),
              OutlinedButton.icon(
                onPressed: () =>
                    ref.read(paywallControllerProvider.notifier).restore(),
                icon: const Icon(Icons.restore),
                label: const Text('Restore purchases'),
              ),
              if (data.b2bHooksEnabled) ...[
                const SizedBox(height: AppSpacing.md),
                const SectionCard(
                  child: Text('Institutional protection hooks are enabled.'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TierCard extends StatelessWidget {
  const _TierCard({
    required this.tier,
    required this.selected,
    required this.onPressed,
  });

  final SubscriptionTier tier;
  final bool selected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final copy = switch (tier) {
      SubscriptionTier.free =>
        'Unlimited manual share-and-check stays free and fast.',
      SubscriptionTier.pro =>
        'Automatic protection setup, report drafting, and priority processing.',
      SubscriptionTier.family =>
        'Pro features plus Guardian mode for multiple protected family members.',
    };
    final price = switch (tier) {
      SubscriptionTier.free => '\$0',
      SubscriptionTier.pro => '~\$4.99/mo',
      SubscriptionTier.family => '~\$9.99/mo',
    };
    return SectionCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  tier.label,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
              if (selected) const Icon(Icons.check_circle_outline),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(price),
          const SizedBox(height: AppSpacing.sm),
          Text(copy),
          const SizedBox(height: AppSpacing.md),
          FilledButton(
            onPressed: onPressed,
            child: Text(selected ? 'Current plan' : 'Choose ${tier.label}'),
          ),
        ],
      ),
    );
  }
}
