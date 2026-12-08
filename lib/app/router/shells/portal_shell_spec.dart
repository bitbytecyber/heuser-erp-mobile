import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/app/router/shells/portal_shell_frame.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_link.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/cubit/unread_cubit.dart';

/// One tab of a portal: its glyphs, its label, and whether it carries the
/// unread badge (the inbox).
@immutable
class PortalTab {
  /// Creates a tab.
  const PortalTab({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.unreadBadge = false,
  });

  /// Outline glyph.
  final IconData icon;

  /// Filled glyph when selected (defaults to [icon]).
  final IconData? activeIcon;

  /// The label, from the strings.
  final String Function(Translations t) label;

  /// Shows the unread count.
  final bool unreadBadge;
}

/// A portal as data (ADR 0001): its tabs in branch order. The router's
/// `StatefulShellRoute` supplies the branches; [PortalShell] draws the
/// frame. A new portal is a new spec, not a special case in the router.
@immutable
class PortalShellSpec {
  /// Creates a spec.
  const PortalShellSpec({required this.tabs});

  /// One per branch, in order.
  final List<PortalTab> tabs;

  /// Applicant: Applications, Notifications, Profile.
  static final applicant = PortalShellSpec(
    tabs: [
      PortalTab(
        icon: HIcons.home,
        activeIcon: HIcons.homeFill,
        label: (t) => t.shell.applications,
      ),
      PortalTab(
        icon: HIcons.bell,
        activeIcon: HIcons.bellFill,
        label: (t) => t.shell.notifications,
        unreadBadge: true,
      ),
      PortalTab(
        icon: HIcons.person,
        activeIcon: HIcons.personFill,
        label: (t) => t.shell.profile,
      ),
    ],
  );

  /// Student: Today, Timetable, Results, Inbox, Me.
  static final student = PortalShellSpec(
    tabs: [
      PortalTab(
        icon: HIcons.home,
        activeIcon: HIcons.homeFill,
        label: (t) => t.shell.today,
      ),
      PortalTab(icon: HIcons.calendar, label: (t) => t.shell.timetable),
      PortalTab(icon: HIcons.review, label: (t) => t.shell.results),
      PortalTab(
        icon: HIcons.bell,
        activeIcon: HIcons.bellFill,
        label: (t) => t.shell.inbox,
        unreadBadge: true,
      ),
      PortalTab(
        icon: HIcons.person,
        activeIcon: HIcons.personFill,
        label: (t) => t.shell.me,
      ),
    ],
  );

  /// Parent: Today, Attendance, Results, Inbox, Me (per Ward except Inbox).
  static final parent = PortalShellSpec(
    tabs: [
      PortalTab(
        icon: HIcons.home,
        activeIcon: HIcons.homeFill,
        label: (t) => t.shell.today,
      ),
      PortalTab(icon: HIcons.calendar, label: (t) => t.shell.attendance),
      PortalTab(icon: HIcons.review, label: (t) => t.shell.results),
      PortalTab(
        icon: HIcons.bell,
        activeIcon: HIcons.bellFill,
        label: (t) => t.shell.inbox,
        unreadBadge: true,
      ),
      PortalTab(
        icon: HIcons.person,
        activeIcon: HIcons.personFill,
        label: (t) => t.shell.me,
      ),
    ],
  );

  /// Teacher: Today, Classes, Homework, Inbox, Me. Today is the daily loop
  /// (now / next, registers to take, what needs marking); Classes the week;
  /// Homework setting, marking and the questions about it, which teachers
  /// work through between classes; the inbox; Me for students, the notice
  /// board and the account.
  static final teacher = PortalShellSpec(
    tabs: [
      PortalTab(
        icon: HIcons.home,
        activeIcon: HIcons.homeFill,
        label: (t) => t.shell.today,
      ),
      PortalTab(icon: HIcons.calendar, label: (t) => t.shell.classes),
      PortalTab(icon: HIcons.studies, label: (t) => t.shell.homework),
      PortalTab(
        icon: HIcons.bell,
        activeIcon: HIcons.bellFill,
        label: (t) => t.shell.inbox,
        unreadBadge: true,
      ),
      PortalTab(
        icon: HIcons.person,
        activeIcon: HIcons.personFill,
        label: (t) => t.shell.me,
      ),
    ],
  );

  /// Staff: Today, Approvals, Find, Inbox, Me. Office work on the go: the
  /// day's numbers and the live board (Today), the one list of decisions
  /// waiting on the person (Approvals), a student looked up at the desk
  /// (Find), the inbox (push links land there, as in every portal) and Me
  /// for the staff member's own HR area and the account.
  static final staff = PortalShellSpec(
    tabs: [
      PortalTab(
        icon: HIcons.home,
        activeIcon: HIcons.homeFill,
        label: (t) => t.shell.today,
      ),
      PortalTab(icon: HIcons.review, label: (t) => t.shell.approvals),
      PortalTab(icon: HIcons.search, label: (t) => t.shell.find),
      PortalTab(
        icon: HIcons.bell,
        activeIcon: HIcons.bellFill,
        label: (t) => t.shell.inbox,
        unreadBadge: true,
      ),
      PortalTab(
        icon: HIcons.person,
        activeIcon: HIcons.personFill,
        label: (t) => t.shell.me,
      ),
    ],
  );
}

/// The frame for any [PortalShellSpec]: the tabs over the branch navigator.
class PortalShell extends StatelessWidget {
  /// Creates the shell.
  const PortalShell({
    required this.spec,
    required this.navigationShell,
    required this.onOpenLink,
    super.key,
  });

  /// The portal.
  final PortalShellSpec spec;

  /// go_router's branch navigator.
  final StatefulNavigationShell navigationShell;

  /// Opens a live push's destination.
  final ValueChanged<AppLink> onOpenLink;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final unread = context.select<UnreadCubit, int>((c) => c.state.count);
    return PortalShellFrame(
      navigationShell: navigationShell,
      onOpenLink: onOpenLink,
      items: [
        for (final tab in spec.tabs)
          HNavItem(
            icon: tab.icon,
            activeIcon: tab.activeIcon,
            label: tab.label(t),
            badgeCount: tab.unreadBadge ? unread : 0,
          ),
      ],
    );
  }
}
