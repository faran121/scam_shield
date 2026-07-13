import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../../domain/entities/guardian_alert.dart';
import '../../domain/entities/guardian_link.dart';
import '../controllers/guardian_controller.dart';

class GuardianScreen extends ConsumerStatefulWidget {
  const GuardianScreen({super.key});

  @override
  ConsumerState<GuardianScreen> createState() => _GuardianScreenState();
}

class _GuardianScreenState extends ConsumerState<GuardianScreen> {
  final _nameController = TextEditingController(text: 'Mom');
  bool _detailSharing = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final guardianState = ref.watch(guardianControllerProvider);
    final data = guardianState.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Guardian'),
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
              icon: Icons.family_restroom,
              title: 'Family Guardian',
              body:
                  'Set up consent-based alerts for someone you protect. By default, guardians see summary-only safety alerts.',
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Protected person',
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Allow guardian to see details'),
                    subtitle: const Text('Otherwise alerts are summary-only.'),
                    value: _detailSharing,
                    onChanged: (value) =>
                        setState(() => _detailSharing = value),
                  ),
                  FilledButton.icon(
                    onPressed: guardianState.isLoading
                        ? null
                        : () => ref
                              .read(guardianControllerProvider.notifier)
                              .createInvitation(_nameController.text),
                    icon: const Icon(Icons.link),
                    label: const Text('Create invite'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  OutlinedButton.icon(
                    onPressed:
                        (data?.links.isEmpty ?? true) || guardianState.isLoading
                        ? null
                        : () => ref
                              .read(guardianControllerProvider.notifier)
                              .acceptLatest(
                                detailSharingEnabled: _detailSharing,
                              ),
                    icon: const Icon(Icons.verified_user_outlined),
                    label: const Text('Accept with consent'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _LinksPanel(links: data?.links ?? const []),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed:
                  data?.links.any(
                        (l) => l.status == GuardianLinkStatus.active,
                      ) ??
                      false
                  ? () => ref
                        .read(guardianControllerProvider.notifier)
                        .simulateAlert()
                  : null,
              icon: const Icon(Icons.notifications_active_outlined),
              label: const Text('Simulate suspicious alert'),
            ),
            const SizedBox(height: AppSpacing.md),
            _AlertsPanel(alerts: data?.alerts ?? const []),
          ],
        ),
      ),
    );
  }
}

class _LinksPanel extends StatelessWidget {
  const _LinksPanel({required this.links});

  final List<GuardianLink> links;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Linked family',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (links.isEmpty)
            const Text('No Guardian invitations yet.')
          else
            for (final link in links)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.family_restroom),
                title: Text(link.protectedName),
                subtitle: Text(
                  '${link.status.name} · ${link.detailSharingEnabled ? 'details allowed' : 'summary only'}',
                ),
              ),
        ],
      ),
    );
  }
}

class _AlertsPanel extends StatelessWidget {
  const _AlertsPanel({required this.alerts});

  final List<GuardianAlert> alerts;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Guardian dashboard',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (alerts.isEmpty)
            const Text(
              'Suspicious checks from protected family members appear here.',
            )
          else
            for (final alert in alerts)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.warning_amber_rounded),
                title: Text(alert.summary),
                subtitle: Text(alert.detail ?? 'Summary-only alert'),
              ),
        ],
      ),
    );
  }
}
