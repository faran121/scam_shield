import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/app/theme.dart';
import 'package:scam_shield/features/check/domain/entities/scam_verdict.dart';
import 'package:scam_shield/features/check/presentation/widgets/verdict_banner.dart';

void main() {
  testWidgets('renders likely scam verdict clearly', (tester) async {
    const verdict = ScamVerdict(
      level: VerdictLevel.likelyScam,
      confidence: 0.91,
      scamType: 'Gift card',
      redFlags: ['Urgent payment'],
      recommendedActions: ['Do not pay'],
      explanation: 'Pressure pattern.',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ScamShieldTheme.light(),
        home: const VerdictBanner(verdict: verdict),
      ),
    );

    expect(find.text('Likely scam'), findsOneWidget);
    expect(find.text('91% confidence'), findsOneWidget);
  });
}
