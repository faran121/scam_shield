enum ProtectionPlatform { ios, android, other }

enum ProtectionFeature { manualShare, smsFilter, callProtection }

class ProtectionCapability {
  const ProtectionCapability({
    required this.feature,
    required this.title,
    required this.status,
    required this.available,
    required this.enabled,
    required this.detail,
    required this.actionLabel,
  });

  final ProtectionFeature feature;
  final String title;
  final String status;
  final bool available;
  final bool enabled;
  final String detail;
  final String actionLabel;
}
