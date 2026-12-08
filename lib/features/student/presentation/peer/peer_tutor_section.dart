import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// The tutor's posts: any block on tutoring, each application or offer
/// with its answer, and the way to apply.
class PeerTutorPosts extends StatelessWidget {
  /// Creates the section.
  const PeerTutorPosts({
    required this.peer,
    required this.busyKey,
    required this.onAction,
    required this.onApply,
    super.key,
  });

  /// The page payload.
  final StudentPeer peer;

  /// The action in flight, if any.
  final String? busyKey;

  /// Accept, decline or withdraw an approval.
  final void Function(TutorApprovalRow a, ApprovalAction action) onAction;

  /// Opens "Apply to tutor".
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.peer;
    final blocked = peer.blocks.isNotEmpty;
    return SectionCard(
      title: t.yourPosts,
      lead: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(
            t.tutorIntro,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (blocked) ...[
            HSpace.gap2,
            HText(
              t.blocked,
              style: HTextStyle.labelSm,
              tone: HTextTone.warning,
            ),
            for (final b in peer.blocks)
              HText(b, style: HTextStyle.bodySm, tone: HTextTone.warning),
          ],
          if (!blocked && peer.canApply.isNotEmpty) ...[
            HSpace.gap3,
            HButton.tonal(
              label: t.apply,
              icon: HIcons.add,
              loading: busyKey == 'apply',
              onPressed: busyKey == null ? onApply : null,
            ),
          ],
        ],
      ),
      empty: t.noPosts,
      rows: [
        for (final a in peer.approvals)
          Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: HText(a.subject, style: HTextStyle.titleSm),
                    ),
                    HSpace.hgap2,
                    Flexible(
                      // The server's label is written for the student.
                      child: HText(
                        a.statusLabel,
                        style: HTextStyle.labelSm,
                        tone: a.status == ApprovalStatus.offered
                            ? HTextTone.brand
                            : HTextTone.secondary,
                        align: TextAlign.right,
                      ),
                    ),
                  ],
                ),
                if (a.note.isNotEmpty)
                  HText(
                    a.note,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (a.decisionNote.isNotEmpty)
                  HText(
                    a.decisionNote,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (a.endReason.isNotEmpty)
                  HText(
                    a.endReason,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (canWithdrawApproval(a)) ...[
                  HSpace.gap2,
                  Row(
                    children: [
                      if (a.status == ApprovalStatus.offered) ...[
                        Expanded(
                          child: HButton.filled(
                            label: t.accept,
                            size: HButtonSize.sm,
                            loading: busyKey == 'approval:${a.id}',
                            onPressed: busyKey == null && !blocked
                                ? () => onAction(a, ApprovalAction.accept)
                                : null,
                          ),
                        ),
                        HSpace.hgap3,
                        Expanded(
                          child: HButton.outline(
                            label: t.decline,
                            size: HButtonSize.sm,
                            onPressed: busyKey == null
                                ? () => onAction(a, ApprovalAction.decline)
                                : null,
                          ),
                        ),
                      ] else
                        HButton.ghost(
                          label: t.withdraw,
                          size: HButtonSize.sm,
                          loading: busyKey == 'approval:${a.id}',
                          onPressed: busyKey == null
                              ? () => onAction(a, ApprovalAction.withdraw)
                              : null,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
