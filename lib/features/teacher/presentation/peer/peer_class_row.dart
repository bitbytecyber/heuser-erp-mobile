import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/peer_overview.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_actions.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// A peer class: what, the tutor, when and where, how full, the next
/// meeting; "Tutor didn't come" once today's meeting has started, and
/// Cancel for one the teacher may cancel.
class PeerClassRow extends StatelessWidget {
  /// Creates the row.
  const PeerClassRow({
    required this.peerClass,
    required this.busy,
    this.clock = DateTime.now,
    super.key,
  });

  /// The class.
  final PeerClass peerClass;

  /// An action is on its way.
  final bool busy;

  /// The clock.
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.peer;
    final k = peerClass;
    final actions = context.read<PeerActions>();
    final time =
        '${hhmm(minutesOf(k.startsAt) ?? 0)}–${hhmm(minutesOf(k.endsAt) ?? 0)}';
    final when = '${t.weekday['${k.weekday}'] ?? ''} $time';
    final now = clock();
    final minute = now.hour * 60 + now.minute;
    final started = [
      for (final s in k.today)
        if (!s.cancelled && !s.noShow && (minutesOf(s.startsAt) ?? 0) <= minute)
          s,
    ].firstOrNull;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(k.title, style: HTextStyle.titleSm),
          HText(
            t.classLine(subject: k.subject, tutor: k.tutor, when: when),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          HText(
            [
              ?k.room,
              t.joined(joined: k.joined, capacity: k.capacity),
              if (k.next case final n?)
                t.next(when: isoDateLabel(n.date, 'EEE d MMM')),
            ].join(' · '),
            style: HTextStyle.bodySm,
            tone: HTextTone.tertiary,
          ),
          if (started != null || k.canCancel) ...[
            HSpace.gap2,
            CappedText(
              child: Wrap(
                spacing: HSpace.x2,
                runSpacing: HSpace.x2,
                children: [
                  if (started != null)
                    HButton.outline(
                      label: t.noShow,
                      size: HButtonSize.sm,
                      expand: false,
                      onPressed: busy
                          ? null
                          : () => unawaited(actions.noShow(started.id)),
                    ),
                  if (k.canCancel)
                    HButton.outline(
                      label: t.cancelClass,
                      size: HButtonSize.sm,
                      expand: false,
                      onPressed: busy
                          ? null
                          : () => unawaited(_cancel(context)),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _cancel(BuildContext context) async {
    final t = Translations.of(context).teacher.peer;
    final actions = context.read<PeerActions>();
    final reason = await TextPromptSheet.show(
      context,
      title: t.cancelTitle,
      label: t.cancelLabel,
      send: t.cancelClass,
      requiredMessage: t.reasonRequired,
    );
    if (reason != null) await actions.cancelClass(peerClass.id, reason);
  }
}
