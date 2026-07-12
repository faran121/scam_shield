import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/guardian_alert.dart';
import '../../domain/entities/guardian_link.dart';
import '../../domain/repositories/guardian_repository.dart';

final guardianRepositoryProvider = Provider<GuardianRepository>(
  (ref) => MockGuardianRepository(),
);

class MockGuardianRepository implements GuardianRepository {
  final _uuid = const Uuid();
  final List<GuardianLink> _links = [];
  final List<GuardianAlert> _alerts = [];

  @override
  Future<Either<Failure, GuardianLink>> createInvitation(
    String protectedName,
  ) async {
    final link = GuardianLink(
      id: _uuid.v4(),
      guardianName: 'You',
      protectedName: protectedName.trim().isEmpty
          ? 'Family member'
          : protectedName.trim(),
      status: GuardianLinkStatus.pending,
      detailSharingEnabled: false,
      createdAt: DateTime.now(),
    );
    _links.insert(0, link);
    return Right(link);
  }

  @override
  Future<Either<Failure, GuardianLink>> acceptInvitation({
    required String linkId,
    required bool detailSharingEnabled,
  }) async {
    final index = _links.indexWhere((link) => link.id == linkId);
    if (index == -1) {
      return const Left(DetectionFailure('Invitation not found.'));
    }
    final previous = _links[index];
    final accepted = GuardianLink(
      id: previous.id,
      guardianName: previous.guardianName,
      protectedName: previous.protectedName,
      status: GuardianLinkStatus.active,
      detailSharingEnabled: detailSharingEnabled,
      createdAt: previous.createdAt,
    );
    _links[index] = accepted;
    return Right(accepted);
  }

  @override
  Future<Either<Failure, List<GuardianAlert>>> alerts() async {
    return Right(List.unmodifiable(_alerts));
  }

  @override
  Future<Either<Failure, List<GuardianLink>>> links() async {
    return Right(List.unmodifiable(_links));
  }

  @override
  Future<Either<Failure, GuardianAlert>> mockSuspiciousAlert() async {
    final active = _links.where(
      (link) => link.status == GuardianLinkStatus.active,
    );
    final link = active.isEmpty ? null : active.first;
    final alert = GuardianAlert(
      id: _uuid.v4(),
      protectedName: link?.protectedName ?? 'Family member',
      summary: 'A suspicious bank-related text was checked and flagged.',
      detail: link?.detailSharingEnabled ?? false
          ? 'The message pressured the person to verify an account through a supplied link.'
          : null,
      createdAt: DateTime.now(),
    );
    _alerts.insert(0, alert);
    return Right(alert);
  }
}
