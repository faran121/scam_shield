sealed class Failure {
  const Failure(this.message);
  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

final class DetectionFailure extends Failure {
  const DetectionFailure(super.message);
}
