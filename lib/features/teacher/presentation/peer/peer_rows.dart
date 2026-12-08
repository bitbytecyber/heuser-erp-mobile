import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/peer_overview.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_actions.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// A tutor application, offer or tutor: the student, the subject, how they
/// stand and, for one the teacher may decide, the actions.
class ApprovalRow extends StatelessWidget {
  /// Creates the row.
  const ApprovalRow({required this.approval, required this.busy, super.key});

  /// The row.
  final PeerApproval approval;

  /// An action is on its way.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.peer;
    final a = approval;
    final f = a.facts;
    final actions = context.read<PeerActions>();
    final lines = [
      '${a.subject} · ${a.statusLabel}',
      if (f != null && f.band != null)
        t.standing(
          band: f.band!,
          avg: f.average?.toStringAsFixed(0) ?? '–',
          att: f.attendance?.toStringAsFixed(0) ?? '–',
        ),
      if (a.note.isNotEmpty) '“${a.note}”',
      if (a.sessionsThisWeek != null) t.thisWeek(n: a.sessionsThisWeek!),
      if (a.noShows > 0) t.noShows(n: a.noShows),
      if (a.endReason.isNotEmpty) a.endReason,
      if (a.decisionNote.isNotEmpty) a.decisionNote,
    ];
    final blocked = f?.blocks ?? const <String>[];
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText('${a.studentName} · ${a.stdId}', style: HTextStyle.titleSm),
          for (final l in lines)
            HText(l, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (blocked.isNotEmpty)
            HText(
              t.blocked(why: blocked.join(', ')),
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          if (!a.canDecide && (a.status == 'applied' || a.status == 'approved'))
            HText(
              t.notYours,
              style: HTextStyle.bodySm,
              tone: HTextTone.tertiary,
            ),
          if (a.canDecide) ...[
            HSpace.gap2,
            CappedText(
              child: Wrap(
                spacing: HSpace.x2,
                runSpacing: HSpace.x2,
                children: [
                  if (a.status == 'applied') ...[
                    HButton.filled(
                      label: t.approve,
                      size: HButtonSize.sm,
                      expand: false,
                      onPressed: busy || blocked.isNotEmpty
                          ? null
                          : () =>
                                unawaited(actions.decide(a.id, approve: true)),
                    ),
                    HButton.outline(
                      label: t.reject,
                      size: HButtonSize.sm,
                      expand: false,
                      onPressed: busy
                          ? null
                          : () => unawaited(_reject(context)),
                    ),
                  ],
                  if (a.status == 'offered')
                    HButton.outline(
                      label: t.withdraw,
                      size: HButtonSize.sm,
                      expand: false,
                      onPressed: busy
                          ? null
                          : () => unawaited(actions.withdraw(a.id)),
                    ),
                  if (a.status == 'approved')
                    HButton.outline(
                      label: t.revoke,
                      size: HButtonSize.sm,
                      expand: false,
                      onPressed: busy
                          ? null
                          : () => unawaited(_revoke(context)),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _reject(BuildContext context) async {
    final t = Translations.of(context).teacher.peer;
    final actions = context.read<PeerActions>();
    final note = await TextPromptSheet.show(
      context,
      title: t.rejectTitle,
      label: t.rejectLabel,
      hint: t.rejectHint,
      send: t.reject,
    );
    if (note != null) {
      await actions.decide(approval.id, approve: false, note: note);
    }
  }

  Future<void> _revoke(BuildContext context) async {
    final t = Translations.of(context).teacher.peer;
    final actions = context.read<PeerActions>();
    final reason = await TextPromptSheet.show(
      context,
      title: t.revokeTitle,
      label: t.revokeLabel,
      send: t.revoke,
      requiredMessage: t.reasonRequired,
    );
    if (reason != null) await actions.revoke(approval.id, reason);
  }
}
