import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/check/domain/entities/check_input.dart';
import 'package:scam_shield/features/check/domain/entities/check_record.dart';
import 'package:scam_shield/features/check/domain/entities/scam_verdict.dart';
import 'package:scam_shield/features/reports/data/repositories/mock_report_repository.dart';
import 'package:scam_shield/features/reports/domain/entities/report_draft.dart';

void main() {
  test('drafts an authority report the user can review', () async {
    final repository = MockReportRepository();

    final result = await repository.draftReport(
      ReportDraftRequest(
        target: ReportTarget.authority,
        check: CheckRecord(
          id: 'check-1',
          inputType: CheckInputType.text,
          inputSummary: 'Urgent wire transfer request',
          verdict: const ScamVerdict(
            level: VerdictLevel.likelyScam,
            confidence: 0.91,
            redFlags: ['Urgent payment'],
            recommendedActions: ['Do not pay'],
            explanation: 'Pressure pattern.',
            scamType: 'Wire scam',
          ),
          createdAt: DateTime(2026),
        ),
      ),
    );

    result.fold((_) => fail('expected report'), (draft) {
      expect(draft.content, contains('suspected scam'));
      expect(draft.content, contains('Urgent wire transfer request'));
    });
  });
}
