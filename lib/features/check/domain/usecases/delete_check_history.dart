import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/check_repository.dart';

class DeleteCheckHistory {
  const DeleteCheckHistory(this._repository);

  final CheckRepository _repository;

  Future<Either<Failure, Unit>> call() {
    return _repository.deleteHistory();
  }
}
