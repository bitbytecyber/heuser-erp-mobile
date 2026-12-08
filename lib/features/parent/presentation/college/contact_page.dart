import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/link_card.dart';
import 'package:url_launcher/url_launcher.dart';

/// Contact the college (the web's "Contact the college"): every request
/// goes to the Office of the Head of Academics by email; leave, meetings,
/// fees and app help each have their own place, linked here. Parents do not
/// message teachers.
class ContactPage extends StatelessWidget {
  /// Creates the page.
  const ContactPage({
    required this.wardName,
    required this.onLeave,
    required this.onMeetings,
    required this.onFees,
    this.onHelpdesk,
    super.key,
  });

  /// The Ward on screen (first name).
  final String wardName;

  /// Opens Leave & absences.
  final VoidCallback onLeave;

  /// Opens Meetings.
  final VoidCallback onMeetings;

  /// Opens Fees.
  final VoidCallback onFees;

  /// Opens the helpdesk (only while the college has it switched on).
  final VoidCallback? onHelpdesk;

  Future<void> _email(String address) => launchUrl(
    Uri(scheme: 'mailto', path: address),
    mode: LaunchMode.externalApplication,
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent;
    final c = t.college;
    final email = t.academicsEmail;
    return HLargeTitleScaffold(
      title: c.contactTitle,
      children: [
        HCard(
          elevation: HCardElevation.flat,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HText(c.contactLead(name: wardName)),
              HSpace.gap4,
              HButton.filled(
                label: c.contactEmail,
                icon: HIcons.mail,
                onPressed: () => unawaited(_email(email)),
              ),
              HSpace.gap2,
              HText(
                email,
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
                align: TextAlign.center,
              ),
            ],
          ),
        ),
        HSpace.gap4,
        LinkCard(
          tiles: [
            HListTile(
              icon: HIcons.calendar,
              title: c.contactLeave,
              subtitle: c.contactLeaveHint,
              onTap: onLeave,
            ),
            HListTile(
              icon: HIcons.family,
              title: c.contactMeetings,
              subtitle: c.contactMeetingsHint,
              onTap: onMeetings,
            ),
            HListTile(
              icon: HIcons.payment,
              title: c.contactFees,
              subtitle: c.contactFeesHint,
              onTap: onFees,
            ),
            if (onHelpdesk != null)
              HListTile(
                icon: HIcons.help,
                tone: HTone.info,
                title: c.contactHelp,
                subtitle: c.contactHelpHint,
                onTap: onHelpdesk,
              ),
          ],
        ),
        HSpace.gap3,
        HText(
          c.contactTeachers,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
      ],
    );
  }
}
