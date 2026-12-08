import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// The counselling rows a portal's Me shows to a member of staff holding
/// the counsellor role (`counselling.view`); the portal's route decides
/// that and passes the openers in. Never shown to anyone else.
class CounsellingMeLinks extends StatelessWidget {
  /// Creates the rows.
  const CounsellingMeLinks({
    required this.onStudents,
    required this.onSessions,
    super.key,
  });

  /// Opens my students.
  final VoidCallback onStudents;

  /// Opens my sessions.
  final VoidCallback onSessions;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    return HListSection(
      header: t.meSection,
      children: [
        HListTile(
          icon: HIcons.family,
          tone: HTone.info,
          title: t.title,
          onTap: onStudents,
        ),
        HListTile(
          icon: HIcons.calendar,
          title: t.mySessions,
          onTap: onSessions,
        ),
      ],
    );
  }
}
