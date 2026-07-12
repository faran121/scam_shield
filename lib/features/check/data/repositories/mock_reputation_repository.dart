import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/reputation_signal.dart';
import '../../domain/repositories/reputation_repository.dart';
import '../datasources/mock_reputation_data_source.dart';

final reputationRepositoryProvider = Provider<ReputationRepository>(
  (ref) => MockReputationRepository(MockReputationDataSource()),
);

class MockReputationRepository implements ReputationRepository {
  const MockReputationRepository(this._dataSource);

  final MockReputationDataSource _dataSource;

  @override
  Future<Either<Failure, ReputationSignal>> checkLink(String url) async {
    return Right(await _dataSource.checkLink(url));
  }

  @override
  Future<Either<Failure, ReputationSignal>> checkPhone(
    String phoneNumber,
  ) async {
    return Right(await _dataSource.checkPhone(phoneNumber));
  }
}
