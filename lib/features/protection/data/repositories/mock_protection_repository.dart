import 'dart:io' show Platform;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/protection_capability.dart';
import '../../domain/repositories/protection_repository.dart';

final protectionRepositoryProvider = Provider<ProtectionRepository>(
  (ref) => MockProtectionRepository(),
);

class MockProtectionRepository implements ProtectionRepository {
  final Set<ProtectionFeature> _enabled = {ProtectionFeature.manualShare};

  @override
  List<ProtectionCapability> capabilitiesForCurrentDevice() {
    final isIos = Platform.isIOS;
    final isAndroid = Platform.isAndroid;
    return [
      ProtectionCapability(
        feature: ProtectionFeature.manualShare,
        title: 'Manual share-sheet checks',
        status: 'Active',
        available: true,
        enabled: true,
        actionLabel: 'Always on',
        detail:
            'Works on iOS and Android for shared text, links, screenshots, and pasted content.',
      ),
      ProtectionCapability(
        feature: ProtectionFeature.smsFilter,
        title: 'SMS filtering',
        status: _status(
          enabled: _enabled.contains(ProtectionFeature.smsFilter),
          available: isIos || isAndroid,
          setupCopy: isIos
              ? 'iOS SMS Filter Extension'
              : 'Android SMS permission',
        ),
        available: isIos || isAndroid,
        enabled: _enabled.contains(ProtectionFeature.smsFilter),
        actionLabel: isIos
            ? 'Open iOS filter setup'
            : isAndroid
            ? 'Request SMS permission'
            : 'Unavailable',
        detail: isIos
            ? 'iOS can classify unknown senders through an SMS Filter Extension, not read every message.'
            : 'Android can scan incoming SMS after a clear runtime permission prompt.',
      ),
      ProtectionCapability(
        feature: ProtectionFeature.callProtection,
        title: 'Call protection',
        status: _status(
          enabled: _enabled.contains(ProtectionFeature.callProtection),
          available: isIos || isAndroid,
          setupCopy: isIos
              ? 'iOS Call Directory list'
              : 'Android Call Screening Service',
        ),
        available: isIos || isAndroid,
        enabled: _enabled.contains(ProtectionFeature.callProtection),
        actionLabel: isIos
            ? 'Sync call directory'
            : isAndroid
            ? 'Open call screening setup'
            : 'Unavailable',
        detail: isIos
            ? 'iOS supports a periodically synced scam-number list, not live call analysis.'
            : 'Android can identify or silence known scam numbers through call screening.',
      ),
    ];
  }

  @override
  ProtectionCapability setFeatureEnabled({
    required ProtectionFeature feature,
    required bool enabled,
  }) {
    if (feature == ProtectionFeature.manualShare) {
      return capabilitiesForCurrentDevice().first;
    }
    if (enabled) {
      _enabled.add(feature);
    } else {
      _enabled.remove(feature);
    }
    return capabilitiesForCurrentDevice().firstWhere(
      (capability) => capability.feature == feature,
    );
  }

  String _status({
    required bool enabled,
    required bool available,
    required String setupCopy,
  }) {
    if (!available) return 'Mobile only';
    if (enabled) return 'Active';
    return 'Setup required: $setupCopy';
  }
}
