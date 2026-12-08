import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// A leave request: dates in the display face with the day count, the
/// reason, a status pill, notes (covers an assessment, from a parent's
/// email…) and Withdraw while it can be.
class LeaveRowView extends StatelessWidget {
  /// Creates the row.
  const LeaveRowView({
    required this.row,
    required this.busy,
    required this.onWithdraw,
    super.key,
  });

  /// The request.
  final LeaveRow row;

  /// A withdrawal of this row is in flight.
  final bool busy;

  /// Withdraw (the page confirms first).
  final VoidCallback onWithdraw;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.leave;
    final (label, tone) = switch (row.status) {
      LeaveStatus.pending => (t.pending, HTone.info),
      LeaveStatus.approved => (t.approved, HTone.success),
      LeaveStatus.declined => (t.declined, HTone.danger),
      LeaveStatus.withdrawn => (t.withdrawn, HTone.neutral),
      LeaveStatus.unknown => (t.unknown, HTone.neutral),
    };
    final notes = [
      if (row.coversAssessment) t.coversAssessment,
      if (row.via == 'parent_email') t.viaParent,
      // Parent portal: who asked, when it was not the Guardian reading.
      if (row.askedBy.isNotEmpty && row.via != 'parent_email')
        t.askedBy(who: row.askedBy),
      if (row.afterAbsence) t.afterAbsence,
      if (row.hasDocument) t.hasDocument,
    ];
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Wrap(
                  spacing: HSpace.x2,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: [
                    HText(
                      dateRangeLabel(row.startDate, row.endDate),
                      style: HTextStyle.figure,
                      weight: FontWeight.w700,
                      tabular: true,
                    ),
                    HText(
                      t.days(n: row.days),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                    ),
                  ],
                ),
              ),
              HSpace.hgap2,
              HStatusPill(label, tone: tone),
            ],
          ),
          if (row.reason.isNotEmpty)
            HText(row.reason, tone: HTextTone.secondary),
          for (final n in notes)
            HText(n, style: HTextStyle.labelSm, tone: HTextTone.secondary),
          if (row.canWithdraw && row.status == LeaveStatus.pending)
            Align(
              alignment: Alignment.centerLeft,
              child: HButton.ghost(
                label: t.withdraw,
                size: HButtonSize.sm,
                loading: busy,
                onPressed: busy ? null : onWithdraw,
              ),
            ),
        ],
      ),
    );
  }
}

/// An uninformed absence: the date, where the case stands and its decision.
class AbsenceRowView extends StatelessWidget {
  /// Creates the row.
  const AbsenceRowView(
    this.row, {
    this.onSendDocuments,
    this.sending = false,
    super.key,
  });

  /// The absence.
  final AbsenceRow row;

  /// Sends documents for it (parent portal, within 2 working days).
  final VoidCallback? onSendDocuments;

  /// Its documents are uploading.
  final bool sending;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.leave;
    final status = switch (row.status) {
      'open' => t.absenceOpen,
      'no_contact' => t.absenceNoContact,
      _ => t.absenceClosed,
    };
    final docs = row.documentsReceivedOn;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(
            isoDateLabel(row.date, 'd MMM'),
            style: HTextStyle.figure,
            weight: FontWeight.w700,
            tabular: true,
          ),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(
                  row.decision.isNotEmpty ? row.decision : status,
                  style: HTextStyle.titleSm,
                ),
                if (row.decision.isNotEmpty)
                  HText(
                    status,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (docs != null)
                  HText(
                    t.documentsOn(date: isoDateLabel(docs, 'd MMM yyyy')),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (row.runningCount case final n?)
                  HText(
                    t.runningCount(n: n),
                    style: HTextStyle.labelSm,
                    tone: HTextTone.secondary,
                  ),
                for (final d in row.documents)
                  HText(
                    t.documentSent(
                      name: d.name,
                      date: isoDateLabel(d.uploadedAt, 'd MMM'),
                    ),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (onSendDocuments != null) ...[
                  if (row.documentsDueBy case final due?)
                    HText(
                      t.documentsDue(date: isoDateLabel(due, 'EEE d MMM')),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.danger,
                    ),
                  HSpace.gap2,
                  HButton.tonal(
                    label: t.sendDocuments,
                    icon: HIcons.upload,
                    size: HButtonSize.sm,
                    loading: sending,
                    onPressed: sending ? null : onSendDocuments,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
