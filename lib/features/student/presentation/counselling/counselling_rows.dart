import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// "From your Academic session on Business Studies attendance · 27 Nov":
/// where the commitment was agreed, when the payload says.
class _FromSession extends StatelessWidget {
  const _FromSession(this.c);
  final Commitment c;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.counselling;
    final s = c.sessionInfo;
    if (s == null || s.typeLabel.isEmpty) return const SizedBox.shrink();
    final date = isoDateLabel(s.heldOn ?? s.scheduledAt, 'd MMM');
    final type = s.typeLabel;
    final text = s.topic.isEmpty
        ? t.fromSession(type: type, date: date)
        : t.fromSessionTopic(type: type, topic: s.topic, date: date);
    return HText(text, style: HTextStyle.bodySm, tone: HTextTone.tertiary);
  }
}

/// A commitment waiting for an answer: what, the consequence, due date, the
/// answer-by deadline (warning tone) and Accept / Reject.
class AwaitingCommitment extends StatelessWidget {
  /// Creates the row.
  const AwaitingCommitment({
    required this.c,
    required this.busy,
    required this.onAccept,
    required this.onReject,
    this.expired = false,
    super.key,
  });

  /// The commitment.
  final Commitment c;

  /// An answer is in flight.
  final bool busy;

  /// Accept.
  final VoidCallback onAccept;

  /// Reject (the page asks for the reason).
  final VoidCallback onReject;

  /// The answer-by day is over; the server would refuse either answer.
  final bool expired;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.counselling;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(c.what, style: HTextStyle.titleSm),
          _FromSession(c),
          if (c.consequence.isNotEmpty)
            HText(
              t.ifNot(consequence: c.consequence),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          HSpace.gap1,
          Wrap(
            spacing: HSpace.x3,
            children: [
              if (c.dueOn != null)
                HText(
                  t.due(date: isoDateLabel(c.dueOn, 'd MMM')),
                  style: HTextStyle.labelSm,
                  tone: HTextTone.secondary,
                ),
              if (c.answerBy != null)
                HText(
                  t.answerBy(date: isoDateLabel(c.answerBy, 'EEE d MMM')),
                  style: HTextStyle.labelSm,
                  tone: HTextTone.warning,
                ),
            ],
          ),
          HSpace.gap3,
          if (expired)
            HText(
              t.answerPassed,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            )
          else
            Row(
              children: [
                Expanded(
                  child: HButton.filled(
                    label: t.accept,
                    size: HButtonSize.sm,
                    loading: busy,
                    onPressed: busy ? null : onAccept,
                  ),
                ),
                HSpace.hgap3,
                Expanded(
                  child: HButton.outline(
                    label: t.reject,
                    size: HButtonSize.sm,
                    onPressed: busy ? null : onReject,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// An answered or closed commitment and where it stands.
class CommitmentRow extends StatelessWidget {
  /// Creates the row.
  const CommitmentRow(this.c, {super.key});

  /// The commitment.
  final Commitment c;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.counselling;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: HText(c.what, style: HTextStyle.titleSm),
              ),
              HSpace.hgap2,
              // Flexible: a long label ("Rejected by student") wraps at
              // large text sizes instead of pushing the row off the card.
              Flexible(
                child: HText(
                  c.statusLabel,
                  style: HTextStyle.labelSm,
                  tone: HTextTone.secondary,
                  align: TextAlign.right,
                ),
              ),
            ],
          ),
          _FromSession(c),
          if (c.dueOn != null)
            HText(
              t.due(date: isoDateLabel(c.dueOn, 'd MMM')),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          if (c.rejectReason.isNotEmpty)
            HText(
              t.rejectedBecause(reason: c.rejectReason),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          if (c.closeNote.isNotEmpty)
            HText(
              c.closeNote,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
        ],
      ),
    );
  }
}

/// A session: type and topic, then when and where (coming up) or the day
/// held and the counsellor's note for the student (past).
class SessionRow extends StatelessWidget {
  /// Creates the row.
  const SessionRow(this.s, {super.key});

  /// The session.
  final CounsellingMeeting s;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.counselling;
    final title = s.topic.isEmpty
        ? s.typeLabel
        : t.sessionLine(type: s.typeLabel, topic: s.topic);
    final when = isoDateLabel(s.scheduledAt, 'EEE d MMM, H:mm');
    final held = s.heldOn != null;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: HText(title, style: HTextStyle.titleSm)),
              if (s.status != 'proposed') ...[
                HSpace.hgap2,
                HText(
                  s.statusLabel,
                  style: HTextStyle.labelSm,
                  tone: HTextTone.secondary,
                ),
              ],
            ],
          ),
          HText(
            held
                ? t.heldOn(date: isoDateLabel(s.heldOn, 'd MMM yyyy'))
                : (s.place.isEmpty
                      ? when
                      : t.place(time: when, place: s.place)),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
            tabular: true,
          ),
          if (s.studentNote.isNotEmpty) ...[HSpace.gap1, HText(s.studentNote)],
        ],
      ),
    );
  }
}
