import '../../domain/entities/check_input.dart';
import '../../domain/entities/check_record.dart';

class CheckState {
  const CheckState({
    required this.inputType,
    required this.recentChecks,
    this.currentCheck,
  });

  const CheckState.initial()
    : inputType = CheckInputType.text,
      recentChecks = const [],
      currentCheck = null;

  final CheckInputType inputType;
  final List<CheckRecord> recentChecks;
  final CheckRecord? currentCheck;

  CheckState copyWith({
    CheckInputType? inputType,
    List<CheckRecord>? recentChecks,
    CheckRecord? currentCheck,
    bool clearCurrent = false,
  }) {
    return CheckState(
      inputType: inputType ?? this.inputType,
      recentChecks: recentChecks ?? this.recentChecks,
      currentCheck: clearCurrent ? null : currentCheck ?? this.currentCheck,
    );
  }
}
