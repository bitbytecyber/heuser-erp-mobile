import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subject_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subjects_card.dart';

/// "Your subjects" on the Attendance page: one row per subject with its
/// ladder label, "69 of 82 · attend the next 5" and the %, each opening the
/// subject. Rows reflow freely at large text (no columns to keep).
class SubjectList extends StatelessWidget {
  /// Creates the card.
  const SubjectList({
    required this.standing,
    required this.onOpen,
    this.title,
    super.key,
  });

  /// The heading; "Your subjects" by default.
  final String? title;

  /// Standing block.
  final Standing standing;

  /// Opens a subject.
  final ValueChanged<AttendanceFigures> onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final rule = BorderSide(color: context.h.colors.divider);
    return HCard(
      elevation: HCardElevation.flat,
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HSpace.x3,
              HSpace.x3,
              HSpace.x3,
              HSpace.x2,
            ),
            child: HText(title ?? t.subjectsTitle, style: HTextStyle.titleMd),
          ),
          for (final s in standing.subjects)
            DecoratedBox(
              decoration: BoxDecoration(border: Border(top: rule)),
              child: _Row(s, requirement: standing.requirement, onOpen: onOpen),
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.s, {required this.requirement, required this.onOpen});
  final AttendanceFigures s;
  final int requirement;
  final ValueChanged<AttendanceFigures> onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.attendance;
    final c = context.h.colors;
    final recover = s.belowRequirement
        ? classesToRecover(
            attended: s.attended,
            delivered: s.delivered,
            requirement: requirement,
            remaining: s.remaining,
          )
        : null;
    final detail =
        [
              t.attendedOf(
                attended: '${s.attended}',
                delivered: '${s.delivered}',
              ),
              if (recover != null)
                t.rowRecover(n: '$recover')
              else if (!s.belowRequirement && s.canMiss != null)
                t.rowCanMiss(n: '${s.canMiss}'),
            ]
            // Each phrase holds together; lines break between them.
            .map((p) => p.replaceAll(' ', '\u00a0'))
            .join(' · ');
    final pct = s.percent;
    // At large text the figures move up beside the name and the detail
    // takes the full width, so its phrases never break mid-way.
    final stacked =
        MediaQuery.textScalerOf(context).scale(1) > SubjectsCard.reflowScale;
    final detailText = HText(
      detail,
      style: HTextStyle.bodySm,
      tone: HTextTone.secondary,
      tabular: true,
    );
    final trailing = [
      HSpace.hgap3,
      SubjectPercent(s),
      HSpace.hgap1,
      const HIcon(
        HIcons.chevronRight,
        size: HIconSize.sm,
        tone: HTextTone.tertiary,
      ),
    ];
    return HPressable(
      onPressed: s.course == null ? null : () => onOpen(s),
      pressedScale: 1,
      semanticsLabel: pct == null
          ? t.openSubjectPending(subject: s.name)
          : t.openSubject(subject: s.name, percent: percentLabel(pct)),
      excludeChildSemantics: true,
      builder: (context, state) => DecoratedBox(
        decoration: BoxDecoration(color: state.pressed ? c.surfaceAlt : null),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.x3,
            HSpace.x3,
            HSpace.x2,
            HSpace.x3,
          ),
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: SubjectName(s, requirement: requirement),
                        ),
                        ...trailing,
                      ],
                    ),
                    HSpace.gap1,
                    detailText,
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SubjectName(s, requirement: requirement),
                          HSpace.gap1,
                          detailText,
                        ],
                      ),
                    ),
                    ...trailing,
                  ],
                ),
        ),
      ),
    );
  }
}
