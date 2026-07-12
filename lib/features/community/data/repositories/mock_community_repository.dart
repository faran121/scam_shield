import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/awareness_item.dart';
import '../../domain/repositories/community_repository.dart';

final communityRepositoryProvider = Provider<CommunityRepository>(
  (ref) => MockCommunityRepository(),
);

class MockCommunityRepository implements CommunityRepository {
  final _uuid = const Uuid();
  final List<AwarenessItem> _items = [
    AwarenessItem(
      id: 'bank-link',
      title: 'Bank lockout texts',
      summary:
          'People are reporting texts that claim an account is locked and push a lookalike login link.',
      scamType: 'Account impersonation',
      reportCount: 42,
      updatedAt: DateTime(2026, 7, 12),
      actions: const [
        'Do not use the link.',
        'Open your bank app directly.',
        'Call the number on your card if worried.',
      ],
    ),
    AwarenessItem(
      id: 'family-emergency',
      title: 'Family emergency money requests',
      summary:
          'Messages impersonate a relative and ask for wire, crypto, or gift cards while telling you not to tell anyone.',
      scamType: 'Family emergency scam',
      reportCount: 31,
      updatedAt: DateTime(2026, 7, 12),
      actions: const [
        'Call the family member directly.',
        'Use a family safe word.',
        'Do not send money under pressure.',
      ],
    ),
    AwarenessItem(
      id: 'delivery-fee',
      title: 'Fake delivery fee links',
      summary:
          'A small redelivery fee is used to collect card details through a fake parcel page.',
      scamType: 'Delivery phishing',
      reportCount: 27,
      updatedAt: DateTime(2026, 7, 12),
      actions: const [
        'Track packages in the carrier app.',
        'Avoid short links from texts.',
      ],
    ),
  ];

  @override
  Future<Either<Failure, AwarenessItem>> reportPattern({
    required String pattern,
    required String scamType,
  }) async {
    final item = AwarenessItem(
      id: _uuid.v4(),
      title: pattern.trim().isEmpty ? 'New community pattern' : pattern.trim(),
      summary:
          'This pattern was added locally as an anonymized community report.',
      scamType: scamType.trim().isEmpty
          ? 'Suspicious pattern'
          : scamType.trim(),
      reportCount: 1,
      updatedAt: DateTime.now(),
      actions: const [
        'Verify independently.',
        'Avoid links, payment instructions, and reply paths from the message.',
      ],
    );
    _items.insert(0, item);
    return Right(item);
  }

  @override
  Future<Either<Failure, List<AwarenessItem>>> trendingAwareness() async {
    return Right(List.unmodifiable(_items));
  }
}
