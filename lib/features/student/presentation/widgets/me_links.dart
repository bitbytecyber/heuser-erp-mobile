import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// The Me tab's Leave and Counselling rows.
class MeLinks extends StatelessWidget {
  /// Creates the section.
  const MeLinks({
    required this.onLeave,
    required this.onCounselling,
    super.key,
  });

  /// Opens Leave.
  final VoidCallback onLeave;

  /// Opens Counselling.
  final VoidCallback onCounselling;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    return HListSection(
      children: [
        HListTile(icon: HIcons.calendar, title: t.leave.row, onTap: onLeave),
        HListTile(
          icon: HIcons.family,
          tone: HTone.info,
          title: t.counselling.row,
          onTap: onCounselling,
        ),
      ],
    );
  }
}

/// The Me tab's "Studies" rows: Homework and Guided Study.
class StudyLinks extends StatelessWidget {
  /// Creates the section.
  const StudyLinks({
    required this.onHomework,
    required this.onGuidedStudy,
    super.key,
  });

  /// Opens Homework.
  final VoidCallback onHomework;

  /// Opens Guided Study.
  final VoidCallback onGuidedStudy;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    return HListSection(
      header: t.studies,
      children: [
        HListTile(
          icon: HIcons.studies,
          title: t.homework.row,
          onTap: onHomework,
        ),
        HListTile(
          icon: HIcons.school,
          tone: HTone.info,
          title: t.guided.row,
          onTap: onGuidedStudy,
        ),
      ],
    );
  }
}

/// The Me tab's "Beyond class" rows: Career Readiness and Peer Learning.
class BeyondClassLinks extends StatelessWidget {
  /// Creates the section.
  const BeyondClassLinks({
    required this.onCrp,
    required this.onPeer,
    super.key,
  });

  /// Opens Career Readiness.
  final VoidCallback onCrp;

  /// Opens Peer Learning.
  final VoidCallback onPeer;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    return HListSection(
      header: t.beyondClass,
      children: [
        HListTile(icon: HIcons.offer, title: t.crp.row, onTap: onCrp),
        HListTile(
          icon: HIcons.studies,
          tone: HTone.info,
          title: t.peer.row,
          onTap: onPeer,
        ),
      ],
    );
  }
}

/// The Me tab's "Help & account" rows: Helpdesk (only while the college
/// has it switched on), Notifications and Security.
class HelpAccountLinks extends StatelessWidget {
  /// Creates the section.
  const HelpAccountLinks({
    required this.showHelpdesk,
    required this.onHelpdesk,
    required this.onNotifications,
    required this.onSecurity,
    super.key,
  });

  /// The `support` switch is on.
  final bool showHelpdesk;

  /// Opens Helpdesk.
  final VoidCallback onHelpdesk;

  /// Opens notification preferences.
  final VoidCallback onNotifications;

  /// Opens Security.
  final VoidCallback onSecurity;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return HListSection(
      header: t.student.helpAccount,
      children: [
        if (showHelpdesk)
          HListTile(
            icon: HIcons.help,
            tone: HTone.info,
            title: t.helpdesk.title,
            onTap: onHelpdesk,
          ),
        HListTile(
          icon: HIcons.bell,
          title: t.notifications.prefs.row,
          onTap: onNotifications,
        ),
        HListTile(
          icon: HIcons.shield,
          tone: HTone.neutral,
          title: t.security.title,
          onTap: onSecurity,
        ),
      ],
    );
  }
}
