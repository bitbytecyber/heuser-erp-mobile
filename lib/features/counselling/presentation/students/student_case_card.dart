import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/widgets/counselling_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/widgets/tally_strip.dart';

/// What stands on a counselled student: attendance and the threshold flags
/// the rules raised, then any Counselling flag, Portal freeze and open
/// recommendation, each with its own way out ([onClearFlag], [onLift]).
class StudentCaseCard extends StatelessWidget {
  /// Creates the card.
  const StudentCaseCard({
    required this.student,
    this.onClearFlag,
    this.onLift,
    this.busy = false,
    super.key,
  });

  /// The student as it now stands.
  final CounselledStudent student;

  /// Clears the Counselling flag (`null`: may not).
  final VoidCallback? onClearFlag;

  /// Lifts the freeze (`null`: may not).
  final VoidCallback? onLift;

  /// An action is on its way.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final s = student;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(t.stdIdLine(id: s.stdId), tone: HTextTone.secondary),
        HSpace.gap3,
        TallyStrip(
          items: [
            if (s.attendance == null)
              (figure: '${s.attended}/${s.delivered}', label: t.classesAttended)
            else
              (
                figure: '${percentText(s.attendance!)}%',
                label: t.attendanceShort,
              ),
            (
              figure: '${s.thresholdFlags.length}',
              label: t.openFlags(n: s.thresholdFlags.length),
            ),
          ],
        ),
        if (s.thresholdFlags.isNotEmpty) ...[
          HSpace.gap3,
          HKeyValueGroup(
            title: t.thresholdLabel,
            children: [
              for (final f in s.thresholdFlags)
                HText(
                  t.thresholdLine(
                    level: f.level,
                    course: f.course ?? t.overall,
                    percent: percentText(f.percent),
                  ),
                  style: HTextStyle.bodySm,
                ),
            ],
          ),
        ],
        if (s.counsellingFlag case final f?) ...[
          HSpace.gap3,
          _Notice(
            tone: HTone.warning,
            icon: HIcons.warning,
            title: t.flagTitle,
            body: f.note,
            meta: t.since(date: isoDateLabel(f.since, 'd MMM y')),
            action: onClearFlag == null ? null : t.clearFlag,
            onAction: busy ? null : onClearFlag,
          ),
        ],
        if (s.freeze case final f?) ...[
          HSpace.gap3,
          _Notice(
            tone: HTone.danger,
            icon: HIcons.lock,
            title: t.freezeTitle,
            body: f.reason,
            meta: [
              t.since(date: isoDateLabel(f.since, 'd MMM y')),
              if (f.reviewOn != null)
                t.reviewOn(date: isoDateLabel(f.reviewOn, 'd MMM y')),
            ].join(' · '),
            action: onLift == null ? null : t.lift,
            onAction: busy ? null : onLift,
          ),
        ],
        if (s.recommendation case final r?) ...[
          HSpace.gap3,
          _Notice(
            tone: HTone.info,
            icon: HIcons.conduct,
            title: t.recommendationOpen(wants: t.wants[r.wants] ?? r.wants),
            body: t.recommendationWaiting,
            meta: t.since(date: isoDateLabel(r.since, 'd MMM y')),
          ),
        ],
      ],
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({
    required this.tone,
    required this.icon,
    required this.title,
    required this.body,
    required this.meta,
    this.action,
    this.onAction,
  });

  final HTone tone;
  final IconData icon;
  final String title;
  final String body;
  final String meta;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => HCard(
    elevation: HCardElevation.flat,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            HIcon(
              icon,
              tone: switch (tone) {
                HTone.danger => HTextTone.danger,
                HTone.warning => HTextTone.warning,
                _ => HTextTone.brand,
              },
            ),
            HSpace.hgap2,
            Expanded(child: HText(title, style: HTextStyle.titleSm)),
          ],
        ),
        HSpace.gap2,
        HText(body),
        HSpace.gap1,
        HText(meta, style: HTextStyle.bodySm, tone: HTextTone.tertiary),
        if (action != null) ...[
          HSpace.gap3,
          HButton.tonal(label: action!, onPressed: onAction, expand: false),
        ],
      ],
    ),
  );
}
