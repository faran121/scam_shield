import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/guardian_link.dart';
import '../repositories/guardian_repository.dart';

class CreateGuardianInvitation {
  const CreateGuardianInvitation(this._repository);

  final GuardianRepository _repository;

  Future<Either<Failure, GuardianLink>> call(String protectedName) {
    return _repository.createInvitation(protectedName);
  }
}
