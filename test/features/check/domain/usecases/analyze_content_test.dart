import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/check/data/datasources/mock_check_data_source.dart';
import 'package:scam_shield/features/check/data/datasources/mock_reputation_data_source.dart';
import 'package:scam_shield/features/check/data/repositories/mock_check_repository.dart';
import 'package:scam_shield/features/check/data/repositories/mock_reputation_repository.dart';
import 'package:scam_shield/features/check/domain/entities/check_input.dart';
import 'package:scam_shield/features/check/domain/entities/scam_verdict.dart';
import 'package:scam_shield/features/check/domain/usecases/analyze_content.dart';

void main() {
  test('leans likely scam for urgent payment patterns', () async {
    final usecase = AnalyzeContent(
      MockCheckRepository(
        checkDataSource: MockCheckDataSource(),
        reputationRepository: MockReputationRepository(
          MockReputationDataSource(),
        ),
      ),
    );

    final result = await usecase(
      const CheckInput(
        type: CheckInputType.text,
        content: 'Urgent: wire money or buy gift cards now.',
      ),
    );

    expect(result.isRight(), isTrue);
    result.fold((_) => fail('expected a verdict'), (record) {
      expect(record.verdict.level, VerdictLevel.likelyScam);
      expect(
        record.verdict.recommendedActions.join(' ').toLowerCase(),
        contains('do not'),
      );
    });
  });

  test('does not confidently mark benign-looking alerts safe', () async {
    final usecase = AnalyzeContent(
      MockCheckRepository(
        checkDataSource: MockCheckDataSource(),
        reputationRepository: MockReputationRepository(
          MockReputationDataSource(),
        ),
      ),
    );

    final result = await usecase(
      const CheckInput(
        type: CheckInputType.text,
        content:
            'Your order is out for delivery today. Track it in the official app.',
      ),
    );

    result.fold((_) => fail('expected a verdict'), (record) {
      expect(record.verdict.level, VerdictLevel.suspicious);
      expect(record.verdict.confidence, lessThan(0.75));
    });
  });
}
