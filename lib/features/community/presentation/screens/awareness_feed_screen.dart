import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../controllers/awareness_controller.dart';

class AwarenessFeedScreen extends ConsumerWidget {
  const AwarenessFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(awarenessControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Awareness'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.home),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PremiumBackground(
        child: state.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) =>
              const Center(child: Text('Could not load awareness feed.')),
          data: (items) => ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            itemCount: items.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const ScreenHero(
                      icon: Icons.campaign_outlined,
                      title: 'Trending scams',
                      body:
                          'Aggregated patterns from community reports. No individual reporter details are shown.',
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FilledButton.icon(
                      onPressed: () => ref
                          .read(awarenessControllerProvider.notifier)
                          .reportPattern(
                            pattern: 'New lookalike support message',
                            scamType: 'Tech support scam',
                          ),
                      icon: const Icon(Icons.flag_outlined),
                      label: const Text('Add anonymized mock report'),
                    ),
                  ],
                );
              }
              final item = items[index - 1];
              return SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    StatusPill(
                      icon: Icons.trending_up,
                      label: '${item.scamType} - ${item.reportCount} reports',
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(item.summary),
                    const SizedBox(height: AppSpacing.sm),
                    for (final action in item.actions)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('- '),
                            Expanded(child: Text(action)),
                          ],
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
