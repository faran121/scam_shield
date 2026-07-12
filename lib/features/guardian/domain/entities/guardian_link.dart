enum GuardianLinkStatus { pending, active, revoked }

class GuardianLink {
  const GuardianLink({
    required this.id,
    required this.guardianName,
    required this.protectedName,
    required this.status,
    required this.detailSharingEnabled,
    required this.createdAt,
  });

  final String id;
  final String guardianName;
  final String protectedName;
  final GuardianLinkStatus status;
  final bool detailSharingEnabled;
  final DateTime createdAt;
}
