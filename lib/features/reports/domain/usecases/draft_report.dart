import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/report_draft.dart';
import '../repositories/report_repository.dart';

class DraftReport {
  const DraftReport(this._repository);

  final ReportRepository _repository;

  Future<Either<Failure, ReportDraft>> call(ReportDraftRequest request) {
    return _repository.draftReport(request);
  }
}
