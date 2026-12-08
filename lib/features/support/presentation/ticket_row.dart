import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';
import 'package:intl/intl.dart';

/// `2026-11-20T11:40:00Z` → `20 Nov 2026`, or `null`.
String? ticketDate(String? iso) {
  final d = iso == null ? null : DateTime.tryParse(iso);
  return d == null ? null : DateFormat('d MMM yyyy').format(d.toLocal());
}

/// The status pill: done tickets in the success tone, others neutral.
class TicketStatusPill extends StatelessWidget {
  /// Creates the pill.
  const TicketStatusPill(this.ticket, {super.key});

  /// The ticket.
  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    final label = ticketStatusLabel(ticket);
    if (label == null) return const SizedBox.shrink();
    final done = isTicketDone(ticket);
    return HStatusPill(
      label,
      tone: done ? HTone.success : HTone.neutral,
      icon: done ? HIcons.check : null,
    );
  }
}

/// One ticket in the list: its subject, reference and when it was raised,
/// and the status.
class TicketRow extends StatelessWidget {
  /// Creates the row.
  const TicketRow({required this.ticket, required this.onOpen, super.key});

  /// The ticket.
  final Ticket ticket;

  /// Opens the thread.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).helpdesk;
    final opened = ticketDate(ticket.openedAt);
    return HPressable(
      onPressed: onOpen,
      pressedScale: 1,
      semanticsLabel: ticket.subject,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(
                    ticket.subject.isEmpty ? t.noSubject : ticket.subject,
                    style: HTextStyle.titleSm,
                  ),
                  HSpace.gap1,
                  HText(
                    [t.reference(id: ticket.id), ?opened].join(' · '),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                    tabular: true,
                  ),
                ],
              ),
            ),
            HSpace.hgap2,
            TicketStatusPill(ticket),
            HSpace.hgap1,
            const HIcon(
              HIcons.chevronRight,
              size: HIconSize.sm,
              tone: HTextTone.tertiary,
            ),
          ],
        ),
      ),
    );
  }
}
