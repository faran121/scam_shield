import '../entities/check_input.dart';
import '../entities/detection_signal.dart';
import '../entities/scam_verdict.dart';

class CalibrateScamVerdict {
  const CalibrateScamVerdict();

  ScamVerdict call(CheckInput input) {
    final text = input.content.trim();
    final lower = text.toLowerCase();
    final signals = _signalsFor(lower);
    final score = signals.fold<int>(0, (sum, signal) => sum + signal.weight);
    final hasCritical = signals.any(
      (s) => s.severity == SignalSeverity.critical,
    );
    final hasExternalLink = _looksLikeLink(lower);
    final hasOnlyBenignSignals = signals.every(
      (signal) => signal.severity == SignalSeverity.caution,
    );

    if (hasCritical || score >= 8) {
      return ScamVerdict(
        level: VerdictLevel.likelyScam,
        confidence: score >= 12 ? 0.94 : 0.88,
        scamType: _scamTypeFor(lower),
        redFlags: _redFlags(signals, hasExternalLink),
        explanation:
            'This message uses pressure or impersonation patterns that are common in scams.',
        recommendedActions: const [
          'Do not reply, tap links, share codes, or send money.',
          'Contact the claimed person or organization through a channel you find yourself.',
          'Save a screenshot in case you need to report it.',
        ],
      );
    }

    if (score > 0 || hasExternalLink || input.type != CheckInputType.text) {
      return ScamVerdict(
        level: VerdictLevel.suspicious,
        confidence: hasOnlyBenignSignals ? 0.52 : 0.68,
        scamType: hasOnlyBenignSignals ? null : _scamTypeFor(lower),
        redFlags: _redFlags(signals, hasExternalLink),
        explanation:
            'There is not enough trustworthy context to clear this confidently, so the safer answer is to verify independently.',
        recommendedActions: const [
          'Avoid using links, numbers, or reply paths inside the message.',
          'Open the official app or website directly, or call a number you already trust.',
        ],
      );
    }

    return const ScamVerdict(
      level: VerdictLevel.safe,
      confidence: 0.62,
      scamType: null,
      redFlags: [
        'No urgent payment, credential, link, or impersonation pattern was detected.',
      ],
      explanation:
          'This looks low-risk based on the text provided, but Scam Shield does not treat any message as guaranteed safe.',
      recommendedActions: [
        'Continue only if the sender and context are familiar.',
        'If anything feels unusual, verify through a trusted channel first.',
      ],
    );
  }

  List<DetectionSignal> _signalsFor(String lower) {
    final signals = <DetectionSignal>[];
    void add(
      String id,
      SignalSeverity severity,
      String message,
      int weight,
      bool Function() when,
    ) {
      if (when()) {
        signals.add(
          DetectionSignal(
            id: id,
            severity: severity,
            message: message,
            weight: weight,
          ),
        );
      }
    }

    add(
      'urgency',
      SignalSeverity.warning,
      'It pressures you to act quickly.',
      2,
      () =>
          _hasAny(lower, ['urgent', 'today', 'now', 'final notice', 'quickly']),
    );
    add(
      'threat',
      SignalSeverity.critical,
      'It threatens a serious penalty.',
      4,
      () => _hasAny(lower, ['arrest', 'suspended', 'closed']),
    );
    add(
      'service_interruption',
      SignalSeverity.warning,
      'It warns about service interruption, which should be verified directly.',
      2,
      () => lower.contains('interruption'),
    );
    add(
      'payment',
      SignalSeverity.critical,
      'It asks for hard-to-reverse payment.',
      5,
      () => _hasAny(lower, ['gift card', 'prepaid card', 'wire', 'crypto']),
    );
    add(
      'credentials',
      SignalSeverity.critical,
      'It asks you to verify an account or share a code.',
      5,
      () => _hasAny(lower, [
        'verify your account',
        'send me the',
        'six digit code',
      ]),
    );
    add(
      'account_details',
      SignalSeverity.warning,
      'It asks for account details without enough trusted context.',
      3,
      () => lower.contains('account details'),
    );
    add(
      'secrecy',
      SignalSeverity.critical,
      'It asks you to keep the request secret.',
      4,
      () => _hasAny(lower, ['do not tell', "don't tell", 'keep this private']),
    );
    add(
      'too_good',
      SignalSeverity.critical,
      'It promises unusually high or guaranteed returns.',
      5,
      () => _hasAny(lower, ['guaranteed', 'multiply it', '30% weekly']),
    );
    add(
      'fake_job_check',
      SignalSeverity.critical,
      'It asks you to deposit a check and forward money or pay a vendor.',
      5,
      () =>
          lower.contains('deposit this check') ||
          lower.contains('equipment vendor'),
    );
    add(
      'support',
      SignalSeverity.critical,
      'It resembles unsolicited tech-support pressure.',
      5,
      () => _hasAny(lower, ['computer is infected', 'support number']),
    );
    add(
      'courier',
      SignalSeverity.warning,
      'It pushes a courier, document, or delivery link path.',
      3,
      () => _hasAny(lower, ['courier link', 'review this document']),
    );
    add(
      'delivery_fee',
      SignalSeverity.critical,
      'It asks for a delivery or redelivery fee through a message link.',
      5,
      () => lower.contains('redelivery fee'),
    );
    add(
      'benign_notice',
      SignalSeverity.caution,
      'It resembles a legitimate notification, but sender identity is not verified here.',
      1,
      () => _hasAny(lower, [
        'appointment',
        'official app',
        'two-factor code',
        'order is out for delivery',
      ]),
    );
    return signals;
  }

  List<String> _redFlags(List<DetectionSignal> signals, bool hasExternalLink) {
    final flags = <String>[
      for (final signal in signals) signal.message,
      if (hasExternalLink)
        'It includes a link or web address that should be verified outside the message.',
    ];
    if (flags.isEmpty) {
      return const [
        'No strong scam pattern was detected in the provided text.',
      ];
    }
    return List.unmodifiable(flags.toSet());
  }

  String _scamTypeFor(String lower) {
    if (_hasAny(lower, ['bank', 'account'])) {
      return 'Account impersonation';
    }
    if (_hasAny(lower, ['tax', 'arrest'])) {
      return 'Government impersonation';
    }
    if (_hasAny(lower, ['grandma', 'grandson', 'mom'])) {
      return 'Family emergency scam';
    }
    if (_hasAny(lower, ['crypto', 'returns'])) {
      return 'Investment or crypto scam';
    }
    if (_hasAny(lower, ['deposit this check', 'equipment vendor'])) {
      return 'Fake job or check scam';
    }
    if (_hasAny(lower, ['delivery', 'parcel', 'redelivery'])) {
      return 'Delivery phishing';
    }
    if (_hasAny(lower, ['computer', 'support'])) {
      return 'Tech support scam';
    }
    if (_hasAny(lower, ['gift card', 'prepaid'])) {
      return 'Gift card scam';
    }
    if (_hasAny(lower, ['code', 'two-factor'])) {
      return 'One-time code theft';
    }
    if (_hasAny(lower, ['courier', 'ship the item'])) {
      return 'Marketplace scam';
    }
    return 'Suspicious request';
  }

  bool _looksLikeLink(String lower) {
    return lower.contains('http://') ||
        lower.contains('https://') ||
        lower.contains('.example') ||
        lower.contains('.com') ||
        lower.contains('.net') ||
        lower.contains('.org');
  }

  bool _hasAny(String lower, List<String> needles) {
    return needles.any((needle) => lower.contains(needle));
  }
}
