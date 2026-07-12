import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/protection/data/repositories/mock_protection_repository.dart';
import 'package:scam_shield/features/protection/domain/entities/protection_capability.dart';

void main() {
  test('manual checks are always active', () {
    final repository = MockProtectionRepository();

    final manual = repository.capabilitiesForCurrentDevice().firstWhere(
      (capability) => capability.feature == ProtectionFeature.manualShare,
    );

    expect(manual.enabled, isTrue);
    expect(manual.available, isTrue);
  });

  test('can toggle available protection feature state', () {
    final repository = MockProtectionRepository();

    final updated = repository.setFeatureEnabled(
      feature: ProtectionFeature.smsFilter,
      enabled: true,
    );

    if (updated.available) {
      expect(updated.enabled, isTrue);
      expect(updated.status, 'Active');
    } else {
      expect(updated.status, 'Mobile only');
    }
  });
}
