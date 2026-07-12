import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/check/domain/entities/check_input.dart';
import 'package:scam_shield/features/check/domain/entities/scam_verdict.dart';
import 'package:scam_shield/features/check/domain/usecases/calibrate_scam_verdict.dart';

void main() {
  final examples = _loadExamples();
  final calibrator = CalibrateScamVerdict();

  test('seed corpus contains at least 20 examples', () {
    expect(examples.length, greaterThanOrEqualTo(20));
  });

  test('likely scam seed examples are flagged as likely scam', () {
    final likelyScams = examples.where(
      (e) => e.expected == VerdictLevel.likelyScam,
    );

    for (final example in likelyScams) {
      final verdict = calibrator(
        CheckInput(type: example.inputType, content: example.content),
      );

      expect(
        verdict.level,
        VerdictLevel.likelyScam,
        reason:
            'Expected ${example.id} (${example.pattern}) to be likely scam.',
      );
    }
  });

  test('ambiguous and benign-looking examples never get over-confident safe', () {
    final cautiousExamples = examples.where(
      (e) => e.expected != VerdictLevel.likelyScam,
    );

    for (final example in cautiousExamples) {
      final verdict = calibrator(
        CheckInput(type: example.inputType, content: example.content),
      );

      if (verdict.level == VerdictLevel.safe) {
        expect(
          verdict.confidence,
          lessThanOrEqualTo(0.72),
          reason: 'Safe verdict for ${example.id} must stay cautious.',
        );
        expect(
          verdict.recommendedActions.join(' ').toLowerCase(),
          contains('verify'),
        );
      } else {
        expect(
          verdict.level,
          VerdictLevel.suspicious,
          reason:
              'Non-scam ${example.id} should be suspicious or cautiously safe.',
        );
      }
    }
  });
}

List<_SeedExample> _loadExamples() {
  final file = File('seed/mock_scam_examples.json');
  final rows = jsonDecode(file.readAsStringSync()) as List<dynamic>;
  return rows
      .map((row) => _SeedExample.fromJson(row as Map<String, dynamic>))
      .toList(growable: false);
}

class _SeedExample {
  const _SeedExample({
    required this.id,
    required this.inputType,
    required this.expected,
    required this.content,
    required this.pattern,
  });

  factory _SeedExample.fromJson(Map<String, dynamic> json) {
    return _SeedExample(
      id: json['id'] as String,
      inputType: switch (json['input_type'] as String) {
        'link' => CheckInputType.link,
        'phone_number' => CheckInputType.phoneNumber,
        'call_log' => CheckInputType.callLog,
        'screenshot' => CheckInputType.screenshot,
        _ => CheckInputType.text,
      },
      expected: switch (json['label'] as String) {
        'safe' => VerdictLevel.safe,
        'likely_scam' => VerdictLevel.likelyScam,
        _ => VerdictLevel.suspicious,
      },
      content: json['content'] as String,
      pattern: json['pattern'] as String,
    );
  }

  final String id;
  final CheckInputType inputType;
  final VerdictLevel expected;
  final String content;
  final String pattern;
}
