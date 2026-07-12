import 'dart:io' show Platform;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/protection_capability.dart';
import '../../domain/repositories/protection_repository.dart';

final protectionRepositoryProvider = Provider<ProtectionRepository>(
  (ref) => MockProtectionRepository(),
);

class MockProtectionRepository implements ProtectionRepository {
  @override
  List<ProtectionCapability> capabilitiesForCurrentDevice() {
    final isIos = Platform.isIOS;
    final isAndroid = Platform.isAndroid;
    return [
      ProtectionCapability(
        title: 'Manual share-sheet checks',
        status: 'Available',
        available: true,
        detail:
            'Works on iOS and Android for shared text, links, screenshots, and pasted content.',
      ),
      ProtectionCapability(
        title: 'SMS filtering',
        status: isIos
            ? 'iOS extension required'
            : isAndroid
            ? 'Android permission required'
            : 'Mobile only',
        available: isIos || isAndroid,
        detail: isIos
            ? 'iOS can classify unknown senders through an SMS Filter Extension, not read every message.'
            : 'Android can scan incoming SMS after a clear runtime permission prompt.',
      ),
      ProtectionCapability(
        title: 'Call protection',
        status: isIos
            ? 'Call Directory list'
            : isAndroid
            ? 'Call Screening Service'
            : 'Mobile only',
        available: isIos || isAndroid,
        detail: isIos
            ? 'iOS supports a periodically synced scam-number list, not live call analysis.'
            : 'Android can identify or silence known scam numbers through call screening.',
      ),
    ];
  }
}
