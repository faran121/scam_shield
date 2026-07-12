import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';

class ReportReviewScreen extends StatelessWidget {
  const ReportReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report draft'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.verdict),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Expanded(
              child: TextField(
                minLines: null,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  labelText: 'Editable report',
                  alignLabelWithHint: true,
                ),
                controller: null,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: null,
              icon: Icon(Icons.copy_outlined),
              label: Text('Copy draft after Phase 4'),
            ),
          ],
        ),
      ),
    );
  }
}
