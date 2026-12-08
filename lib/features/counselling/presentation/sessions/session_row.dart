import 'package:flutter/widgets.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/widgets/counselling_labels.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// One session on a list: the topic (or its type), when and the type, the
/// student when [withStudent], and where it stands.
class SessionRow extends StatelessWidget {
  /// Creates the row.
  const SessionRow({
    required this.session,
    this.withStudent = false,
    this.onTap,
    super.key,
  });

  /// The session.
  final CounsellingSession session;

  /// Names the student (my sessions across students).
  final bool withStudent;

  /// Opens it.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final s = session;
    final kind = kindLabel(context, s.kind);
    return WorkRow(
      title: withStudent
          ? s.studentName
          : (s.topic.isEmpty ? t.kindSession(kind: kind) : s.topic),
      line: [
        sessionWhen(s),
        kind,
        if (withStudent && s.topic.isNotEmpty) s.topic,
      ].join(' · '),
      detail: s.privateHidden ? t.privateHiddenShort : null,
      pill: (label: statusLabel(context, s.status), tone: statusTone(s.status)),
      onTap: onTap,
    );
  }
}
