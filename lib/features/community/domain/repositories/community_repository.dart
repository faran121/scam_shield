import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/awareness_item.dart';

abstract interface class CommunityRepository {
  Future<Either<Failure, List<AwarenessItem>>> trendingAwareness();
  Future<Either<Failure, AwarenessItem>> reportPattern({
    required String pattern,
    required String scamType,
  });
}
