import '../../../check/domain/entities/check_record.dart';

enum ReportTarget { bank, authority, senderDecline }

class ReportDraft {
  const ReportDraft({
    required this.id,
    required this.checkId,
    required this.target,
    required this.content,
    required this.createdAt,
  });

  final String id;
  final String checkId;
  final ReportTarget target;
  final String content;
  final DateTime createdAt;
}

extension ReportTargetX on ReportTarget {
  String get label => switch (this) {
    ReportTarget.bank => 'Bank fraud line',
    ReportTarget.authority => 'Authority report',
    ReportTarget.senderDecline => 'Decline sender',
  };
}

class ReportDraftRequest {
  const ReportDraftRequest({required this.check, required this.target});

  final CheckRecord check;
  final ReportTarget target;
}
