import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// The teacher's Me rows: teaching work (marks, discipline, subject
/// changes, parent meetings, peer learning, exemptions; each only for an
/// account that may use it, `null` hides it), teaching (find a student, the
/// notice board) and help & account (the helpdesk while it is on, notifications, password and
/// two-step), with the portal's [more] sections after Teaching work. The
/// profile page adds appearance, the role switcher and sign out.
class TeacherMeLinks extends StatelessWidget {
  /// Creates the rows.
  const TeacherMeLinks({
    required this.onStudents,
    required this.onNotices,
    required this.onNotifications,
    required this.onSecurity,
    this.onHelpdesk,
    this.onMarks,
    this.onDiscipline,
    this.onChanges,
    this.onMeetings,
    this.onPeer,
    this.onExemptions,
    this.more = const [],
    super.key,
  });

  /// Sections the portal adds after Teaching work (counselling for a
  /// counsellor, the staff member's own HR area), built by the app layer
  /// from features the teacher feature does not know.
  final List<Widget> more;

  /// Opens Marks & quizzes.
  final VoidCallback? onMarks;

  /// Opens Discipline.
  final VoidCallback? onDiscipline;

  /// Opens Subject changes.
  final VoidCallback? onChanges;

  /// Opens Parent meetings.
  final VoidCallback? onMeetings;

  /// Opens Peer learning.
  final VoidCallback? onPeer;

  /// Opens Exemptions (an Issuer only).
  final VoidCallback? onExemptions;

  /// Opens the student search.
  final VoidCallback onStudents;

  /// Opens the notice board.
  final VoidCallback onNotices;

  /// Opens notification preferences.
  final VoidCallback onNotifications;

  /// Opens Password & security.
  final VoidCallback onSecurity;

  /// Opens the helpdesk; `null` while it is off.
  final VoidCallback? onHelpdesk;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.me;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if ([
          onMarks,
          onDiscipline,
          onChanges,
          onMeetings,
          onPeer,
          onExemptions,
        ].any((x) => x != null))
          HListSection(
            header: t.workSection,
            children: [
              if (onMarks != null)
                HListTile(icon: HIcons.edit, title: t.marksRow, onTap: onMarks),
              if (onExemptions != null)
                HListTile(
                  icon: HIcons.clock,
                  tone: HTone.warning,
                  title: t.exemptionsRow,
                  onTap: onExemptions,
                ),
              if (onMeetings != null)
                HListTile(
                  icon: HIcons.family,
                  tone: HTone.info,
                  title: t.meetingsRow,
                  onTap: onMeetings,
                ),
              if (onDiscipline != null)
                HListTile(
                  icon: HIcons.conduct,
                  tone: HTone.danger,
                  title: t.disciplineRow,
                  onTap: onDiscipline,
                ),
              if (onChanges != null)
                HListTile(
                  icon: HIcons.studies,
                  tone: HTone.neutral,
                  title: t.changesRow,
                  onTap: onChanges,
                ),
              if (onPeer != null)
                HListTile(
                  icon: HIcons.school,
                  tone: HTone.success,
                  title: t.peerRow,
                  onTap: onPeer,
                ),
            ],
          ),
        ...more,
        HListSection(
          header: t.teachingSection,
          children: [
            HListTile(
              icon: HIcons.search,
              title: t.studentsRow,
              onTap: onStudents,
            ),
            HListTile(icon: HIcons.bell, title: t.noticesRow, onTap: onNotices),
          ],
        ),
        HListSection(
          header: t.helpSection,
          children: [
            if (onHelpdesk != null)
              HListTile(
                icon: HIcons.help,
                tone: HTone.info,
                title: t.helpdeskRow,
                onTap: onHelpdesk,
              ),
            HListTile(
              icon: HIcons.bell,
              title: t.notificationsRow,
              onTap: onNotifications,
            ),
            HListTile(
              icon: HIcons.shield,
              tone: HTone.neutral,
              title: t.securityRow,
              onTap: onSecurity,
            ),
          ],
        ),
      ],
    );
  }
}
