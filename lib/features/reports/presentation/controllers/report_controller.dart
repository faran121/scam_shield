import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../check/domain/entities/check_record.dart';
import '../../data/repositories/mock_report_repository.dart';
import '../../domain/entities/report_draft.dart';
import '../../domain/usecases/draft_report.dart';

final draftReportProvider = Provider<DraftReport>(
  (ref) => DraftReport(ref.watch(reportRepositoryProvider)),
);

final reportControllerProvider =
    AsyncNotifierProvider<ReportController, ReportDraft?>(ReportController.new);

class ReportController extends AsyncNotifier<ReportDraft?> {
  @override
  ReportDraft? build() => null;

  Future<void> draft({
    required CheckRecord check,
    required ReportTarget target,
  }) async {
    state = const AsyncValue.loading();
    final result = await ref
        .read(draftReportProvider)
        .call(ReportDraftRequest(check: check, target: target));
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      AsyncValue.data,
    );
  }
}
