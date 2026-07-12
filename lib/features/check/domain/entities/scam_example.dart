import 'check_input.dart';
import 'scam_verdict.dart';

class ScamExample {
  const ScamExample({
    required this.id,
    required this.inputType,
    required this.expectedLevel,
    required this.content,
    required this.pattern,
  });

  final String id;
  final CheckInputType inputType;
  final VerdictLevel expectedLevel;
  final String content;
  final String pattern;
}
