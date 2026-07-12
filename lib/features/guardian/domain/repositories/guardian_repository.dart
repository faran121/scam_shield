import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/guardian_alert.dart';
import '../entities/guardian_link.dart';

abstract interface class GuardianRepository {
  Future<Either<Failure, GuardianLink>> createInvitation(String protectedName);
  Future<Either<Failure, GuardianLink>> acceptInvitation({
    required String linkId,
    required bool detailSharingEnabled,
  });
  Future<Either<Failure, List<GuardianLink>>> links();
  Future<Either<Failure, List<GuardianAlert>>> alerts();
  Future<Either<Failure, GuardianAlert>> mockSuspiciousAlert();
}
