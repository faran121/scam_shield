import 'package:flutter/material.dart';

import '../../app/theme.dart';

class SectionCard extends StatelessWidget {
  const SectionCard({required this.child, this.padding, super.key});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: cs.brightness == Brightness.light
              ? const [Color(0xFFFFFFFF), Color(0xFFFFF0E5)]
              : const [Color(0xFF251915), Color(0xFF17110F)],
        ),
        border: Border.all(color: cs.outlineVariant.withAlpha(210), width: 1.4),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withAlpha(
              cs.brightness == Brightness.light ? 22 : 42,
            ),
            blurRadius: 30,
            spreadRadius: -10,
            offset: const Offset(0, 18),
          ),
          BoxShadow(
            color: Colors.white.withAlpha(
              cs.brightness == Brightness.light ? 135 : 18,
            ),
            blurRadius: 18,
            spreadRadius: -12,
            offset: const Offset(-8, -8),
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppSpacing.lg),
        child: child,
      ),
    );
  }
}
