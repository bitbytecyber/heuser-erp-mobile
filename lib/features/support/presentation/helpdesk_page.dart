import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_bloc.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_failure.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_row.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Helpdesk: "Ask for help", then the student's tickets (open first).
/// Reads [HelpdeskBloc].
class HelpdeskPage extends StatelessWidget {
  /// Creates the page. [onAsk] opens the form and resolves with the ticket
  /// raised, or `null`; [onOpen] opens a thread.
  const HelpdeskPage({required this.onAsk, required this.onOpen, super.key});

  /// Opens "Ask for help".
  final Future<TicketCreated?> Function() onAsk;

  /// Opens a ticket's thread.
  final ValueChanged<Ticket> onOpen;

  static const _placeholder = MyTickets(
    results: [
      Ticket(
        id: '0000000',
        subject: 'A question for the office',
        status: 'Open',
      ),
      Ticket(id: '0000001', subject: 'Another question', status: 'Resolved'),
    ],
  );

  Future<void> _ask(BuildContext context) async {
    final t = Translations.of(context).helpdesk;
    final bloc = context.read<HelpdeskBloc>();
    final sent = await onAsk();
    if (sent == null || !context.mounted) return;
    HToast.success(context, t.sent(id: sent.reference));
    bloc.add(const HelpdeskEvent.refreshed());
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<HelpdeskBloc>();
    return BlocBuilder<HelpdeskBloc, HelpdeskState>(
      builder: (context, state) => HLargeTitleScaffold(
        title: t.helpdesk.title,
        refreshLabel: t.common.loading,
        onRefresh: () async {
          bloc.add(const HelpdeskEvent.refreshed());
          await bloc.stream
              .firstWhere((s) => s is! HelpdeskReady || !s.refreshing)
              .timeout(
                const Duration(seconds: 15),
                onTimeout: () => bloc.state,
              );
        },
        children: switch (state) {
          HelpdeskLoading() => [
            HSkeleton(enabled: true, child: _body(context, _placeholder)),
          ],
          HelpdeskFailed(:final failure) => [
            HelpdeskFailureCard(
              failure: failure,
              title: t.helpdesk.loadFailed,
              onRetry: () => bloc.add(const HelpdeskEvent.refreshed()),
            ),
          ],
          HelpdeskReady(:final tickets, :final failure) => [
            if (failure != null) ...[
              HText(
                helpdeskFailureText(failure, t),
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
              HSpace.gap3,
            ],
            _body(context, tickets),
          ],
        },
      ),
    );
  }

  Widget _body(BuildContext context, MyTickets tickets) {
    final t = Translations.of(context).helpdesk;
    final all = ticketsInOrder(tickets.results);
    final open = all.where((x) => !isTicketDone(x)).toList();
    final done = all.where(isTicketDone).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(t.intro, tone: HTextTone.secondary),
        HSpace.gap4,
        HButton.filled(
          label: t.ask,
          icon: HIcons.add,
          onPressed: () => unawaited(_ask(context)),
        ),
        HSpace.gap4,
        SectionCard(
          title: t.openTitle,
          empty: t.noOpen,
          rows: [
            for (final x in open) TicketRow(ticket: x, onOpen: () => onOpen(x)),
          ],
        ),
        if (done.isNotEmpty) ...[
          HSpace.gap4,
          SectionCard(
            title: t.doneTitle,
            rows: [
              for (final x in done)
                TicketRow(ticket: x, onOpen: () => onOpen(x)),
            ],
          ),
        ],
      ],
    );
  }
}
