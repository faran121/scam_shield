import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            const SizedBox(height: AppSpacing.md),
            ScreenHero(
              icon: Icons.shield_moon_outlined,
              title: 'Scam Shield',
              body:
                  'A calm second opinion for suspicious texts, links, calls, and family emergency requests.',
              trailing: FilledButton.icon(
                onPressed: () => context.go(AppRoutes.home),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Start checking'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  _OnboardingPoint(
                    icon: Icons.speed_outlined,
                    color: cs.primary,
                    title: 'Plain verdicts',
                    body:
                        'Safe, suspicious, or likely scam with red flags and next steps.',
                  ),
                  const Divider(height: AppSpacing.xl),
                  _OnboardingPoint(
                    icon: Icons.family_restroom,
                    color: cs.tertiary,
                    title: 'Guardian consent',
                    body:
                        'Family alerts stay scoped: summary-only unless details are allowed.',
                  ),
                  const Divider(height: AppSpacing.xl),
                  _OnboardingPoint(
                    icon: Icons.lock_outline,
                    color: cs.secondary,
                    title: 'Private by design',
                    body:
                        'AI and reputation secrets live on Edge Functions, not in the app.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPoint extends StatelessWidget {
  const _OnboardingPoint({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: color.withAlpha(34),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Icon(icon, color: color),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 2),
              Text(body),
            ],
          ),
        ),
      ],
    );
  }
}
