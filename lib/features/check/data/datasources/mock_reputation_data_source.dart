import '../../domain/entities/reputation_signal.dart';

class MockReputationDataSource {
  Future<ReputationSignal> checkLink(String url) async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    final lower = url.toLowerCase();
    final looksBad =
        lower.contains('secure') ||
        lower.contains('login') ||
        lower.contains('parcel') ||
        lower.contains('review');
    return ReputationSignal(
      kind: ReputationKind.link,
      summary: looksBad
          ? 'Lookalike or action-pressure domain'
          : 'No known bad reputation in the mock data',
      riskScore: looksBad ? 0.86 : 0.32,
      signals: looksBad
          ? const [
              'Domain wording imitates an official action.',
              'The link asks the user to leave the message context.',
            ]
          : const ['No matching community report in the local seed data.'],
    );
  }

  Future<ReputationSignal> checkPhone(String phoneNumber) async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    final digits = phoneNumber.replaceAll(RegExp('[^0-9]'), '');
    final looksBad = digits.endsWith('0000') || digits.length < 10;
    return ReputationSignal(
      kind: ReputationKind.phone,
      summary: looksBad
          ? 'Number matches mock scam-report heuristics'
          : 'No known reports in the mock data',
      riskScore: looksBad ? 0.82 : 0.28,
      signals: looksBad
          ? const ['Number pattern appears in the mock scam report list.']
          : const ['No matching mock community report.'],
    );
  }
}
