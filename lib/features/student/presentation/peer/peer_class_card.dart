import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_schedule_text.dart';

/// A class the student runs: when and where, places taken, who joined
/// (names only), the coming sessions with Cancel, and Edit / Cancel class.
class PeerClassCard extends StatelessWidget {
  /// Creates the card.
  const PeerClassCard({
    required this.row,
    required this.busyKey,
    required this.onEdit,
    required this.onCancelClass,
    required this.onCancelSession,
    super.key,
  });

  /// The class.
  final PeerClassRow row;

  /// The action in flight, if any.
  final String? busyKey;

  /// Edit title, capacity or room.
  final VoidCallback onEdit;

  /// Cancel the whole class.
  final VoidCallback onCancelClass;

  /// Cancel one session.
  final ValueChanged<PeerSessionRow> onCancelSession;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.peer;
    final rule = BorderSide(color: context.h.colors.divider);
    final roster = row.roster ?? const <RosterRow>[];
    final idle = busyKey == null && !row.cancelled;
    final sessions = sessionsInOrder(row);
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: HText(row.title, style: HTextStyle.titleMd)),
              if (row.cancelled)
                HText(
                  t.cancelled,
                  style: HTextStyle.labelSm,
                  tone: HTextTone.warning,
                ),
            ],
          ),
          HText(
            row.subject,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          HText(
            '${peerScheduleText(context, row)} · ${row.room}',
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
            tabular: true,
          ),
          if (row.cancelReason.isNotEmpty)
            HText(
              row.cancelReason,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          HSpace.gap3,
          HText(
            '${t.rosterTitle} · ${t.places(joined: '${row.joined}', capacity: '${row.capacity}')}',
            style: HTextStyle.labelMd,
          ),
          if (roster.isEmpty)
            HText(t.nobody, style: HTextStyle.bodySm, tone: HTextTone.tertiary)
          else
            for (final r in roster) HText(r.name, style: HTextStyle.bodySm),
          if (sessions.isNotEmpty) HSpace.gap2,
          for (final s in sessions)
            DecoratedBox(
              decoration: BoxDecoration(border: Border(top: rule)),
              child: s.cancelled
                  ? _CancelledSession(s)
                  : Row(
                      children: [
                        Expanded(
                          child: HText(
                            sessionLabel(s),
                            style: HTextStyle.bodySm,
                            tabular: true,
                          ),
                        ),
                        HButton.ghost(
                          label: t.cancelSession,
                          size: HButtonSize.sm,
                          loading: busyKey == 'session:${s.id}',
                          onPressed: idle ? () => onCancelSession(s) : null,
                        ),
                      ],
                    ),
            ),
          if (!row.cancelled) ...[
            HSpace.gap2,
            // Wrap: the two buttons stack at large text.
            Wrap(
              spacing: HSpace.x3,
              runSpacing: HSpace.x2,
              children: [
                HButton.outline(
                  label: t.edit,
                  size: HButtonSize.sm,
                  expand: false,
                  loading: busyKey == 'class:${row.id}',
                  onPressed: idle ? onEdit : null,
                ),
                HButton.ghost(
                  label: t.cancelClass,
                  size: HButtonSize.sm,
                  onPressed: idle ? onCancelClass : null,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// A session the tutor cancelled: struck through, with the reason
/// everyone who joined was given.
class _CancelledSession extends StatelessWidget {
  const _CancelledSession(this.session);

  final PeerSessionRow session;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.peer;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HSpace.x2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: HText(
                  sessionLabel(session),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.tertiary,
                  strike: true,
                  tabular: true,
                ),
              ),
              HSpace.hgap2,
              HText(
                t.cancelled,
                style: HTextStyle.labelSm,
                tone: HTextTone.warning,
              ),
            ],
          ),
          if (session.cancelNote.isNotEmpty)
            HText(
              t.cancelledBecause(reason: session.cancelNote),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
        ],
      ),
    );
  }
}
