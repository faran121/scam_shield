import 'check_input.dart';
import 'reputation_signal.dart';
import 'scam_verdict.dart';

class CheckRecord {
  const CheckRecord({
    required this.id,
    required this.inputType,
    required this.inputSummary,
    required this.verdict,
    required this.createdAt,
    this.linkSignal,
    this.phoneSignal,
  });

  final String id;
  final CheckInputType inputType;
  final String inputSummary;
  final ScamVerdict verdict;
  final DateTime createdAt;
  final ReputationSignal? linkSignal;
  final ReputationSignal? phoneSignal;

  List<ReputationSignal> get reputationSignals => [?linkSignal, ?phoneSignal];
}
