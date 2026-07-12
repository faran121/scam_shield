enum ReputationKind { link, phone }

class ReputationSignal {
  const ReputationSignal({
    required this.kind,
    required this.summary,
    required this.riskScore,
    required this.signals,
  });

  final ReputationKind kind;
  final String summary;
  final double riskScore;
  final List<String> signals;

  bool get isHighRisk => riskScore >= 0.75;
}
