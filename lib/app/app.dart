import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/widgets/app_error_widget.dart';
import 'router.dart';
import 'theme.dart';

final _scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

class ScamShieldApp extends ConsumerWidget {
  const ScamShieldApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ErrorWidget.builder = (details) => AppErrorWidget(error: details);
    final highContrast = ref.watch(highContrastProvider);
    final largeText = ref.watch(largeTextProvider);

    return MaterialApp.router(
      title: 'Scam Shield',
      scaffoldMessengerKey: _scaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
      theme: ScamShieldTheme.light(highContrast: highContrast),
      darkTheme: ScamShieldTheme.dark(highContrast: highContrast),
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        final cs = Theme.of(context).colorScheme;
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: largeText
                ? const TextScaler.linear(1.16)
                : mediaQuery.textScaler,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: cs.surface,
              border: Border(top: BorderSide(color: cs.outlineVariant)),
            ),
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
