import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/widgets/counselling_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// Who did what and when on a session's history line.
String logLine(SessionLogEntry e) => [
  if (e.by != null && e.by!.isNotEmpty) e.by!,
  isoDateLabel(e.at, 'd MMM y, HH:mm'),
].join(' · ');

/// A session's facts: where it stands, the student, the type, when (and
/// where and how long while proposed), the topic, the follow-up, the
/// classes it excused and why it was cancelled.
class SessionFacts extends StatelessWidget {
  /// Creates the facts.
  const SessionFacts({required this.session, super.key});

  /// The session.
  final CounsellingSession session;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final s = session;
    return HKeyValueGroup(
      title: s.topic.isEmpty
          ? t.kindSession(kind: kindLabel(context, s.kind))
          : s.topic,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: HStatusPill(
            statusLabel(context, s.status),
            tone: statusTone(s.status),
          ),
        ),
        HKeyValue(
          label: t.student,
          value: [
            s.studentName,
            s.stdId,
          ].where((x) => x.isNotEmpty).join(' · '),
        ),
        HKeyValue(label: t.type, value: kindLabel(context, s.kind)),
        if (s.heldOn != null)
          HKeyValue(
            label: t.heldOn,
            value: isoDateLabel(s.heldOn, 'EEEE d MMMM y'),
          )
        else if (s.scheduledAt != null)
          HKeyValue(
            label: t.when,
            value:
                '${isoDateLabel(s.scheduledAt, 'EEEE d MMMM, HH:mm')} · ${t.minutes(n: s.durationMinutes)}',
          ),
        if (s.place.isNotEmpty) HKeyValue(label: t.place, value: s.place),
        if (s.counsellor != null)
          HKeyValue(label: t.counsellor, value: s.counsellor!),
        if (s.followUpOn != null)
          HKeyValue(
            label: t.followUp,
            value: isoDateLabel(s.followUpOn, 'EEEE d MMMM y'),
          ),
        if (s.excusedClasses.isNotEmpty)
          HKeyValue(label: t.excused, value: s.excusedClasses.join('\n')),
        if (s.excuseProblem != null)
          HKeyValue(label: t.excused, value: s.excuseProblem!),
        if (s.cancelReason.isNotEmpty)
          HKeyValue(label: t.cancelReason, value: s.cancelReason),
        if (s.editableUntil != null && s.can.editNotes)
          HText(
            t.editableUntil(date: isoDateLabel(s.editableUntil, 'd MMMM')),
            style: HTextStyle.bodySm,
            tone: HTextTone.tertiary,
          ),
      ],
    );
  }
}
