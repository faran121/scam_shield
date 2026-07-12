import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/features/guardian/data/repositories/mock_guardian_repository.dart';
import 'package:scam_shield/features/guardian/domain/entities/guardian_link.dart';

void main() {
  test('requires accepted consent before detailed guardian alert', () async {
    final repository = MockGuardianRepository();
    final invite = await repository.createInvitation('Mom');
    final link = invite.getOrElse((_) => throw StateError('expected invite'));

    final accepted = await repository.acceptInvitation(
      linkId: link.id,
      detailSharingEnabled: false,
    );
    expect(
      accepted.getOrElse((_) => throw StateError('expected accepted')).status,
      GuardianLinkStatus.active,
    );

    final alert = await repository.mockSuspiciousAlert();

    alert.fold((_) => fail('expected alert'), (value) {
      expect(value.summary, contains('suspicious'));
      expect(value.detail, isNull);
    });
  });
}
