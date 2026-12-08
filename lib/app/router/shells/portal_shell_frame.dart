import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/connectivity/connectivity_banner.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_link.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/widgets/live_notifications.dart';

/// The frame every portal shell shares: live-push toasts, the offline
/// banner, the "showing cached details" strip when the session came from the
/// snapshot, the branch navigator and the tab bar. A portal supplies only its
/// [items] (in branch order) and where a push link opens.
class PortalShellFrame extends StatelessWidget {
  /// Creates the frame.
  const PortalShellFrame({
    required this.navigationShell,
    required this.items,
    required this.onOpenLink,
    super.key,
  });

  /// go_router's branch navigator.
  final StatefulNavigationShell navigationShell;

  /// One tab per branch.
  final List<HNavItem> items;

  /// Opens a live push's destination.
  final ValueChanged<AppLink> onOpenLink;

  /// The largest text scale the tab labels follow.
  static const maxTabLabelScale = 1.3;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final fromSnapshot = context.select<AuthBloc, bool>(
      (b) => switch (b.state) {
        AuthAuthenticated(:final fromSnapshot) => fromSnapshot,
        _ => false,
      },
    );
    return LiveNotifications(
      onOpenLink: onOpenLink,
      openLabel: t.notifications.open,
      child: HScaffold(
        safeAreaBody: false,
        // Tab content scrolls under the translucent, blurred tab bar.
        extendBodyBehindNav: true,
        body: Column(
          children: [
            const ConnectivityBanner(),
            if (fromSnapshot) _SnapshotStrip(label: t.profile.offlineSnapshot),
            Expanded(child: navigationShell),
          ],
        ),
        // Tab labels grow with the text size only so far (five labels
        // truncate past 1.3); above that, long-press shows the full label
        // (the large content viewer). Each tab keeps its full label for
        // VoiceOver / TalkBack.
        bottomNav: HNavBar(
          items: items,
          index: navigationShell.currentIndex,
          onChanged: navigationShell.goBranch,
          // Re-tapping the current tab pops it back to its root (iOS).
          onReselect: (i) => navigationShell.goBranch(i, initialLocation: true),
          maxLabelScale: maxTabLabelScale,
        ),
      ),
    );
  }
}

class _SnapshotStrip extends StatelessWidget {
  const _SnapshotStrip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.h.colors.infoSoft,
    child: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HSpace.x4,
          vertical: HSpace.x2,
        ),
        child: Row(
          children: [
            const HIcon(HIcons.info, size: HIconSize.sm, tone: HTextTone.info),
            HSpace.hgap2,
            Expanded(
              child: HText(
                label,
                style: HTextStyle.bodySm,
                tone: HTextTone.info,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
