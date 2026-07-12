import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../../domain/entities/check_input.dart';
import '../controllers/check_controller.dart';
import 'verdict_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _controller = TextEditingController(
    text:
        'URGENT: Your bank account is locked. Verify your account now or it will be closed.',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(checkControllerProvider);
    final checkState = state.value;

    ref.listen(checkControllerProvider, (previous, next) {
      if (next.hasValue && next.value?.currentCheck != null) {
        context.go(AppRoutes.verdict);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scam Shield'),
        actions: [
          IconButton(
            tooltip: 'Awareness feed',
            onPressed: () => context.go(AppRoutes.awareness),
            icon: const Icon(Icons.campaign_outlined),
          ),
          IconButton(
            tooltip: 'Protection status',
            onPressed: () => context.go(AppRoutes.protection),
            icon: const Icon(Icons.verified_user_outlined),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.go(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xl,
          ),
          children: [
            ScreenHero(
              icon: Icons.radar_outlined,
              title: 'Check before you act',
              body:
                  'Paste the message, link, phone number, or call notes. Scam Shield reads for pressure, impersonation, and unsafe payment patterns.',
              trailing: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: const [
                  StatusPill(icon: Icons.lock_outline, label: 'No app secrets'),
                  StatusPill(
                    icon: Icons.verified_user_outlined,
                    label: 'Cautious by default',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'What are you checking?',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SegmentedButton<CheckInputType>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(
                        value: CheckInputType.text,
                        icon: Icon(Icons.chat_bubble_outline),
                        label: Text('Text'),
                      ),
                      ButtonSegment(
                        value: CheckInputType.link,
                        icon: Icon(Icons.link),
                        label: Text('Link'),
                      ),
                      ButtonSegment(
                        value: CheckInputType.phoneNumber,
                        icon: Icon(Icons.phone_outlined),
                        label: Text('Phone'),
                      ),
                      ButtonSegment(
                        value: CheckInputType.callLog,
                        icon: Icon(Icons.record_voice_over_outlined),
                        label: Text('Call'),
                      ),
                    ],
                    selected: {checkState?.inputType ?? CheckInputType.text},
                    onSelectionChanged: (selection) => ref
                        .read(checkControllerProvider.notifier)
                        .selectInputType(selection.first),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _controller,
                    minLines: 5,
                    maxLines: 9,
                    textInputAction: TextInputAction.newline,
                    decoration: const InputDecoration(
                      labelText: 'Paste content to inspect',
                      hintText: 'Message, link, phone number, or call notes',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  FilledButton.icon(
                    onPressed: state.isLoading
                        ? null
                        : () => ref
                              .read(checkControllerProvider.notifier)
                              .analyze(_controller.text),
                    icon: state.isLoading
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.shield_outlined),
                    label: Text(state.isLoading ? 'Checking...' : 'Check now'),
                  ),
                  if (state.hasError) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Could not analyze that. Please try again.',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Fast paths',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: AppSpacing.sm),
            GridView.count(
              crossAxisCount: MediaQuery.sizeOf(context).width > 520 ? 4 : 2,
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.35,
              children: [
                _QuickTile(
                  icon: Icons.link,
                  label: 'Link',
                  detail: 'Lookalike URL',
                  onTap: () {
                    ref
                        .read(checkControllerProvider.notifier)
                        .selectInputType(CheckInputType.link);
                    _controller.text = 'https://bank-secure-login.example';
                  },
                ),
                _QuickTile(
                  icon: Icons.phone_callback_outlined,
                  label: 'Call',
                  detail: 'Urgent caller',
                  onTap: () {
                    ref
                        .read(checkControllerProvider.notifier)
                        .selectInputType(CheckInputType.callLog);
                    _controller.text =
                        'Caller said my grandson was in trouble and needed a wire transfer urgently.';
                  },
                ),
                _QuickTile(
                  icon: Icons.pin_outlined,
                  label: 'Phone',
                  detail: 'Reputation',
                  onTap: () {
                    ref
                        .read(checkControllerProvider.notifier)
                        .selectInputType(CheckInputType.phoneNumber);
                    _controller.text = '+1 555 010 0000';
                  },
                ),
                _QuickTile(
                  icon: Icons.family_restroom,
                  label: 'Guardian',
                  detail: 'Family alerts',
                  onTap: () => context.go(AppRoutes.guardian),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            const RecentChecksPreview(),
          ],
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.label,
    required this.detail,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: BorderSide(color: cs.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: cs.primary),
              const Spacer(),
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
              Text(
                detail,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: cs.mutedSurface(155)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
