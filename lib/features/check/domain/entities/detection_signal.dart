enum SignalSeverity { caution, warning, critical }

class DetectionSignal {
  const DetectionSignal({
    required this.id,
    required this.severity,
    required this.message,
    required this.weight,
  });

  final String id;
  final SignalSeverity severity;
  final String message;
  final int weight;
}
