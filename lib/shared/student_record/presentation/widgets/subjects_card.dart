import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subject_rows.dart';

/// "By subject": held / present / % per subject on a flat card, a label
/// under rows at risk, one recovery line, and "What the lines mean": the SOP
/// action for the requirement, the lower line on the bar and each open flag
/// level.
class SubjectsCard extends StatelessWidget {
  /// Creates the card.
  const SubjectsCard({
    required this.standing,
    this.onOpen,
    this.wardName,
    super.key,
  });

  /// Standing block.
  final Standing standing;

  /// Opens the Attendance page from the title row (with a chevron).
  final VoidCallback? onOpen;

  /// The Ward's first name when a Guardian reads it: the recovery line is
  /// then about them, not "you".
  final String? wardName;

  /// Above this text scale the table reflows into stacked rows, so a
  /// subject's name never breaks mid-word.
  static const reflowScale = 1.35;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final hint = recoveryHint(standing);
    final lines = lineNotes(standing);
    // Older payloads have no ladder: fall back to the open flags' own text.
    final notes = [
      if (lines == null)
        for (final n in flagNotes(standing))
          t.flagNote(level: '${n.level}', action: n.action)
      else
        for (final n in lines)
          if (n.requirement)
            t.lineNoteRequirement(level: '${n.level}', action: n.action)
          else
            t.flagNote(level: '${n.level}', action: n.action),
    ];
    final stacked = MediaQuery.textScalerOf(context).scale(1) > reflowScale;
    return HCard(
      elevation: HCardElevation.flat,
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Title(label: t.bySubject, onOpen: onOpen),
          if (stacked)
            StackedSubjectRows(standing: standing)
          else
            SubjectTable(standing: standing),
          if (hint != null)
            Padding(
              padding: const EdgeInsets.all(HSpace.x3),
              child: HText(switch (hint) {
                _ when wardName != null => _wardHint(
                  hint,
                  wardName!,
                  Translations.of(context).parent.today,
                ),
                BelowRequirementHint(:final subject, :final requirement) =>
                  t.belowHint(subject: subject, requirement: '$requirement'),
                CanMissHint(:final subject, classes: 0, :final threshold) =>
                  t.canMissNone(subject: subject, threshold: '$threshold'),
                CanMissHint(:final subject, :final classes, :final threshold) =>
                  t.canMiss(
                    n: classes,
                    subject: subject,
                    threshold: '$threshold',
                  ),
              }, tone: HTextTone.secondary),
            ),
          if (notes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HSpace.x3,
                0,
                HSpace.x3,
                HSpace.x3,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(
                    lines == null ? t.flagsTitle : t.linesTitle,
                    style: HTextStyle.labelMd,
                    tone: HTextTone.secondary,
                  ),
                  for (final n in notes)
                    Padding(
                      padding: const EdgeInsets.only(top: HSpace.x1),
                      // The SOP's own wording, verbatim.
                      child: HText(
                        n,
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// "By subject", a link with a chevron when [onOpen] is given.
class _Title extends StatelessWidget {
  const _Title({required this.label, this.onOpen});
  final String label;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    Widget row(BuildContext context) => Padding(
      padding: const EdgeInsets.fromLTRB(
        HSpace.x3,
        HSpace.x3,
        HSpace.x3,
        HSpace.x2,
      ),
      child: Row(
        children: [
          Expanded(child: HText(label, style: HTextStyle.titleMd)),
          if (onOpen != null)
            const HIcon(
              HIcons.chevronRight,
              size: HIconSize.sm,
              tone: HTextTone.tertiary,
            ),
        ],
      ),
    );
    if (onOpen == null) return row(context);
    return HPressable(
      onPressed: onOpen,
      semanticsLabel: Translations.of(context).student.openAttendance,
      excludeChildSemantics: true,
      pressedScale: 1,
      builder: (context, _) => row(context),
    );
  }
}

/// The recovery line about a Ward.
String _wardHint(
  RecoveryHint hint,
  String name,
  Translations$parent$today$en t,
) => switch (hint) {
  BelowRequirementHint(:final subject, :final requirement) => t.belowHint(
    name: name,
    subject: subject,
    requirement: '$requirement',
  ),
  CanMissHint(:final subject, classes: 0, :final threshold) => t.canMissNone(
    name: name,
    subject: subject,
    threshold: '$threshold',
  ),
  CanMissHint(:final subject, :final classes, :final threshold) => t.canMiss(
    n: classes,
    name: name,
    subject: subject,
    threshold: '$threshold',
  ),
};
