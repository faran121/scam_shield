import '../entities/protection_capability.dart';
import '../repositories/protection_repository.dart';

class GetProtectionCapabilities {
  const GetProtectionCapabilities(this._repository);

  final ProtectionRepository _repository;

  List<ProtectionCapability> call() {
    return _repository.capabilitiesForCurrentDevice();
  }
}
