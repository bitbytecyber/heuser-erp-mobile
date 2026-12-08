import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// Who a session's private note is shared with (departments and people),
/// stopping a share, and sharing it further ([onShare], `null` while there
/// is no private note or the viewer does not own it).
class ShareRows extends StatelessWidget {
  /// Creates the rows.
  const ShareRows({required this.session, this.onShare, super.key});

  /// The session.
  final CounsellingSession session;

  /// Opens "Share the private note".
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final active = [
      for (final x in session.shares)
        if (x.active) x,
    ];
    return HKeyValueGroup(
      title: t.sharedWith,
      children: [
        HText(
          t.shareExplainer,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
        if (active.isEmpty) HText(t.notShared, tone: HTextTone.tertiary),
        for (final x in active)
          Row(
            children: [
              HIcon(
                x.kind == 'department' ? HIcons.school : HIcons.person,
                tone: HTextTone.secondary,
              ),
              HSpace.hgap2,
              Expanded(child: HText(x.target)),
              if (session.can.share)
                HButton.ghost(
                  label: t.unshare,
                  onPressed: () => unawaited(_unshare(context, x)),
                ),
            ],
          ),
        if (onShare != null)
          CappedText(
            child: HButton.tonal(
              label: t.share,
              icon: HIcons.share,
              onPressed: onShare,
            ),
          ),
      ],
    );
  }

  Future<void> _unshare(BuildContext context, NoteShareRow x) async {
    final t = Translations.of(context).counselling;
    final actions = context.read<SessionActions>();
    final yes = await HDialog.confirm(
      context,
      title: t.unshareTitle(target: x.target),
      message: t.unshareMessage,
      confirmLabel: t.unshare,
      cancelLabel: Translations.of(context).common.cancel,
    );
    if (yes) await actions.unshare(session.id, x.id);
  }
}
