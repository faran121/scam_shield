import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/section_card.dart';
import '../../domain/entities/scam_verdict.dart';
import '../controllers/check_controller.dart';
import '../widgets/verdict_banner.dart';

class VerdictScreen extends ConsumerWidget {
  const VerdictScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verdict = ref.watch(checkControllerProvider).value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verdict'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.home),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: verdict == null
          ? const _EmptyVerdict()
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                VerdictBanner(verdict: verdict),
                const SizedBox(height: AppSpacing.md),
                if (verdict.scamType != null)
                  SectionCard(
                    child: _DetailBlock(
                      title: 'Scam type',
                      children: [Text(verdict.scamType!)],
                    ),
                  ),
                const SizedBox(height: AppSpacing.md),
                SectionCard(
                  child: _DetailBlock(
                    title: 'Why it was flagged',
                    children: [
                      for (final flag in verdict.redFlags) _Bullet(flag),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                SectionCard(
                  child: _DetailBlock(
                    title: 'What to do next',
                    children: [
                      for (final action in verdict.recommendedActions)
                        _Bullet(action),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  AppConstants.guidanceDisclaimer,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton.icon(
                  onPressed: verdict.level == VerdictLevel.likelyScam
                      ? () => context.go(AppRoutes.report)
                      : null,
                  icon: const Icon(Icons.description_outlined),
                  label: const Text('Draft report'),
                ),
              ],
            ),
    );
  }
}

class RecentChecksPreview extends ConsumerWidget {
  const RecentChecksPreview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verdict = ref.watch(checkControllerProvider).value;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent checks', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          if (verdict == null)
            const Text('Your checked items will appear here on this device.')
          else
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.shield_outlined),
              title: Text(verdict.scamType ?? 'Cautious guidance'),
              subtitle: Text(verdict.explanation),
              onTap: () => context.go(AppRoutes.verdict),
            ),
        ],
      ),
    );
  }
}

class _DetailBlock extends StatelessWidget {
  const _DetailBlock({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        ...children,
      ],
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _EmptyVerdict extends StatelessWidget {
  const _EmptyVerdict();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shield_outlined, size: 48),
            const SizedBox(height: AppSpacing.md),
            const Text('No verdict yet'),
            const SizedBox(height: AppSpacing.md),
            FilledButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Check something'),
            ),
          ],
        ),
      ),
    );
  }
}
