import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/report_draft.dart';

abstract interface class ReportRepository {
  Future<Either<Failure, ReportDraft>> draftReport(ReportDraftRequest request);
}
