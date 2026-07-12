import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/check_input.dart';
import '../entities/scam_verdict.dart';

abstract interface class CheckRepository {
  Future<Either<Failure, ScamVerdict>> analyze(CheckInput input);
  Future<Either<Failure, List<ScamVerdict>>> recentChecks();
}
