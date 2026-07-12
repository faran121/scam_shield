import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/reputation_signal.dart';

abstract interface class ReputationRepository {
  Future<Either<Failure, ReputationSignal>> checkLink(String url);
  Future<Either<Failure, ReputationSignal>> checkPhone(String phoneNumber);
}
