import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_community_repository.dart';
import '../../domain/entities/awareness_item.dart';
import '../../domain/usecases/get_trending_awareness.dart';
import '../../domain/usecases/report_scam_pattern.dart';

final getTrendingAwarenessProvider = Provider<GetTrendingAwareness>(
  (ref) => GetTrendingAwareness(ref.watch(communityRepositoryProvider)),
);
final reportScamPatternProvider = Provider<ReportScamPattern>(
  (ref) => ReportScamPattern(ref.watch(communityRepositoryProvider)),
);

final awarenessControllerProvider =
    AsyncNotifierProvider<AwarenessController, List<AwarenessItem>>(
      AwarenessController.new,
    );

class AwarenessController extends AsyncNotifier<List<AwarenessItem>> {
  @override
  Future<List<AwarenessItem>> build() async {
    final result = await ref.read(getTrendingAwarenessProvider)();
    return result.getOrElse((_) => const []);
  }

  Future<void> reportPattern({
    required String pattern,
    required String scamType,
  }) async {
    final previous = state.value ?? const [];
    state = const AsyncValue.loading();
    final result = await ref.read(reportScamPatternProvider)(
      pattern: pattern,
      scamType: scamType,
    );
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (item) => AsyncValue.data([item, ...previous]),
    );
  }
}
