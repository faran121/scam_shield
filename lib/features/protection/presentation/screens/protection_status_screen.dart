import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../data/repositories/mock_protection_repository.dart';

class ProtectionStatusScreen extends ConsumerWidget {
  const ProtectionStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final capabilities = ref
        .watch(protectionRepositoryProvider)
        .capabilitiesForCurrentDevice();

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
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                item.available
                    ? Icons.check_circle_outline
                    : Icons.info_outline,
              ),
              title: Text(item.title),
              subtitle: Text('${item.status}\n${item.detail}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
