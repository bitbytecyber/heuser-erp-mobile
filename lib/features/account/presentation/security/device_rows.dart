import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/account/data/models/account_security.dart';
import 'package:heuser_erp_mobile/features/account/domain/device_name.dart';
import 'package:heuser_erp_mobile/features/applications/presentation/widgets/application_card.dart';

/// The device as a title: "Heuser app · iPhone · iOS 26.5", "Chrome on
/// Windows", or the tool's name.
String deviceTitle(DeviceName d, Translations t) {
  final s = t.security;
  final client = d.heuserApp ? s.heuserApp : d.client;
  return switch ((client, d.platform)) {
    (final c?, final p?) when d.heuserApp => '$c · $p',
    (final c?, final p?) => s.clientOn(client: c, platform: p),
    (final c?, null) => c,
    (null, final p?) => p,
    (null, null) => s.unknownDevice,
  };
}

/// When a session was last seen, as words.
DateTime? sessionTime(double? epochSeconds) => epochSeconds == null
    ? null
    : DateTime.fromMillisecondsSinceEpoch((epochSeconds * 1000).round());

/// One signed-in device: its icon and name, "This device" or when it was
/// last active and from where, and Sign out for the others.
class DeviceRow extends StatelessWidget {
  /// Creates the row.
  const DeviceRow({
    required this.session,
    required this.busy,
    required this.onEnd,
    super.key,
  });

  /// The session.
  final SignedInSession session;

  /// Signing it out is in flight.
  final bool busy;

  /// Sign it out (the page confirms first).
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final name = deviceNameOf(session.userAgent);
    final icon = switch (name.kind) {
      DeviceKind.phone => HIcons.devicePhone,
      DeviceKind.computer => HIcons.deviceComputer,
      DeviceKind.other => HIcons.settings,
    };
    final seen = sessionTime(session.lastSeenAt ?? session.createdAt);
    final detail = [
      if (!session.isCurrent)
        t.security.lastActive(when: relativeTime(seen, t)),
      if (session.ip.isNotEmpty) session.ip,
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: HSpace.x1),
            child: HIcon(
              icon,
              tone: session.isCurrent ? HTextTone.brand : HTextTone.secondary,
            ),
          ),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(deviceTitle(name, t), style: HTextStyle.titleSm),
                if (session.isCurrent) ...[
                  HSpace.gap1,
                  HStatusPill(t.security.thisDevice, tone: HTone.brand),
                ],
                if (detail.isNotEmpty) ...[
                  HSpace.gap1,
                  HText(
                    detail,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ],
              ],
            ),
          ),
          if (!session.isCurrent) ...[
            HSpace.hgap2,
            HButton.ghost(
              label: t.security.signOutDevice,
              size: HButtonSize.sm,
              loading: busy,
              onPressed: busy ? null : onEnd,
            ),
          ],
        ],
      ),
    );
  }
}
