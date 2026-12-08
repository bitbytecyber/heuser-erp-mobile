import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/records/title_pill.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "Suspension and probation" as communicated (§9, §10): a suspension in
/// force first, each probation with its period, conditions, exit
/// requirements and its letter, past suspensions, and the way to Appeals.
class ConductCard extends StatelessWidget {
  /// Creates the card.
  const ConductCard({
    required this.standing,
    this.onLetter,
    this.letterBusy,
    this.onAppeals,
    super.key,
  });

  /// The full standing.
  final AttendanceStanding standing;

  /// Opens a probation's letter.
  final ValueChanged<ProbationRecord>? onLetter;

  /// Whether a probation's letter is downloading.
  final bool Function(ProbationRecord p)? letterBusy;

  /// Opens Appeals.
  final VoidCallback? onAppeals;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    String day(String? iso) => isoDateLabel(iso, 'd MMM yyyy');
    return SectionCard(
      title: t.conductTitle,
      rows: [
        for (final s in standing.suspensions.where((s) => s.inForce))
          _Block(
            title: [
              t.suspendedSince(date: day(s.startsOn)),
              if (s.subject != null) s.subject!,
            ].join(' · '),
            titleTone: HTextTone.danger,
            lines: [
              s.ground,
              if (s.liftedBy.isNotEmpty) t.suspensionInForce(who: s.liftedBy),
            ],
          ),
        for (final p in standing.probations)
          _ProbationBlock(
            probation: p,
            onLetter: onLetter == null ? null : () => onLetter!(p),
            busy: letterBusy?.call(p) ?? false,
          ),
        for (final s in standing.suspensions.where((s) => !s.inForce))
          _Block(
            title: [
              t.pastSuspension(
                dates: s.startsOn == null || s.liftedOn == null
                    ? day(s.startsOn)
                    : dateRangeLabel(s.startsOn!, s.liftedOn!),
              ),
              if (s.subject != null) s.subject!,
            ].join(' · '),
            lines: [
              s.ground,
              t.lifted(date: day(s.liftedOn)),
            ],
          ),
        if (onAppeals != null)
          HListTile(
            title: t.appealsLink,
            icon: HIcons.review,
            onTap: onAppeals,
          ),
      ],
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({
    required this.title,
    required this.lines,
    this.titleTone = HTextTone.primary,
  });
  final String title;
  final List<String> lines;
  final HTextTone titleTone;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(HSpace.x3),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(title, style: HTextStyle.titleSm, tone: titleTone),
        for (final l in lines)
          if (l.isNotEmpty)
            HText(l, style: HTextStyle.bodySm, tone: HTextTone.secondary),
      ],
    ),
  );
}

class _ProbationBlock extends StatelessWidget {
  const _ProbationBlock({
    required this.probation,
    required this.onLetter,
    required this.busy,
  });
  final ProbationRecord probation;
  final VoidCallback? onLetter;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final p = probation;
    final st = t.probationStatus;
    final (label, tone) = switch (p.status) {
      'active' => (st.active, HTone.danger),
      'release_rec' => (st.release_rec, HTone.info),
      'cleared' => (
        p.releasedOn == null
            ? st.cleared
            : st.clearedOn(date: isoDateLabel(p.releasedOn, 'd MMM')),
        HTone.success,
      ),
      'referred' => (st.referred, HTone.danger),
      _ => (p.statusLabel, HTone.neutral),
    };
    final period = [
      p.ground,
      if (p.weeks > 0) t.weeks(n: p.weeks),
      if (p.startsOn != null && p.endsOn != null)
        dateRangeLabel(p.startsOn!, p.endsOn!),
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitlePill(
            title: p.subject == null
                ? t.probation
                : t.probationIn(subject: p.subject!),
            pill: HStatusPill(label, tone: tone),
          ),
          HText(period, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (p.conditions.isNotEmpty) ...[
            HSpace.gap2,
            HText(t.conditions, style: HTextStyle.labelMd),
            for (final c in p.conditions)
              Padding(
                padding: const EdgeInsets.only(top: HSpace.x1),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HText('•', tone: HTextTone.secondary),
                    HSpace.hgap2,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HText(c.text),
                          if (c.category.isNotEmpty)
                            HText(
                              c.category,
                              style: HTextStyle.bodySm,
                              tone: HTextTone.tertiary,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
          if (p.exitConditions.isNotEmpty) ...[
            HSpace.gap2,
            HText(t.exitRequirements, style: HTextStyle.labelMd),
            HSpace.gap1,
            HText(p.exitConditions),
          ],
          if (onLetter != null) ...[
            HSpace.gap3,
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.outline(
                label: t.letter,
                icon: HIcons.pdf,
                size: HButtonSize.sm,
                loading: busy,
                onPressed: busy ? null : onLetter,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
