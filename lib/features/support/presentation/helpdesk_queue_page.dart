import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_failure.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_row.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// The Helpdesk queue for the Admin group, as the web's "All tickets":
/// every ticket (the newest 200), open ones first, searched by subject,
/// requester or reference on the phone. Read only: replies, status and
/// assignment are made in the Helpdesk itself (Frappe), which the college
/// system does not write to. Reads `ReadCubit<MyTickets>`.
class HelpdeskQueuePage extends StatefulWidget {
  /// Creates the page.
  const HelpdeskQueuePage({required this.onOpen, super.key});

  /// Opens a ticket's thread.
  final ValueChanged<Ticket> onOpen;

  @override
  State<HelpdeskQueuePage> createState() => _HelpdeskQueuePageState();
}

class _HelpdeskQueuePageState extends State<HelpdeskQueuePage> {
  String _query = '';
  bool _openOnly = true;

  static const _placeholder = MyTickets(
    results: [
      Ticket(
        id: '0000000',
        subject: 'A question for the office',
        status: 'Open',
        requester: TicketRequester(name: 'Requester name'),
      ),
      Ticket(
        id: '0000001',
        subject: 'Another question',
        status: 'Replied',
        requester: TicketRequester(name: 'Requester name'),
      ),
    ],
  );

  /// Whether [x] matches the search.
  bool _matches(Ticket x) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final r = x.requester;
    return [
      x.subject,
      x.id,
      ?r?.name,
      ?r?.email,
      ?r?.admissionNo,
    ].any((s) => s.toLowerCase().contains(q));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.helpdesk;
    return ReadPage<MyTickets>(
      title: h.queueTitle,
      failedTitle: h.queueFailed,
      placeholder: _placeholder,
      failureView: (context, f, retry) =>
          HelpdeskFailureCard(failure: f, title: h.queueFailed, onRetry: retry),
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HTextField(
            hint: h.queueSearch,
            leadingIcon: HIcons.search,
            onChanged: (v) => setState(() => _query = v),
          ),
          HSpace.gap3,
          HSegmented<bool>(
            segments: [
              HSegment(value: true, label: h.queueOpen),
              HSegment(value: false, label: h.queueAll),
            ],
            value: _openOnly,
            onChanged: (v) => setState(() => _openOnly = v),
          ),
        ],
      ),
      builder: (context, all) {
        final shown = ticketsInOrder(all.results)
            .where((x) => (!_openOnly || !isTicketDone(x)) && _matches(x))
            .toList();
        if (shown.isEmpty) {
          return [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.checkCircle,
                title: all.results.isEmpty ? h.queueEmpty : h.queueNoMatch,
                message: h.queueEmptyBody,
              ),
            ),
          ];
        }
        return [
          HText(
            h.queueCount(n: shown.length),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          HSpace.gap2,
          HCard(
            elevation: HCardElevation.flat,
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, x) in shown.indexed) ...[
                  if (i > 0) const HDivider(),
                  WorkRow(
                    title: x.subject.isEmpty ? h.noSubject : x.subject,
                    line: [
                      if (x.requester?.name case final n? when n.isNotEmpty)
                        n
                      else
                        h.unknownRequester,
                      if (x.requester?.admissionNo case final a?
                          when a.isNotEmpty)
                        a,
                    ].join(' · '),
                    detail: [
                      h.reference(id: x.id),
                      ?ticketDate(x.openedAt),
                    ].join(' · '),
                    pill: switch (ticketStatusLabel(x)) {
                      final l? => (
                        label: l,
                        tone: isTicketDone(x) ? HTone.success : HTone.brand,
                      ),
                      null => null,
                    },
                    onTap: () => widget.onOpen(x),
                  ),
                ],
              ],
            ),
          ),
          HSpace.gap3,
          HText(
            h.queueFooter,
            style: HTextStyle.bodySm,
            tone: HTextTone.tertiary,
          ),
        ];
      },
    );
  }
}
