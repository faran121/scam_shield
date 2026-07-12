enum VerdictLevel { safe, suspicious, likelyScam }

class ScamVerdict {
  const ScamVerdict({
    required this.level,
    required this.confidence,
    required this.redFlags,
    required this.recommendedActions,
    required this.explanation,
    this.scamType,
  });

  final VerdictLevel level;
  final double confidence;
  final String? scamType;
  final List<String> redFlags;
  final List<String> recommendedActions;
  final String explanation;

  bool get canDraftReport => level == VerdictLevel.likelyScam;
}
