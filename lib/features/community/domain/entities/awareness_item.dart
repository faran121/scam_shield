class AwarenessItem {
  const AwarenessItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.scamType,
    required this.reportCount,
    required this.updatedAt,
    required this.actions,
  });

  final String id;
  final String title;
  final String summary;
  final String scamType;
  final int reportCount;
  final DateTime updatedAt;
  final List<String> actions;
}
