import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/guardian_link.dart';
import '../repositories/guardian_repository.dart';

class AcceptGuardianInvitation {
  const AcceptGuardianInvitation(this._repository);

  final GuardianRepository _repository;

  Future<Either<Failure, GuardianLink>> call({
    required String linkId,
    required bool detailSharingEnabled,
  }) {
    return _repository.acceptInvitation(
      linkId: linkId,
      detailSharingEnabled: detailSharingEnabled,
    );
  }
}
