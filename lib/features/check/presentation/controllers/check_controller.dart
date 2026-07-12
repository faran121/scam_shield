import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_check_repository.dart';
import '../../domain/entities/check_input.dart';
import '../../domain/entities/scam_verdict.dart';
import '../../domain/usecases/analyze_content.dart';

final analyzeContentProvider = Provider<AnalyzeContent>(
  (ref) => AnalyzeContent(ref.watch(checkRepositoryProvider)),
);

final checkControllerProvider =
    AsyncNotifierProvider<CheckController, ScamVerdict?>(CheckController.new);

class CheckController extends AsyncNotifier<ScamVerdict?> {
  @override
  ScamVerdict? build() => null;

  Future<void> analyzeText(String content) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) return;
    state = const AsyncValue.loading();
    final result = await ref
        .read(analyzeContentProvider)
        .call(CheckInput(type: CheckInputType.text, content: trimmed));
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      AsyncValue.data,
    );
  }
}
