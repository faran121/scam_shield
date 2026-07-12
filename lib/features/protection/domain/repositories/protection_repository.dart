import '../entities/protection_capability.dart';

abstract interface class ProtectionRepository {
  List<ProtectionCapability> capabilitiesForCurrentDevice();
  ProtectionCapability setFeatureEnabled({
    required ProtectionFeature feature,
    required bool enabled,
  });
}
