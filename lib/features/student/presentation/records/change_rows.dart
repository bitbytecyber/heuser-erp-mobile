import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/records/title_pill.dart';

/// The window line: dates, decisions, appeals, and what the phase means.
String windowNote(ChangeOptions o, Translations tr) {
  final t = tr.student.changes;
  if (!o.enrolled) return t.notEnrolled;
  final w = o.window;
  if (w == null) return t.noWindow;
  String when(String? iso) => isoDateLabel(iso, 'd MMM, HH:mm');
  String day(String? iso) => isoDateLabel(iso, 'EEE d MMM');
  return [
    t.window(
      opens: when(w.opensAt),
      closes: when(w.closesAt),
      decision: day(w.decisionOn),
      effective: day(w.effectiveOn),
      appealBy: when(w.appealBy),
    ),
    if (o.phase == 'late') t.late,
    if (o.phase == 'closed') t.closed,
  ].join(' ');
}

/// A request: what is asked, where it stands (the backend's own words), the
/// decision and its rule once issued, any appeal, and Withdraw / Appeal.
class ChangeRowView extends StatelessWidget {
  /// Creates the row.
  const ChangeRowView({
    required this.row,
    required this.busy,
    required this.onWithdraw,
    required this.onAppeal,
    super.key,
  });

  /// The request.
  final ChangeRequestRow row;

  /// An action on it is in flight.
  final bool busy;

  /// Withdraw (the page confirms first).
  final VoidCallback onWithdraw;

  /// Appeal a refusal (the page asks for the text).
  final VoidCallback onAppeal;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.changes;
    final r = row;
    final issued = r.stage == 'issued';
    final (pill, tone) = switch ((r.stage, r.outcome)) {
      ('issued', 'approved') => (t.state.approved, HTone.success),
      ('issued', 'refused') => (t.state.refused, HTone.danger),
      ('withdrawn', _) => (t.state.withdrawn, HTone.neutral),
      _ => (t.state.inProgress, HTone.info),
    };
    final what = r.what.isEmpty
        ? r.categoryLabel
        : '${r.what[0].toUpperCase()}${r.what.substring(1)}';
    final meta = [
      t.sent(date: isoDateLabel(r.submittedAt, 'd MMM, HH:mm')),
      if (r.raisedAs != 'student' && r.raisedAsLabel.isNotEmpty)
        t.raisedBy(who: r.raisedAsLabel.toLowerCase()),
    ].join(' · ');
    final decision = switch ((issued, r.outcome)) {
      (true, 'approved') => [
        if (r.effectiveOn != null && r.placedGroup != null)
          t.effectiveIn(
            date: isoDateLabel(r.effectiveOn, 'd MMM yyyy'),
            group: r.placedGroup!,
          )
        else if (r.effectiveOn != null)
          t.effective(date: isoDateLabel(r.effectiveOn, 'd MMM yyyy')),
        if (r.rule.isNotEmpty) t.issuedUnder(rule: r.rule),
      ].join('. '),
      (true, 'refused') => t.refusedStay(rule: r.rule),
      _ => null,
    };
    final ap = r.appeal;
    final appeal = ap == null
        ? null
        : t.appealFiled(
            date: isoDateLabel(ap.filedAt, 'd MMM'),
            outcome: ap.outcome == null || ap.outcome!.isEmpty
                ? t.appealWithDean
                : ap.outcome == 'allowed'
                ? (ap.placed ?? false
                      ? t.appealPlaced(outcome: ap.outcomeLabel)
                      : t.appealNoPlace(outcome: ap.outcomeLabel))
                : ap.outcomeLabel,
          );
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitlePill(
            title: what,
            pill: HStatusPill(pill, tone: tone),
          ),
          if (r.studentStatus.isNotEmpty) HText(r.studentStatus),
          HText(meta, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (r.reason.isNotEmpty)
            HText(
              r.reason,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          if (decision != null && decision.isNotEmpty) ...[
            HSpace.gap1,
            HText(decision),
          ],
          if (appeal != null) ...[HSpace.gap1, HText(appeal)],
          if (r.live || r.canAppeal) ...[
            HSpace.gap2,
            Wrap(
              spacing: HSpace.x2,
              runSpacing: HSpace.x2,
              children: [
                if (r.live)
                  HButton.outline(
                    label: t.withdraw,
                    size: HButtonSize.sm,
                    loading: busy,
                    onPressed: busy ? null : onWithdraw,
                  ),
                if (r.canAppeal)
                  HButton.tonal(
                    label: t.appeal,
                    size: HButtonSize.sm,
                    loading: busy,
                    onPressed: busy ? null : onAppeal,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
