import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.shield_moon_outlined, size: 56, color: cs.primary),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Scam Shield',
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Fast, cautious scam checks for texts, links, screenshots, phone numbers, and calls.',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Spacer(),
              const _OnboardingPoint(
                icon: Icons.speed_outlined,
                title: 'Verdicts in plain language',
                body:
                    'See what looks risky, why it matters, and what to do next.',
              ),
              const _OnboardingPoint(
                icon: Icons.family_restroom,
                title: 'Family Guardian mode',
                body: 'Protect a family member with consent and scoped alerts.',
              ),
              const _OnboardingPoint(
                icon: Icons.lock_outline,
                title: 'Private by design',
                body:
                    'Third-party AI and reputation keys stay on Supabase Edge Functions, never in the app.',
              ),
              const Spacer(),
              FilledButton(
                onPressed: () => context.go(AppRoutes.home),
                child: const Text('Start checking'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPoint extends StatelessWidget {
  const _OnboardingPoint({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
