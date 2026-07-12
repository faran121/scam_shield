import '../models/scam_verdict_dto.dart';

class MockCheckDataSource {
  Future<ScamVerdictDto> analyze(String content) async {
    await Future<void>.delayed(const Duration(milliseconds: 420));
    final lower = content.toLowerCase();
    final looksHighRisk =
        lower.contains('gift card') ||
        lower.contains('crypto') ||
        lower.contains('urgent') ||
        lower.contains('verify your account') ||
        lower.contains('wire');
    final looksBenign =
        lower.contains('appointment') ||
        lower.contains('your order') ||
        lower.contains('two-factor');

    if (looksHighRisk) {
      return const ScamVerdictDto(
        verdict: 'likely_scam',
        confidence: 0.91,
        scamType: 'Impersonation / urgent payment',
        redFlags: [
          'It creates urgency and pressure to act quickly.',
          'It asks you to use a payment method scammers often prefer.',
          'It pushes you toward a link or contact path supplied in the message.',
        ],
        explanation:
            'This pattern tries to make you panic before you can verify who is really contacting you.',
        recommendedActions: [
          'Do not reply, tap links, or send money.',
          'Contact the bank, agency, or family member using a number you find yourself.',
          'Save a screenshot in case you need to report it.',
        ],
      );
    }

    if (looksBenign) {
      return const ScamVerdictDto(
        verdict: 'suspicious',
        confidence: 0.54,
        scamType: null,
        redFlags: [
          'It resembles a normal notification, but the sender cannot be verified here.',
          'Some real messages and scams use very similar wording.',
        ],
        explanation:
            'There are not enough signals to call this a scam, so the safest next step is independent verification.',
        recommendedActions: [
          'Avoid using links or phone numbers inside the message.',
          'Open the official app or website directly if you need to check.',
        ],
      );
    }

    return const ScamVerdictDto(
      verdict: 'suspicious',
      confidence: 0.66,
      scamType: 'Unclear request',
      redFlags: [
        'The request is missing enough context to verify confidently.',
        'Scam Shield avoids giving a confident safe verdict when signals are mixed.',
      ],
      explanation:
          'The content is not clearly malicious, but there is not enough evidence to treat it as safe.',
      recommendedActions: [
        'Pause before responding.',
        'Verify through an official channel you look up yourself.',
      ],
    );
  }
}
