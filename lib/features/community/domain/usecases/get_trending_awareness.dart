import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/awareness_item.dart';
import '../repositories/community_repository.dart';

class GetTrendingAwareness {
  const GetTrendingAwareness(this._repository);

  final CommunityRepository _repository;

  Future<Either<Failure, List<AwarenessItem>>> call() {
    return _repository.trendingAwareness();
  }
}
