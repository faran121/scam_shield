import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../services/notifications/notification_service.dart';
import '../../../../app/providers.dart';
import '../../data/repositories/mock_guardian_repository.dart';
import '../../domain/entities/guardian_alert.dart';
import '../../domain/entities/guardian_link.dart';
import '../../domain/usecases/accept_guardian_invitation.dart';
import '../../domain/usecases/create_guardian_invitation.dart';

class GuardianState {
  const GuardianState({required this.links, required this.alerts});

  const GuardianState.initial() : links = const [], alerts = const [];

  final List<GuardianLink> links;
  final List<GuardianAlert> alerts;

  GuardianState copyWith({
    List<GuardianLink>? links,
    List<GuardianAlert>? alerts,
  }) {
    return GuardianState(
      links: links ?? this.links,
      alerts: alerts ?? this.alerts,
    );
  }
}

final createGuardianInvitationProvider = Provider<CreateGuardianInvitation>(
  (ref) => CreateGuardianInvitation(ref.watch(guardianRepositoryProvider)),
);
final acceptGuardianInvitationProvider = Provider<AcceptGuardianInvitation>(
  (ref) => AcceptGuardianInvitation(ref.watch(guardianRepositoryProvider)),
);

final guardianControllerProvider =
    AsyncNotifierProvider<GuardianController, GuardianState>(
      GuardianController.new,
    );

class GuardianController extends AsyncNotifier<GuardianState> {
  @override
  GuardianState build() => const GuardianState.initial();

  Future<void> createInvitation(String protectedName) async {
    final previous = state.value ?? const GuardianState.initial();
    state = const AsyncValue.loading();
    final result = await ref
        .read(createGuardianInvitationProvider)
        .call(protectedName);
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (link) =>
          AsyncValue.data(previous.copyWith(links: [link, ...previous.links])),
    );
  }

  Future<void> acceptLatest({required bool detailSharingEnabled}) async {
    final previous = state.value ?? const GuardianState.initial();
    if (previous.links.isEmpty) return;
    state = const AsyncValue.loading();
    final result = await ref
        .read(acceptGuardianInvitationProvider)
        .call(
          linkId: previous.links.first.id,
          detailSharingEnabled: detailSharingEnabled,
        );
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (accepted) {
        final updated = [
          accepted,
          ...previous.links.where((link) => link.id != accepted.id),
        ];
        return AsyncValue.data(previous.copyWith(links: updated));
      },
    );
  }

  Future<void> simulateAlert() async {
    final previous = state.value ?? const GuardianState.initial();
    final result = await ref
        .read(guardianRepositoryProvider)
        .mockSuspiciousAlert();
    result.fold((_) {}, (alert) {
      state = AsyncValue.data(
        previous.copyWith(alerts: [alert, ...previous.alerts]),
      );
      final notificationService = ref.read(notificationServiceProvider);
      _notify(notificationService, alert.summary);
    });
  }

  Future<void> _notify(NotificationService service, String summary) async {
    await service.showGuardianAlert(summary);
  }
}
