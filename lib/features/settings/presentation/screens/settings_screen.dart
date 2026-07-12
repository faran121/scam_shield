import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';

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
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          SwitchListTile(
            title: const Text('Large text'),
            value: ref.watch(largeTextProvider),
            onChanged: (value) =>
                ref.read(largeTextProvider.notifier).state = value,
          ),
          SwitchListTile(
            title: const Text('High contrast'),
            value: ref.watch(highContrastProvider),
            onChanged: (value) =>
                ref.read(highContrastProvider.notifier).state = value,
          ),
          const ListTile(
            leading: Icon(Icons.delete_outline),
            title: Text('Delete check history'),
            subtitle: Text('Wired in Phase 8 with backend deletion.'),
          ),
          ListTile(
            leading: const Icon(Icons.workspace_premium_outlined),
            title: const Text('Subscription'),
            subtitle: const Text('Free, Pro, and Family plan controls.'),
            onTap: () => context.go(AppRoutes.paywall),
          ),
          ListTile(
            leading: const Icon(Icons.campaign_outlined),
            title: const Text('Awareness feed'),
            subtitle: const Text(
              'Trending scam patterns from aggregated reports.',
            ),
            onTap: () => context.go(AppRoutes.awareness),
          ),
        ],
      ),
    );
  }
}
