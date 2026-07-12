import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_protection_repository.dart';
import '../../domain/entities/protection_capability.dart';
import '../../domain/usecases/get_protection_capabilities.dart';
import '../../domain/usecases/set_protection_feature_enabled.dart';

final getProtectionCapabilitiesProvider = Provider<GetProtectionCapabilities>(
  (ref) => GetProtectionCapabilities(ref.watch(protectionRepositoryProvider)),
);

final setProtectionFeatureEnabledProvider =
    Provider<SetProtectionFeatureEnabled>(
      (ref) =>
          SetProtectionFeatureEnabled(ref.watch(protectionRepositoryProvider)),
    );

final protectionControllerProvider =
    NotifierProvider<ProtectionController, List<ProtectionCapability>>(
      ProtectionController.new,
    );

class ProtectionController extends Notifier<List<ProtectionCapability>> {
  @override
  List<ProtectionCapability> build() {
    return ref.read(getProtectionCapabilitiesProvider)();
  }

  void setEnabled({required ProtectionFeature feature, required bool enabled}) {
    ref.read(setProtectionFeatureEnabledProvider)(
      feature: feature,
      enabled: enabled,
    );
    state = ref.read(getProtectionCapabilitiesProvider)();
  }
}
