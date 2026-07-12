import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/community/data/repositories/mock_community_repository.dart';

void main() {
  test(
    'returns trending awareness without exposing individual reporters',
    () async {
      final repository = MockCommunityRepository();

      final result = await repository.trendingAwareness();

      result.fold((_) => fail('expected awareness items'), (items) {
        expect(items, isNotEmpty);
        expect(items.first.reportCount, greaterThan(1));
        expect(items.first.summary.toLowerCase(), isNot(contains('reporter')));
      });
    },
  );

  test('adds anonymized community pattern', () async {
    final repository = MockCommunityRepository();

    await repository.reportPattern(
      pattern: 'Fake support popup',
      scamType: 'Tech support scam',
    );
    final result = await repository.trendingAwareness();

    result.fold(
      (_) => fail('expected awareness items'),
      (items) => expect(items.first.title, 'Fake support popup'),
    );
  });
}
