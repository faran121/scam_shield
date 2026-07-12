import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/check/data/datasources/mock_reputation_data_source.dart';
import 'package:scam_shield/features/check/data/repositories/mock_reputation_repository.dart';

void main() {
  test('flags lookalike login links as high risk', () async {
    final repository = MockReputationRepository(MockReputationDataSource());

    final result = await repository.checkLink(
      'https://bank-secure-login.example',
    );

    result.fold((_) => fail('expected reputation signal'), (signal) {
      expect(signal.isHighRisk, isTrue);
      expect(signal.summary.toLowerCase(), contains('lookalike'));
    });
  });
}
