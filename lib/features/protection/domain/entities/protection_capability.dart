enum ProtectionPlatform { ios, android, other }

class ProtectionCapability {
  const ProtectionCapability({
    required this.title,
    required this.status,
    required this.available,
    required this.detail,
  });

  final String title;
  final String status;
  final bool available;
  final String detail;
}
