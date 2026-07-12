import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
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

    ref.listen(checkControllerProvider, (previous, next) {
      if (next.hasValue && next.value != null) context.go(AppRoutes.verdict);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scam Shield'),
        actions: [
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
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Text(
              'Check anything suspicious',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Paste a text, link, phone number, or call note. Scam Shield gives cautious guidance in plain language.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _controller,
                    minLines: 5,
                    maxLines: 9,
                    textInputAction: TextInputAction.newline,
                    decoration: const InputDecoration(
                      labelText: 'Suspicious content',
                      hintText: 'Paste message, link, or call notes',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  FilledButton.icon(
                    onPressed: state.isLoading
                        ? null
                        : () => ref
                              .read(checkControllerProvider.notifier)
                              .analyzeText(_controller.text),
                    icon: state.isLoading
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.shield_outlined),
                    label: Text(state.isLoading ? 'Checking...' : 'Check now'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                _QuickAction(
                  icon: Icons.link,
                  label: 'Check link',
                  onTap: () =>
                      _controller.text = 'https://bank-secure-login.example',
                ),
                _QuickAction(
                  icon: Icons.phone_callback_outlined,
                  label: 'Log a call',
                  onTap: () => _controller.text =
                      'Caller said my grandson was in trouble and needed a wire transfer urgently.',
                ),
                _QuickAction(
                  icon: Icons.family_restroom,
                  label: 'Guardian',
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

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onTap,
    );
  }
}
