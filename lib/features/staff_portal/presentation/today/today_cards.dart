import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/tally_strip.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';
import 'package:intl/intl.dart';

String _n(int v) => NumberFormat.decimalPattern().format(v);

/// What waits on the person, one row per kind they decide, opening the
/// Approvals tab.
class WaitingCard extends StatelessWidget {
  /// Creates the card.
  const WaitingCard({required this.approvals, required this.onOpen, super.key});

  /// The counts.
  final ApprovalCounts approvals;

  /// Opens Approvals.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal;
    final w = t.waiting;
    String words(String kind, int n) => switch (kind) {
      'leave' => w.leave(n: n),
      'tutor' => w.tutor(n: n),
      'crp_appeal' => w.crpAppeal(n: n),
      'staff_leave' => w.staffLeave(n: n),
      'adm_offer' => w.admOffer(n: n),
      'adm_plan' => w.admPlan(n: n),
      'adm_rejection' => w.admRejection(n: n),
      'adm_interviewer' => w.admInterviewer(n: n),
      _ => w.other(n: n),
    };
    return SectionCard(
      title: t.today.waitingTitle,
      empty: t.today.nothingWaiting,
      rows: [
        for (final k in approvals.kinds)
          if ((approvals.counts[k] ?? 0) > 0)
            WorkRow(title: words(k, approvals.counts[k]!), onTap: onOpen),
      ],
    );
  }
}

/// The register so far today: % attended of what is marked, classes marked.
class RegisterCard extends StatelessWidget {
  /// Creates the card.
  const RegisterCard({required this.register, super.key});

  /// The figures.
  final RegisterToday register;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.today;
    final pct = register.percent;
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.registerTitle, style: HTextStyle.titleMd),
          HSpace.gap2,
          HText(
            pct == null
                ? t.registerNone
                : t.registerPercent(percent: pct.toStringAsFixed(0)),
            style: HTextStyle.headlineMd,
            tabular: true,
          ),
          HText(
            t.registerMarked(
              marked: register.classesMarked,
              n: register.classes,
            ),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (register.classes > 0) ...[
            HSpace.gap3,
            HSplitBar(
              total: register.classes,
              parts: [
                HSplitPart(value: register.classesMarked, tone: HTone.success),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// The admissions office's day in four figures; the title opens the
/// office when [onOpen] is given.
class AdmissionsCard extends StatelessWidget {
  /// Creates the card.
  const AdmissionsCard({required this.admissions, this.onOpen, super.key});

  /// The figures.
  final AdmissionsToday admissions;

  /// Opens the admissions office.
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.today;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: HSpace.x2),
          child: Row(
            children: [
              Expanded(
                child: HText(t.admissionsTitle, style: HTextStyle.titleMd),
              ),
              if (onOpen != null)
                HButton.ghost(
                  label: t.openOffice,
                  size: HButtonSize.sm,
                  trailingIcon: HIcons.chevronRight,
                  onPressed: onOpen,
                ),
            ],
          ),
        ),
        TallyStrip(
          items: [
            (figure: _n(admissions.pipeline), label: t.pipeline),
            (figure: _n(admissions.interviewsToday), label: t.interviews),
          ],
        ),
        HSpace.gap2,
        TallyStrip(
          items: [
            (figure: _n(admissions.offersToApprove), label: t.offers),
            (figure: _n(admissions.toEnrol), label: t.toEnrol),
          ],
        ),
      ],
    );
  }
}

/// The live board by group: each programme (or section) with its split
/// and how many are in of the roll; a row opens who is not in.
class BoardGroupsCard extends StatelessWidget {
  /// Creates the card.
  const BoardGroupsCard({
    required this.board,
    required this.onGroup,
    super.key,
  });

  /// The board.
  final LiveBoard board;

  /// Opens a group's list.
  final ValueChanged<BoardTally> onGroup;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal;
    return SectionCard(
      title: t.today.boardTitle,
      lead: HText(
        t.today.boardHint,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      rows: [for (final g in board.groups) _GroupRow(group: g, onTap: onGroup)],
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({required this.group, required this.onTap});

  final BoardTally group;
  final ValueChanged<BoardTally> onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal;
    final b = t.bucket;
    final line = [
      for (final k in BoardBucket.split.skip(1))
        if (k.of(group) > 0)
          '${_n(k.of(group))} ${switch (k) {
            BoardBucket.out => b.out,
            BoardBucket.leave => b.leave,
            _ => b.absent,
          }}',
      if (group.late > 0) '${_n(group.late)} ${b.late}',
    ].join(' · ');
    return HPressable(
      onPressed: () => onTap(group),
      pressedScale: 1,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: HText(group.label, style: HTextStyle.titleSm)),
                HText(
                  '${_n(group.inNow)}/${_n(group.strength)}',
                  style: HTextStyle.figure,
                ),
                HSpace.hgap1,
                const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
              ],
            ),
            HSpace.gap2,
            HSplitBar(
              total: group.strength,
              semanticsLabel: t.today.figureLabel(
                n: group.strength,
                inNow: _n(group.inNow),
              ),
              parts: [
                HSplitPart(value: group.inNow, tone: HTone.success),
                HSplitPart(value: group.out, tone: HTone.info),
                HSplitPart(value: group.leave, tone: HTone.warning),
              ],
            ),
            if (line.isNotEmpty) ...[
              HSpace.gap1,
              HText(line, style: HTextStyle.bodySm, tone: HTextTone.secondary),
            ],
          ],
        ),
      ),
    );
  }
}
