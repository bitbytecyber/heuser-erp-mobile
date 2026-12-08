import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/today_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/sync/outbox_sync_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// What is waiting for the teacher: registers and marks still on the phone,
/// registers to take (a marker), marks to enter or correct, hand-ins to
/// mark, questions and meeting requests to answer. Each row opens the place
/// to act; an empty card says nothing is waiting.
class NeedsYouCard extends StatelessWidget {
  /// Creates the card.
  const NeedsYouCard({
    required this.home,
    required this.unsent,
    required this.onRegisters,
    required this.onPending,
    required this.onHomework,
    required this.onQuestions,
    this.sittings,
    this.meetingsWaiting = 0,
    this.onMarks,
    this.onPendingSheet,
    this.onMeetings,
    super.key,
  });

  /// Today.
  final TeacherHome home;

  /// Registers and marks sheets still on the phone.
  final Unsent unsent;

  /// The teacher's assessments (`null` until read).
  final MySittings? sittings;

  /// Meeting requests waiting for an answer.
  final int meetingsWaiting;

  /// Opens the first register to take.
  final VoidCallback onRegisters;

  /// Opens the first register with unsent marks.
  final VoidCallback onPending;

  /// Opens the first marks sheet not sent.
  final VoidCallback? onPendingSheet;

  /// Opens Homework.
  final VoidCallback onHomework;

  /// Opens the questions.
  final VoidCallback onQuestions;

  /// Opens Marks.
  final VoidCallback? onMarks;

  /// Opens the meeting requests.
  final VoidCallback? onMeetings;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.today;
    final c = context.h.colors;
    final registers = registersToTake(home);
    final hw = handInsToMark(home.homework);
    final open = home.questions?.open ?? 0;
    final toEnter = sittings == null ? 0 : sittingsToEnter(sittings!).length;
    final back = sittings == null ? 0 : sectionsReturned(sittings!);
    final refused = [
      for (final p in unsent.registers)
        if (p.refused != null) p.label,
      for (final p in unsent.marks)
        if (p.refused != null) p.label,
    ];
    _Row row(
      IconData icon,
      String title,
      String line,
      VoidCallback onTap, {
      bool urgent = false,
      bool info = false,
    }) => _Row(
      icon: icon,
      fill: urgent ? c.dangerSoft : (info ? c.infoSoft : c.brandSoft),
      ink: urgent ? c.danger : (info ? c.info : c.brandStrong),
      title: title,
      line: line,
      onTap: onTap,
    );
    return SectionCard(
      title: t.needsYou,
      empty: t.nothingNeeded,
      rows: [
        if (unsent.registers.isNotEmpty)
          row(
            HIcons.offline,
            t.notSent,
            refused.isEmpty
                ? t.notSentLine(
                    classes: unsent.registers.map((p) => p.label).join(', '),
                  )
                : t.refusedLine(what: refused.join(', ')),
            onPending,
            urgent: true,
          ),
        if (unsent.marks.isNotEmpty && onPendingSheet != null)
          row(
            HIcons.offline,
            t.marksNotSent,
            t.marksNotSentLine(
              sittings: unsent.marks.map((p) => p.label).join(', '),
            ),
            onPendingSheet!,
            urgent: true,
          ),
        if (registers.isNotEmpty)
          row(
            HIcons.checkCircle,
            t.registersToTake,
            t.registersToTakeLine(n: registers.length),
            onRegisters,
          ),
        if (back > 0 && onMarks != null)
          row(
            HIcons.warning,
            t.marksReturned,
            t.marksReturnedLine(n: back),
            onMarks!,
            urgent: true,
          ),
        if (toEnter > 0 && onMarks != null)
          row(
            HIcons.edit,
            t.marksToEnter,
            t.marksToEnterLine(n: toEnter),
            onMarks!,
          ),
        if (hw > 0)
          row(HIcons.studies, t.toMark, t.toMarkLine(n: hw), onHomework),
        if (open > 0)
          row(
            HIcons.help,
            t.questions,
            t.questionsLine(n: open),
            onQuestions,
            info: true,
          ),
        if (meetingsWaiting > 0 && onMeetings != null)
          row(
            HIcons.family,
            t.meetings,
            t.meetingsLine(n: meetingsWaiting),
            onMeetings!,
            info: true,
          ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.fill,
    required this.ink,
    required this.title,
    required this.line,
    required this.onTap,
  });

  final IconData icon;
  final Color fill;
  final Color ink;
  final String title;
  final String line;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => HPressable(
    onPressed: onTap,
    semanticsLabel: '$title. $line',
    excludeChildSemantics: true,
    pressedScale: 1,
    builder: (context, _) => Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(HRadius.sm),
            ),
            child: SizedBox.square(
              dimension: HSpace.x8,
              child: Center(child: HIcon(icon, color: ink)),
            ),
          ),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(title, style: HTextStyle.titleSm),
                HText(
                  line,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              ],
            ),
          ),
          const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
        ],
      ),
    ),
  );
}
