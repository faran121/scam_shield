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
      body: PremiumBackground(
        child: SafeArea(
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
                    'Paste a suspicious message, link, phone number, or call note. Scam Shield explains the risk in plain language.',
                trailing: const StatusPill(
                  icon: Icons.lock_outline,
                  label: 'Private check',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'New safety check',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  height: 1.05,
                                ),
                          ),
                        ),
                        StatusPill(
                          icon: Icons.auto_awesome_outlined,
                          label: _inputLabel(
                            checkState?.inputType ?? CheckInputType.text,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _InputTypeSelector(
                      selected: checkState?.inputType ?? CheckInputType.text,
                      onSelected: (type) => ref
                          .read(checkControllerProvider.notifier)
                          .selectInputType(type),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextField(
                      controller: _controller,
                      minLines: 4,
                      maxLines: 7,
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
                      label: Text(
                        state.isLoading ? 'Checking...' : 'Check safety',
                      ),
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
              _FastPaths(
                onLink: () {
                  ref
                      .read(checkControllerProvider.notifier)
                      .selectInputType(CheckInputType.link);
                  _controller.text = 'https://bank-secure-login.example';
                },
                onCall: () {
                  ref
                      .read(checkControllerProvider.notifier)
                      .selectInputType(CheckInputType.callLog);
                  _controller.text =
                      'Caller said my grandson was in trouble and needed a wire transfer urgently.';
                },
                onPhone: () {
                  ref
                      .read(checkControllerProvider.notifier)
                      .selectInputType(CheckInputType.phoneNumber);
                  _controller.text = '+1 555 010 0000';
                },
                onGuardian: () => context.go(AppRoutes.guardian),
              ),
              const SizedBox(height: AppSpacing.lg),
              const RecentChecksPreview(),
            ],
          ),
        ),
      ),
    );
  }

  String _inputLabel(CheckInputType type) => switch (type) {
    CheckInputType.text => 'Text',
    CheckInputType.screenshot => 'Shot',
    CheckInputType.link => 'Link',
    CheckInputType.phoneNumber => 'Phone',
    CheckInputType.callLog => 'Call',
  };
}

class _InputTypeSelector extends StatelessWidget {
  const _InputTypeSelector({required this.selected, required this.onSelected});

  final CheckInputType selected;
  final ValueChanged<CheckInputType> onSelected;

  @override
  Widget build(BuildContext context) {
    final items = [
      _InputTypeItem(
        type: CheckInputType.text,
        icon: Icons.chat_bubble_outline,
        label: 'Text',
      ),
      _InputTypeItem(
        type: CheckInputType.link,
        icon: Icons.link,
        label: 'Link',
      ),
      _InputTypeItem(
        type: CheckInputType.screenshot,
        icon: Icons.screenshot_monitor_outlined,
        label: 'Shot',
      ),
      _InputTypeItem(
        type: CheckInputType.phoneNumber,
        icon: Icons.phone_outlined,
        label: 'Phone',
      ),
      _InputTypeItem(
        type: CheckInputType.callLog,
        icon: Icons.record_voice_over_outlined,
        label: 'Call',
      ),
    ];

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final item in items)
          _TypeChip(
            icon: item.icon,
            label: item.label,
            selected: selected == item.type,
            onTap: () => onSelected(item.type),
          ),
      ],
    );
  }
}

class _InputTypeItem {
  const _InputTypeItem({
    required this.type,
    required this.icon,
    required this.label,
  });

  final CheckInputType type;
  final IconData icon;
  final String label;
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final gradient = selected
        ? LinearGradient(colors: [cs.primary, cs.secondary])
        : null;
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 82, minHeight: 42),
      child: Material(
        color: selected ? Colors.transparent : cs.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: BorderSide(
            color: selected ? cs.primary.withAlpha(170) : cs.outlineVariant,
            width: 1.25,
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            gradient: gradient,
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: cs.primary.withAlpha(42),
                      blurRadius: 18,
                      spreadRadius: -7,
                      offset: const Offset(0, 9),
                    ),
                  ]
                : null,
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 18,
                    color: selected ? cs.onPrimary : cs.primary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: selected ? cs.onPrimary : cs.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FastPaths extends StatelessWidget {
  const _FastPaths({
    required this.onLink,
    required this.onCall,
    required this.onPhone,
    required this.onGuardian,
  });

  final VoidCallback onLink;
  final VoidCallback onCall;
  final VoidCallback onPhone;
  final VoidCallback onGuardian;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            child: Text(
              'Fast paths',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _QuickTile(
            icon: Icons.link,
            label: 'Check a lookalike link',
            onTap: onLink,
          ),
          const SizedBox(height: AppSpacing.xs),
          _QuickTile(
            icon: Icons.phone_callback_outlined,
            label: 'Review an urgent call',
            onTap: onCall,
          ),
          const SizedBox(height: AppSpacing.xs),
          _QuickTile(
            icon: Icons.pin_outlined,
            label: 'Look up a phone number',
            onTap: onPhone,
          ),
          const SizedBox(height: AppSpacing.xs),
          _QuickTile(
            icon: Icons.family_restroom,
            label: 'Open Family Guardian',
            onTap: onGuardian,
          ),
        ],
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.brightness == Brightness.light
          ? Colors.white.withAlpha(184)
          : cs.surfaceContainerHighest.withAlpha(120),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        side: BorderSide(color: cs.outlineVariant.withAlpha(190), width: 1.2),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: cs.primary.withAlpha(22),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  child: Icon(icon, color: cs.primary, size: 18),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: cs.mutedSurface(140),
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
