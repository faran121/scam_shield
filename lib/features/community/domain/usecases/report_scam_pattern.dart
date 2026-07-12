import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/awareness_item.dart';
import '../repositories/community_repository.dart';

class ReportScamPattern {
  const ReportScamPattern(this._repository);

  final CommunityRepository _repository;

  Future<Either<Failure, AwarenessItem>> call({
    required String pattern,
    required String scamType,
  }) {
    return _repository.reportPattern(pattern: pattern, scamType: scamType);
  }
}
