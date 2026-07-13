import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../../domain/entities/protection_capability.dart';
import '../controllers/protection_controller.dart';

class ProtectionStatusScreen extends ConsumerWidget {
  const ProtectionStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final capabilities = ref.watch(protectionControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Protection'),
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
              icon: Icons.verified_user_outlined,
              title: 'Protection status',
              body:
                  'Automatic protection depends on what each platform allows. Manual checks stay available everywhere.',
            ),
            const SizedBox(height: AppSpacing.lg),
            for (final item in capabilities) ...[
              SectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        item.enabled
                            ? Icons.check_circle_outline
                            : Icons.info_outline,
                      ),
                      title: Text(item.title),
                      subtitle: Text('${item.status}\n${item.detail}'),
                      isThreeLine: true,
                      trailing: item.feature == ProtectionFeature.manualShare
                          ? const Icon(Icons.lock_open_outlined)
                          : Switch(
                              value: item.enabled,
                              onChanged: item.available
                                  ? (enabled) => ref
                                        .read(
                                          protectionControllerProvider.notifier,
                                        )
                                        .setEnabled(
                                          feature: item.feature,
                                          enabled: enabled,
                                        )
                                  : null,
                            ),
                    ),
                    if (item.feature != ProtectionFeature.manualShare)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: item.available
                              ? () => ref
                                    .read(protectionControllerProvider.notifier)
                                    .setEnabled(
                                      feature: item.feature,
                                      enabled: true,
                                    )
                              : null,
                          icon: const Icon(Icons.settings_outlined),
                          label: Text(item.actionLabel),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
        ),
      ),
    );
  }
}
