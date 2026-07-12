import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/check_record.dart';
import '../entities/check_input.dart';
import '../repositories/check_repository.dart';

class AnalyzeContent {
  const AnalyzeContent(this._repository);

  final CheckRepository _repository;

  Future<Either<Failure, CheckRecord>> call(CheckInput input) {
    return _repository.analyze(input);
  }
}
