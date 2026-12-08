import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';

/// The subject table at regular text sizes: Subject · Held · Present · %.
class SubjectTable extends StatelessWidget {
  /// Creates the table.
  const SubjectTable({required this.standing, super.key});

  /// Standing block.
  final Standing standing;

  static const _cell = EdgeInsets.symmetric(
    horizontal: HSpace.x3,
    vertical: HSpace.x2,
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final rule = BorderSide(color: context.h.colors.divider);
    Widget head(String s, {bool end = true}) => Padding(
      padding: _cell,
      child: HText(
        s,
        style: HTextStyle.labelSm,
        tone: HTextTone.secondary,
        align: end ? TextAlign.right : TextAlign.left,
      ),
    );
    Widget figure(String v) => Padding(
      padding: _cell,
      child: HText(
        v,
        style: HTextStyle.figure,
        align: TextAlign.right,
        tabular: true,
      ),
    );
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(),
        1: IntrinsicColumnWidth(),
        2: IntrinsicColumnWidth(),
        3: IntrinsicColumnWidth(),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          decoration: BoxDecoration(
            border: Border(top: rule, bottom: rule),
          ),
          children: [
            head(t.colSubject, end: false),
            head(t.colHeld),
            head(t.colPresent),
            head(t.colPercent),
          ],
        ),
        for (final s in standing.subjects)
          TableRow(
            decoration: BoxDecoration(border: Border(bottom: rule)),
            children: [
              Padding(
                padding: _cell,
                child: SubjectName(s, requirement: standing.requirement),
              ),
              figure('${s.delivered}'),
              figure('${s.attended}'),
              Padding(
                padding: _cell,
                child: SubjectPercent(s, align: TextAlign.right),
              ),
            ],
          ),
      ],
    );
  }
}

/// The same rows at large text sizes: the name on its own line, then
/// "85 held · 78 present" and the %.
class StackedSubjectRows extends StatelessWidget {
  /// Creates the rows.
  const StackedSubjectRows({required this.standing, super.key});

  /// Standing block.
  final Standing standing;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final rule = BorderSide(color: context.h.colors.divider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final s in standing.subjects)
          DecoratedBox(
            decoration: BoxDecoration(border: Border(top: rule)),
            child: Padding(
              padding: const EdgeInsets.all(HSpace.x3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SubjectName(s, requirement: standing.requirement),
                  HSpace.gap1,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: HText(
                          t.heldPresent(
                            held: '${s.delivered}',
                            present: '${s.attended}',
                          ),
                          tone: HTextTone.secondary,
                          tabular: true,
                        ),
                      ),
                      HSpace.hgap3,
                      SubjectPercent(s),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// A subject's name, its "Below 85%" / "Flag · 90%" label on the line
/// under it, and "counts after N more classes" for one not counting yet.
class SubjectName extends StatelessWidget {
  /// Creates the cell.
  const SubjectName(this.s, {required this.requirement, super.key});

  /// The subject.
  final AttendanceFigures s;

  /// The requirement %.
  final int requirement;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final flag = lowestOpenFlagLevel(s);
    // A current fact ("Below 85%") and/or an open flag with its trigger
    // level ("Flag · 90%"): an open flag means the subject dipped under
    // that line and the flag has not been lifted, not that it is under now.
    final labels = [
      if (s.belowRequirement) t.belowLine(requirement: '$requirement'),
      if (flag != null) t.flagOpen(level: '$flag'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(s.name, style: HTextStyle.titleSm),
        // Always on its own line, so every labelled row has the same shape.
        if (labels.isNotEmpty)
          HText(
            labels.join('  ·  '),
            style: HTextStyle.labelSm,
            tone: HTextTone.warning,
          ),
        if (s.pending)
          HText(
            t.countsAfter(n: s.activatesIn!),
            style: HTextStyle.bodySm,
            tone: HTextTone.tertiary,
          ),
      ],
    );
  }
}

/// The %: warning tone when below the requirement, a dash while pending.
class SubjectPercent extends StatelessWidget {
  /// Creates the figure.
  const SubjectPercent(this.s, {this.align, super.key});

  /// The subject.
  final AttendanceFigures s;

  /// Alignment.
  final TextAlign? align;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final pct = s.percent;
    return HText(
      pct == null ? t.noFigure : percentLabel(pct),
      style: HTextStyle.figure,
      tone: s.belowRequirement
          ? HTextTone.warning
          : pct == null
          ? HTextTone.tertiary
          : HTextTone.primary,
      weight: FontWeight.w700,
      align: align,
      tabular: true,
    );
  }
}
