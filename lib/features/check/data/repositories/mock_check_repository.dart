import 'package:uuid/uuid.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/check_record.dart';
import '../../domain/entities/check_input.dart';
import '../../domain/entities/reputation_signal.dart';
import '../../domain/entities/scam_verdict.dart';
import '../../domain/repositories/check_repository.dart';
import '../../domain/repositories/reputation_repository.dart';
import '../datasources/mock_check_data_source.dart';
import 'mock_reputation_repository.dart';

final checkRepositoryProvider = Provider<CheckRepository>(
  (ref) => MockCheckRepository(
    checkDataSource: MockCheckDataSource(),
    reputationRepository: ref.watch(reputationRepositoryProvider),
  ),
);

class MockCheckRepository implements CheckRepository {
  MockCheckRepository({
    required MockCheckDataSource checkDataSource,
    required this._reputationRepository,
  }) : _dataSource = checkDataSource;

  final MockCheckDataSource _dataSource;
  final ReputationRepository _reputationRepository;
  final List<CheckRecord> _history = [];
  final _uuid = const Uuid();

  @override
  Future<Either<Failure, CheckRecord>> analyze(CheckInput input) async {
    final linkSignal = await _linkSignal(input);
    final phoneSignal = await _phoneSignal(input);
    final verdict = await _dataSource.analyze(input);
    final entity = _withReputation(verdict.toEntity(), linkSignal, phoneSignal);
    final record = CheckRecord(
      id: _uuid.v4(),
      inputType: input.type,
      inputSummary: _summarize(input.content),
      verdict: entity,
      linkSignal: linkSignal,
      phoneSignal: phoneSignal,
      createdAt: DateTime.now(),
    );
    _history.insert(0, record);
    return Right(record);
  }

  @override
  Future<Either<Failure, List<CheckRecord>>> recentChecks() async {
    return Right(List.unmodifiable(_history));
  }

  @override
  Future<Either<Failure, Unit>> deleteHistory() async {
    _history.clear();
    return const Right(unit);
  }

  Future<ReputationSignal?> _linkSignal(CheckInput input) async {
    if (input.type != CheckInputType.link && !_containsLink(input.content)) {
      return null;
    }
    final result = await _reputationRepository.checkLink(input.content);
    return result.fold((_) => null, (signal) => signal);
  }

  Future<ReputationSignal?> _phoneSignal(CheckInput input) async {
    if (input.type != CheckInputType.phoneNumber) return null;
    final result = await _reputationRepository.checkPhone(input.content);
    return result.fold((_) => null, (signal) => signal);
  }

  ScamVerdict _withReputation(
    ScamVerdict verdict,
    ReputationSignal? linkSignal,
    ReputationSignal? phoneSignal,
  ) {
    final highRiskSignals = [
      if (linkSignal?.isHighRisk ?? false) linkSignal!,
      if (phoneSignal?.isHighRisk ?? false) phoneSignal!,
    ];
    if (highRiskSignals.isEmpty) return verdict;
    return ScamVerdict(
      level: verdict.level == VerdictLevel.safe
          ? VerdictLevel.suspicious
          : verdict.level,
      confidence: (verdict.confidence + 0.08).clamp(0, 0.96),
      scamType: verdict.scamType ?? 'Reputation warning',
      redFlags: [
        ...verdict.redFlags,
        for (final signal in highRiskSignals) signal.summary,
      ],
      recommendedActions: verdict.recommendedActions,
      explanation: verdict.explanation,
    );
  }

  String _summarize(String content) {
    final trimmed = content.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (trimmed.length <= 96) return trimmed;
    return '${trimmed.substring(0, 96)}...';
  }

  bool _containsLink(String content) {
    final lower = content.toLowerCase();
    return lower.contains('http://') ||
        lower.contains('https://') ||
        lower.contains('.example') ||
        lower.contains('.com') ||
        lower.contains('.net') ||
        lower.contains('.org');
  }
}
