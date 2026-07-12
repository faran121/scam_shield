import 'package:flutter/material.dart';

import '../../app/theme.dart';

class SectionCard extends StatelessWidget {
  const SectionCard({required this.child, this.padding, super.key});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: cs.brightness == Brightness.light
            ? const Color(0xFFFFFCF8)
            : cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: cs.outlineVariant, width: 1.25),
        boxShadow: [
          if (cs.brightness == Brightness.light)
            BoxShadow(
              color: const Color(0xFF7A3E20).withAlpha(18),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
        ],
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppSpacing.md),
        child: child,
      ),
    );
  }
}
