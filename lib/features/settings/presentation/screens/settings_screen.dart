import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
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
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('Delete check history'),
            subtitle: const Text('Deletes local mock check records now.'),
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
              await ref.read(checkControllerProvider.notifier).deleteHistory();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Check history deleted.')),
                );
              }
            },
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
