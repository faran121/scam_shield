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
        color: color.withAlpha(cs.brightness == Brightness.dark ? 46 : 28),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: color),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Icon(icon, color: color, size: 34),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${(verdict.confidence * 100).round()}% confidence',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: cs.mutedSurface(150),
                    ),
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
