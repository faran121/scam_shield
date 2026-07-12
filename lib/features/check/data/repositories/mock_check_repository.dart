import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/check_input.dart';
import '../../domain/entities/scam_verdict.dart';
import '../../domain/repositories/check_repository.dart';
import '../datasources/mock_check_data_source.dart';

final checkRepositoryProvider = Provider<CheckRepository>(
  (ref) => MockCheckRepository(MockCheckDataSource()),
);

class MockCheckRepository implements CheckRepository {
  MockCheckRepository(this._dataSource);

  final MockCheckDataSource _dataSource;
  final List<ScamVerdict> _history = [];

  @override
  Future<Either<Failure, ScamVerdict>> analyze(CheckInput input) async {
    final verdict = await _dataSource.analyze(input.content);
    final entity = verdict.toEntity();
    _history.insert(0, entity);
    return Right(entity);
  }

  @override
  Future<Either<Failure, List<ScamVerdict>>> recentChecks() async {
    return Right(List.unmodifiable(_history));
  }
}
