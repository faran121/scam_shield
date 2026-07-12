import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/reputation_signal.dart';
import '../repositories/reputation_repository.dart';

class CheckPhoneReputation {
  const CheckPhoneReputation(this._repository);

  final ReputationRepository _repository;

  Future<Either<Failure, ReputationSignal>> call(String phoneNumber) {
    return _repository.checkPhone(phoneNumber);
  }
}
