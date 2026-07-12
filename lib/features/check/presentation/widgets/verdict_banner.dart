import 'package:flutter/material.dart';

import '../../../../app/theme.dart';
import '../../domain/entities/scam_verdict.dart';

class VerdictBanner extends StatelessWidget {
  const VerdictBanner({required this.verdict, super.key});

  final ScamVerdict verdict;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final (label, icon, color) = switch (verdict.level) {
      VerdictLevel.safe => (
        'Likely safe, still verify',
        Icons.check_circle,
        cs.primary,
      ),
      VerdictLevel.suspicious => (
        'Suspicious',
        Icons.warning_rounded,
        cs.secondary,
      ),
      VerdictLevel.likelyScam => (
        'Likely scam',
        Icons.report_rounded,
        cs.error,
      ),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withAlpha(cs.brightness == Brightness.dark ? 55 : 34),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: color.withAlpha(185), width: 1.35),
        boxShadow: [
          if (cs.brightness == Brightness.light)
            BoxShadow(
              color: color.withAlpha(22),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Icon(icon, color: Colors.white, size: 26),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      height: 1.05,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Text(
                  '${(verdict.confidence * 100).round()}% confidence',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                Text(
                  'Guidance, not a guarantee',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: cs.mutedSurface(160),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              verdict.explanation,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
