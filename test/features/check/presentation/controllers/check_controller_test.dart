import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/check/domain/entities/scam_verdict.dart';
import 'package:scam_shield/features/check/presentation/controllers/check_controller.dart';

void main() {
  test('analyzeText publishes a cautious verdict', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container
        .read(checkControllerProvider.notifier)
        .analyzeText('Please verify your account urgently.');

    final state = container.read(checkControllerProvider);
    expect(state.hasValue, isTrue);
    expect(state.value?.currentCheck?.verdict.level, VerdictLevel.likelyScam);
  });
}
