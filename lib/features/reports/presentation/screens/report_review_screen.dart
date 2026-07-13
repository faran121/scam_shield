import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/visual_kit.dart';
import '../../../check/presentation/controllers/check_controller.dart';
import '../../domain/entities/report_draft.dart';
import '../controllers/report_controller.dart';

class ReportReviewScreen extends ConsumerStatefulWidget {
  const ReportReviewScreen({super.key});

  @override
  ConsumerState<ReportReviewScreen> createState() => _ReportReviewScreenState();
}

class _ReportReviewScreenState extends ConsumerState<ReportReviewScreen> {
  final _textController = TextEditingController();
  ReportTarget _target = ReportTarget.authority;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final check = ref.watch(checkControllerProvider).value?.currentCheck;
    final reportState = ref.watch(reportControllerProvider);
    final draft = reportState.value;

    if (draft != null && _textController.text != draft.content) {
      _textController.text = draft.content;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report draft'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.verdict),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PremiumBackground(
        child: check == null
            ? const Center(
                child: Text('Check something before drafting a report.'),
              )
            : Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const ScreenHero(
                      icon: Icons.edit_document,
                      title: 'Review before sending',
                      body:
                          'Scam Shield drafts the report. You edit it, copy it, and decide where to send it.',
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SegmentedButton<ReportTarget>(
                        segments: [
                          for (final target in ReportTarget.values)
                            ButtonSegment(
                              value: target,
                              label: Text(target.label),
                            ),
                        ],
                        selected: {_target},
                        onSelectionChanged: (value) {
                          setState(() => _target = value.first);
                          ref
                              .read(reportControllerProvider.notifier)
                              .draft(check: check, target: value.first);
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FilledButton.icon(
                      onPressed: reportState.isLoading
                          ? null
                          : () => ref
                                .read(reportControllerProvider.notifier)
                                .draft(check: check, target: _target),
                      icon: reportState.isLoading
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.edit_document),
                      label: Text(
                        reportState.isLoading ? 'Drafting...' : 'Draft report',
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Expanded(
                      child: SectionCard(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        child: TextField(
                          controller: _textController,
                          minLines: null,
                          maxLines: null,
                          expands: true,
                          decoration: const InputDecoration(
                            labelText: 'Editable report',
                            alignLabelWithHint: true,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            filled: false,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    OutlinedButton.icon(
                      onPressed: _textController.text.trim().isEmpty
                          ? null
                          : () async {
                              await Clipboard.setData(
                                ClipboardData(text: _textController.text),
                              );
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Draft copied. You choose where to send it.',
                                    ),
                                  ),
                                );
                              }
                            },
                      icon: const Icon(Icons.copy_outlined),
                      label: const Text('Copy draft'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
