import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_check_repository.dart';
import '../../domain/entities/check_input.dart';
import '../../domain/usecases/analyze_content.dart';
import '../../domain/usecases/delete_check_history.dart';
import 'check_state.dart';

final analyzeContentProvider = Provider<AnalyzeContent>(
  (ref) => AnalyzeContent(ref.watch(checkRepositoryProvider)),
);

final deleteCheckHistoryProvider = Provider<DeleteCheckHistory>(
  (ref) => DeleteCheckHistory(ref.watch(checkRepositoryProvider)),
);

final checkControllerProvider =
    AsyncNotifierProvider<CheckController, CheckState>(CheckController.new);

class CheckController extends AsyncNotifier<CheckState> {
  @override
  CheckState build() => const CheckState.initial();

  void selectInputType(CheckInputType type) {
    state = AsyncValue.data(state.requireValue.copyWith(inputType: type));
  }

  Future<void> analyze(String content) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) return;
    final previous = state.value ?? const CheckState.initial();
    state = const AsyncValue.loading();
    final result = await ref
        .read(analyzeContentProvider)
        .call(CheckInput(type: previous.inputType, content: trimmed));
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (record) => AsyncValue.data(
        previous.copyWith(
          currentCheck: record,
          recentChecks: [record, ...previous.recentChecks],
        ),
      ),
    );
  }

  Future<void> analyzeText(String content) async {
    selectInputType(CheckInputType.text);
    await analyze(content);
  }

  Future<void> deleteHistory() async {
    final previous = state.value ?? const CheckState.initial();
    state = const AsyncValue.loading();
    final result = await ref.read(deleteCheckHistoryProvider)();
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => AsyncValue.data(
        previous.copyWith(recentChecks: const [], clearCurrent: true),
      ),
    );
  }
}
