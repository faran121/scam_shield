import '../models/scam_verdict_dto.dart';
import '../../domain/entities/check_input.dart';
import '../../domain/usecases/calibrate_scam_verdict.dart';

class MockCheckDataSource {
  MockCheckDataSource({CalibrateScamVerdict? calibrator})
    : _calibrator = calibrator ?? const CalibrateScamVerdict();

  final CalibrateScamVerdict _calibrator;

  Future<ScamVerdictDto> analyze(CheckInput input) async {
    await Future<void>.delayed(const Duration(milliseconds: 420));
    return ScamVerdictDto.fromEntity(_calibrator(input));
  }
}
