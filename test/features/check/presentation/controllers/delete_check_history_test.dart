import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/check/presentation/controllers/check_controller.dart';

void main() {
  test('deleteHistory clears current and recent checks', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container
        .read(checkControllerProvider.notifier)
        .analyzeText('Urgent: verify your account now.');
    expect(
      container.read(checkControllerProvider).value?.recentChecks,
      isNotEmpty,
    );

    await container.read(checkControllerProvider.notifier).deleteHistory();

    final state = container.read(checkControllerProvider).value;
    expect(state?.currentCheck, isNull);
    expect(state?.recentChecks, isEmpty);
  });
}
