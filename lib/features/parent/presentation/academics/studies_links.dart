import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/link_card.dart';

/// Under Results: the rest of the Ward's studies, one level down.
class StudiesLinks extends StatelessWidget {
  /// Creates the section.
  const StudiesLinks({
    required this.onHomework,
    required this.onExams,
    required this.onAppeals,
    required this.onChanges,
    required this.onMeetings,
    super.key,
  });

  /// Opens Homework.
  final VoidCallback onHomework;

  /// Opens the exam timetable.
  final VoidCallback onExams;

  /// Opens Appeals.
  final VoidCallback onAppeals;

  /// Opens Subject changes.
  final VoidCallback onChanges;

  /// Opens Meetings.
  final VoidCallback onMeetings;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    return LinkCard(
      title: t.studiesSection,
      tiles: [
        HListTile(
          icon: HIcons.studies,
          title: t.homeworkRow,
          onTap: onHomework,
        ),
        HListTile(icon: HIcons.calendar, title: t.examsRow, onTap: onExams),
        HListTile(
          icon: HIcons.conduct,
          tone: HTone.neutral,
          title: t.appealsRow,
          onTap: onAppeals,
        ),
        HListTile(
          icon: HIcons.edit,
          tone: HTone.neutral,
          title: t.changesRow,
          onTap: onChanges,
        ),
        HListTile(
          icon: HIcons.family,
          tone: HTone.info,
          title: t.meetingsRow,
          onTap: onMeetings,
        ),
      ],
    );
  }
}
