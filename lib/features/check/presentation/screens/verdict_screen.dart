import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../../domain/entities/check_record.dart';
import '../../domain/entities/reputation_signal.dart';
import '../../domain/entities/scam_verdict.dart';
import '../controllers/check_controller.dart';
import '../widgets/verdict_banner.dart';

class VerdictScreen extends ConsumerWidget {
  const VerdictScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final record = ref.watch(checkControllerProvider).value?.currentCheck;
    final verdict = record?.verdict;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verdict'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.home),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PremiumBackground(
        child: verdict == null
            ? const _EmptyVerdict()
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.md,
                  AppSpacing.xl,
                ),
                children: [
                  VerdictBanner(verdict: verdict),
                  const SizedBox(height: AppSpacing.md),
                  _InputSummary(record: record!),
                  if (record.reputationSignals.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    _ReputationPanel(signals: record.reputationSignals),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  if (verdict.scamType != null)
                    SectionCard(
                      child: _DetailBlock(
                        title: 'Scam type',
                        children: [
                          StatusPill(
                            icon: Icons.category_outlined,
                            label: verdict.scamType!,
                          ),
                        ],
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
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => context.go(AppRoutes.home),
                          icon: const Icon(Icons.add_circle_outline),
                          label: const Text('New check'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: verdict.level == VerdictLevel.likelyScam
                              ? () => context.go(AppRoutes.report)
                              : null,
                          icon: const Icon(Icons.description_outlined),
                          label: const Text('Draft report'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class RecentChecksPreview extends ConsumerWidget {
  const RecentChecksPreview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checks = ref.watch(checkControllerProvider).value?.recentChecks ?? [];
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent checks',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (checks.isEmpty)
            const Text('Your checked items will appear here on this device.')
          else
            for (final check in checks.take(3))
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.shield_outlined),
                title: Text(check.verdict.scamType ?? 'Cautious guidance'),
                subtitle: Text(check.inputSummary),
                onTap: () => context.go(AppRoutes.verdict),
              ),
        ],
      ),
    );
  }
}

class _InputSummary extends StatelessWidget {
  const _InputSummary({required this.record});

  final CheckRecord record;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Checked item',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(record.inputSummary),
        ],
      ),
    );
  }
}

class _ReputationPanel extends StatelessWidget {
  const _ReputationPanel({required this.signals});

  final List<ReputationSignal> signals;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Reputation signals',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final signal in signals)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                signal.kind == ReputationKind.link
                    ? Icons.link
                    : Icons.phone_outlined,
              ),
              title: Text(signal.summary),
              subtitle: Text(signal.signals.join('\n')),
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
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
        ),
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
