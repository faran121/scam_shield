import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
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
      body: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: capabilities.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) {
          final item = capabilities[index];
          return SectionCard(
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
                                    .read(protectionControllerProvider.notifier)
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
          );
        },
      ),
    );
  }
}
