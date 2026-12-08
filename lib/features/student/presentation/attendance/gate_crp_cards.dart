import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/day_status.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "At the gate today": the first entry and the last exit, side by side.
class GateTodayCard extends StatelessWidget {
  /// Creates the card.
  const GateTodayCard({required this.gate, super.key});

  /// Today's gate times.
  final GateDay gate;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final entered = gate.entered;
    final left = gate.left;
    return SectionCard(
      title: t.gateTitle,
      rows: const [],
      empty: entered == null ? t.gateNone : null,
      lead: entered == null
          ? null
          : Wrap(
              spacing: HSpace.x8,
              runSpacing: HSpace.x2,
              children: [
                _Time(label: t.gateIn, value: clockLabel(entered)),
                _Time(
                  label: t.gateOut,
                  value: left == null ? t.gateNotOut : clockLabel(left),
                  muted: left == null,
                ),
              ],
            ),
    );
  }
}

class _Time extends StatelessWidget {
  const _Time({required this.label, required this.value, this.muted = false});
  final String label;
  final String value;
  final bool muted;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(label, style: HTextStyle.labelSm, tone: HTextTone.secondary),
        HText(
          value,
          style: HTextStyle.figure,
          weight: FontWeight.w700,
          tone: muted ? HTextTone.tertiary : HTextTone.primary,
          tabular: true,
        ),
      ],
    ),
  );
}

/// "Career Readiness": each active place with its own % (ADR 0004), kept
/// apart from the subjects, and what the CRP ladder does.
class CrpAttendanceCard extends StatelessWidget {
  /// Creates the card.
  const CrpAttendanceCard({required this.places, super.key});

  /// Active places with a figure.
  final List<CrpPlace> places;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    return SectionCard(
      title: t.crpTitle,
      lead: HText(
        t.crpNote,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      rows: [for (final p in places) _CrpRow(p)],
    );
  }
}

class _CrpRow extends StatelessWidget {
  const _CrpRow(this.p);
  final CrpPlace p;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.attendance;
    final f = p.figure!;
    final pct = f.percent;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(p.crpName, style: HTextStyle.titleSm),
                HText(
                  [
                    t.attendedOf(
                      attended: '${f.attended}',
                      delivered: '${f.delivered}',
                    ),
                    if (pct == null && f.activatesIn > 0)
                      t.crpCounts(n: f.activatesIn),
                  ].join(' · '),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                  tabular: true,
                ),
              ],
            ),
          ),
          HSpace.hgap3,
          HText(
            pct == null ? tr.student.noFigure : percentLabel(pct),
            style: HTextStyle.figure,
            weight: FontWeight.w700,
            tone: pct == null ? HTextTone.tertiary : HTextTone.primary,
            tabular: true,
          ),
        ],
      ),
    );
  }
}

/// The Leave link: requests and "Ask for leave" live on the Leave page.
class LeaveLinkCard extends StatelessWidget {
  /// Creates the link.
  const LeaveLinkCard({required this.onOpen, super.key});

  /// Opens Leave.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    return HCard(
      elevation: HCardElevation.flat,
      onTap: onOpen,
      semanticsLabel: t.leaveRow,
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        children: [
          const HIcon(HIcons.calendar, tone: HTextTone.brand),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(t.leaveRow, style: HTextStyle.titleSm),
                HText(
                  t.leaveHint,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              ],
            ),
          ),
          HSpace.hgap2,
          const HIcon(
            HIcons.chevronRight,
            size: HIconSize.sm,
            tone: HTextTone.tertiary,
          ),
        ],
      ),
    );
  }
}

/// The CRP places [crp] lists with a figure to show (an empty list for none).
List<CrpPlace> crpPlaces(StudentCrp? crp) =>
    crp == null ? const [] : crpWithFigures(crp.mine);
