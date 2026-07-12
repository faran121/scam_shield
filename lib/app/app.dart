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

    return MaterialApp.router(
      title: 'Scam Shield',
      scaffoldMessengerKey: _scaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
      theme: ScamShieldTheme.light(),
      darkTheme: ScamShieldTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => ColoredBox(
        color: Theme.of(context).colorScheme.surface,
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
