import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';

/// The role switcher: for an account holding more than one portal (a parent
/// who is also staff, an applicant who gained the Parent role), the portal
/// on screen with the others one tap away. Renders nothing for a single
/// portal. Switching re-routes the whole app (the router's redirect sends
/// the person to the new portal's home) and is remembered.
class PortalSwitch extends StatelessWidget {
  /// Creates the switch.
  const PortalSwitch({super.key});

  /// The portal's name.
  static String labelOf(Portal p, Translations t) => switch (p) {
    Portal.apply => t.shell.portal.apply,
    Portal.student => t.shell.portal.student,
    Portal.parent => t.shell.portal.parent,
    Portal.teacher => t.shell.portal.teacher,
    Portal.staff => t.shell.portal.staff,
    Portal.none => t.shell.portal.none,
  };

  Future<void> _choose(
    BuildContext context,
    List<Portal> portals,
    Portal current,
  ) async {
    final t = Translations.of(context);
    final auth = context.read<AuthBloc>();
    final next = await HActionSheet.show<Portal>(
      context,
      title: t.shell.portal.switchTitle,
      message: t.shell.portal.switchMessage,
      cancelLabel: t.common.cancel,
      actions: [
        for (final p in portals)
          HSheetAction(
            label: labelOf(p, t),
            value: p,
            icon: p == current ? HIcons.check : null,
          ),
      ],
    );
    if (next != null && next != current) {
      unawaited(HHaptics.selection());
      auth.add(AuthEvent.portalSwitched(next));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final (portals, current) = context.select<AuthBloc, (List<Portal>, Portal)>(
      (b) => switch (b.state) {
        AuthAuthenticated(:final abilities, :final portal) => (
          abilities.portals,
          portal,
        ),
        _ => (const <Portal>[], Portal.none),
      },
    );
    if (portals.length < 2) return const SizedBox.shrink();
    final others = [
      for (final p in portals)
        if (p != current) labelOf(p, t),
    ];
    return Align(
      alignment: Alignment.centerLeft,
      child: HContextSwitch(
        title: labelOf(current, t),
        caption: t.shell.portal.alsoHave(portals: others.join(', ')),
        semanticsHint: t.shell.portal.switchHint,
        onPressed: () => unawaited(_choose(context, portals, current)),
      ),
    );
  }
}
