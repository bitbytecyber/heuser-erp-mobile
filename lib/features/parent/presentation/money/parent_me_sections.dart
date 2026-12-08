import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_switch.dart';

/// The top of the parent's Me: the child on screen, with the switcher.
class ParentMeHeader extends StatelessWidget {
  /// Creates the header.
  const ParentMeHeader({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(horizontal: HSpace.gutter),
    child: Align(alignment: Alignment.centerLeft, child: WardSwitch()),
  );
}

/// The Me rows: the Ward's own (Career Readiness, challans), the household
/// fees (while finance is switched on), the college (notice board, gallery
/// while on, contact) and help & account.
class ParentMeLinks extends StatelessWidget {
  /// Creates the rows.
  const ParentMeLinks({
    required this.ward,
    required this.onAbout,
    required this.onCrp,
    required this.onChallans,
    required this.onNotices,
    required this.onContact,
    required this.onNotifications,
    required this.onSecurity,
    this.onFees,
    this.onGallery,
    this.onHelpdesk,
    super.key,
  });

  /// The Ward on screen.
  final Ward ward;

  /// Opens About the Ward.
  final VoidCallback onAbout;

  /// Opens Career Readiness.
  final VoidCallback onCrp;

  /// Opens the printed challans.
  final VoidCallback onChallans;

  /// Opens Fees; `null` while finance is off.
  final VoidCallback? onFees;

  /// Opens the notice board.
  final VoidCallback onNotices;

  /// Opens the gallery; `null` while it is off.
  final VoidCallback? onGallery;

  /// Opens Contact the college.
  final VoidCallback onContact;

  /// Opens the helpdesk; `null` while it is off.
  final VoidCallback? onHelpdesk;

  /// Opens notification preferences.
  final VoidCallback onNotifications;

  /// Opens Password & security.
  final VoidCallback onSecurity;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.me;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HListSection(
          header: t.wardSection(name: ward.firstName),
          children: [
            HListTile(
              icon: HIcons.person,
              title: t.about(name: ward.firstName),
              onTap: onAbout,
            ),
            HListTile(icon: HIcons.offer, title: t.crpRow, onTap: onCrp),
            HListTile(
              icon: HIcons.file,
              tone: HTone.neutral,
              title: t.challansRow,
              onTap: onChallans,
            ),
          ],
        ),
        if (onFees != null)
          HListSection(
            header: t.moneySection,
            children: [
              HListTile(
                icon: HIcons.payment,
                title: t.feesRow,
                subtitle: t.feesHint,
                onTap: onFees,
              ),
            ],
          ),
        HListSection(
          header: t.collegeSection,
          children: [
            HListTile(icon: HIcons.bell, title: t.noticesRow, onTap: onNotices),
            if (onGallery != null)
              HListTile(
                icon: HIcons.gallery,
                tone: HTone.info,
                title: t.galleryRow,
                onTap: onGallery,
              ),
            HListTile(
              icon: HIcons.mail,
              tone: HTone.neutral,
              title: t.contactRow,
              onTap: onContact,
            ),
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
