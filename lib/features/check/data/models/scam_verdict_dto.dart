import '../../domain/entities/scam_verdict.dart';

class ScamVerdictDto {
  const ScamVerdictDto({
    required this.verdict,
    required this.confidence,
    required this.redFlags,
    required this.recommendedActions,
    required this.explanation,
    this.scamType,
  });

  final String verdict;
  final double confidence;
  final String? scamType;
  final List<String> redFlags;
  final List<String> recommendedActions;
  final String explanation;

  factory ScamVerdictDto.fromEntity(ScamVerdict verdict) {
    return ScamVerdictDto(
      verdict: switch (verdict.level) {
        VerdictLevel.safe => 'safe',
        VerdictLevel.suspicious => 'suspicious',
        VerdictLevel.likelyScam => 'likely_scam',
      },
      confidence: verdict.confidence,
      redFlags: verdict.redFlags,
      recommendedActions: verdict.recommendedActions,
      explanation: verdict.explanation,
      scamType: verdict.scamType,
    );
  }

  ScamVerdict toEntity() {
    final level = switch (verdict) {
      'safe' => VerdictLevel.safe,
      'likely_scam' => VerdictLevel.likelyScam,
      _ => VerdictLevel.suspicious,
    };
    return ScamVerdict(
      level: level,
      confidence: confidence,
      redFlags: redFlags,
      recommendedActions: recommendedActions,
      explanation: explanation,
      scamType: scamType,
    );
  }
}
