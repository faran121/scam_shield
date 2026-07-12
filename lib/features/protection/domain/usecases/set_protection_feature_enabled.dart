import '../entities/protection_capability.dart';
import '../repositories/protection_repository.dart';

class SetProtectionFeatureEnabled {
  const SetProtectionFeatureEnabled(this._repository);

  final ProtectionRepository _repository;

  ProtectionCapability call({
    required ProtectionFeature feature,
    required bool enabled,
  }) {
    return _repository.setFeatureEnabled(feature: feature, enabled: enabled);
  }
}
