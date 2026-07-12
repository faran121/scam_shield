class GuardianAlert {
  const GuardianAlert({
    required this.id,
    required this.protectedName,
    required this.summary,
    required this.createdAt,
    this.detail,
  });

  final String id;
  final String protectedName;
  final String summary;
  final String? detail;
  final DateTime createdAt;
}
