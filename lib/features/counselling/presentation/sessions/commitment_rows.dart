import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/widgets/counselling_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// A held session's commitments: what the student agreed to, by when and
/// what happens if they don't, where each stands with the student, and
/// closing it (kept or broken once accepted and due; dropped while open).
/// [onAdd] opens "Add a commitment" (`null`: may not).
class CommitmentRows extends StatelessWidget {
  /// Creates the rows.
  const CommitmentRows({
    required this.session,
    required this.today,
    this.onAdd,
    super.key,
  });

  /// The session.
  final CounsellingSession session;

  /// Today (kept or broken only from the due date).
  final DateTime today;

  /// Adds one.
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final mayClose = session.can.act || session.can.commit;
    return HKeyValueGroup(
      title: t.commitments,
      children: [
        if (session.commitments.isEmpty)
          HText(t.noCommitments, tone: HTextTone.tertiary),
        for (final c in session.commitments) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: HText(c.what, style: HTextStyle.titleSm)),
              HSpace.hgap2,
              HStatusPill(
                t.commitmentStatus[c.status] ?? c.statusLabel,
                tone: commitmentTone(c.status),
              ),
            ],
          ),
          HText(
            t.dueBy(date: isoDateLabel(c.dueOn, 'EEE d MMM')),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          HText(
            t.ifNot(consequence: c.consequence),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (c.rejectReason.isNotEmpty)
            HText(
              t.rejectedBecause(reason: c.rejectReason),
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          if (c.closeNote.isNotEmpty)
            HText(
              c.closeNote,
              style: HTextStyle.bodySm,
              tone: HTextTone.tertiary,
            ),
          if (mayClose && c.isOpen)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.ghost(
                label: t.closeCommitment,
                onPressed: () => unawaited(_close(context, c)),
              ),
            ),
        ],
        if (onAdd != null)
          CappedText(
            child: HButton.tonal(
              label: t.addCommitment,
              icon: HIcons.add,
              onPressed: onAdd,
            ),
          ),
      ],
    );
  }

  Future<void> _close(BuildContext context, Commitment c) async {
    final t = Translations.of(context).counselling;
    final actions = context.read<SessionActions>();
    final due = DateTime.tryParse(c.dueOn ?? '');
    final judged =
        c.status == 'accepted' &&
        due != null &&
        !DateTime(today.year, today.month, today.day).isBefore(due);
    final outcome = await HActionSheet.show<String>(
      context,
      title: c.what,
      cancelLabel: Translations.of(context).common.cancel,
      actions: [
        if (judged)
          HSheetAction(label: t.kept, value: 'kept', icon: HIcons.checkCircle),
        if (judged)
          HSheetAction(
            label: t.broken,
            value: 'broken',
            icon: HIcons.close,
            destructive: true,
          ),
        HSheetAction(label: t.dropped, value: 'dropped', icon: HIcons.delete),
      ],
    );
    if (outcome == null || !context.mounted) return;
    final note = await TextPromptSheet.show(
      context,
      title: t.closeTitle,
      label: t.closeNote,
      hint: t.optional,
      send: t.closeCommitment,
    );
    if (note != null) await actions.closeCommitment(c.id, outcome, note);
  }
}
