import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/report_draft.dart';
import '../../domain/repositories/report_repository.dart';

final reportRepositoryProvider = Provider<ReportRepository>(
  (ref) => MockReportRepository(),
);

class MockReportRepository implements ReportRepository {
  final _uuid = const Uuid();

  @override
  Future<Either<Failure, ReportDraft>> draftReport(
    ReportDraftRequest request,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 240));
    final check = request.check;
    final content = switch (request.target) {
      ReportTarget.bank =>
        'I am reporting a suspected scam involving a message or call that may impersonate a financial institution.\n\nSummary: ${check.inputSummary}\n\nScam Shield flagged it as ${check.verdict.scamType ?? 'suspicious'} with ${(check.verdict.confidence * 100).round()}% confidence. I have not shared passwords, one-time codes, or card details in this report. Please advise on the correct fraud-reporting steps.',
      ReportTarget.authority =>
        'I would like to report a suspected scam.\n\nSummary: ${check.inputSummary}\n\nObserved warning signs:\n- ${check.verdict.redFlags.join('\n- ')}\n\nI am preserving screenshots and will avoid using links or phone numbers supplied by the sender.',
      ReportTarget.senderDecline =>
        'I will not continue this conversation or use any links, numbers, or payment instructions you sent. If this is legitimate, I will contact the organization or person through an official channel I find myself.',
    };

    return Right(
      ReportDraft(
        id: _uuid.v4(),
        checkId: check.id,
        target: request.target,
        content: content,
        createdAt: DateTime.now(),
      ),
    );
  }
}
