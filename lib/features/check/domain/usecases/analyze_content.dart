import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/check_input.dart';
import '../entities/scam_verdict.dart';
import '../repositories/check_repository.dart';

class AnalyzeContent {
  const AnalyzeContent(this._repository);

  final CheckRepository _repository;

  Future<Either<Failure, ScamVerdict>> call(CheckInput input) {
    return _repository.analyze(input);
  }
}
