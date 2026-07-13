import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../../../check/presentation/controllers/check_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.home),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PremiumBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xl,
          ),
          children: [
            const ScreenHero(
              icon: Icons.tune_outlined,
              title: 'Settings',
              body:
                  'Accessibility, privacy controls, subscriptions, and safety education.',
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionCard(
              child: Column(
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Large text'),
                    value: ref.watch(largeTextProvider),
                    onChanged: (value) =>
                        ref.read(largeTextProvider.notifier).state = value,
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('High contrast'),
                    value: ref.watch(highContrastProvider),
                    onChanged: (value) =>
                        ref.read(highContrastProvider.notifier).state = value,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            IconTile(
              icon: Icons.delete_outline,
              title: 'Delete check history',
              subtitle: 'Deletes local mock check records now.',
              onTap: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Delete check history?'),
                    content: const Text(
                      'This removes the check records stored in this mock build. Production deletion will also call the backend deletion endpoint.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
                if (confirmed != true) return;
                await ref
                    .read(checkControllerProvider.notifier)
                    .deleteHistory();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Check history deleted.')),
                  );
                }
              },
            ),
            const SizedBox(height: AppSpacing.md),
            IconTile(
              icon: Icons.workspace_premium_outlined,
              title: 'Subscription',
              subtitle: 'Free, Pro, and Family plan controls.',
              onTap: () => context.go(AppRoutes.paywall),
            ),
            const SizedBox(height: AppSpacing.md),
            IconTile(
              icon: Icons.campaign_outlined,
              title: 'Awareness feed',
              subtitle: 'Trending scam patterns from aggregated reports.',
              onTap: () => context.go(AppRoutes.awareness),
            ),
          ],
        ),
      ),
    );
  }
}
