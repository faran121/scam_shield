import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/check_record.dart';
import '../entities/check_input.dart';

abstract interface class CheckRepository {
  Future<Either<Failure, CheckRecord>> analyze(CheckInput input);
  Future<Either<Failure, List<CheckRecord>>> recentChecks();
  Future<Either<Failure, Unit>> deleteHistory();
}
