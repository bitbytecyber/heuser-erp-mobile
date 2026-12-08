import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_failure.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_row.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_thread_bloc.dart';
import 'package:heuser_erp_mobile/shared/widgets/html_body.dart';

/// One ticket, read only: its status and dates, what the student wrote,
/// and the replies (the college's on a tinted card). Replies come by email
/// and notification; a new question is a new ticket. Reads
/// [TicketThreadBloc]. The Helpdesk queue opens the same page for someone
/// else's ticket ([requester] set): their messages carry their name, and
/// the footer says that replies, status and assignment happen in the
/// Helpdesk itself.
class TicketThreadPage extends StatelessWidget {
  /// Creates the page; [ticket] (from the list) titles it while loading.
  const TicketThreadPage({required this.ticket, this.requester, super.key});

  /// The ticket as listed.
  final Ticket ticket;

  /// Who raised it, when it is not the reader.
  final String? requester;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<TicketThreadBloc>();
    return BlocBuilder<TicketThreadBloc, TicketThreadState>(
      builder: (context, state) => HLargeTitleScaffold(
        title: t.helpdesk.reference(id: ticket.id),
        refreshLabel: t.common.loading,
        onRefresh: () async {
          bloc.add(const TicketThreadEvent.refreshed());
          await bloc.stream
              .firstWhere((s) => s is! TicketThreadReady || !s.refreshing)
              .timeout(
                const Duration(seconds: 15),
                onTimeout: () => bloc.state,
              );
        },
        children: switch (state) {
          TicketThreadLoading() => [
            HSkeleton(
              enabled: true,
              child: _body(
                context,
                TicketThread(
                  ticket: ticket,
                  description: '<p>The question as it was sent.</p>',
                  messages: const [
                    TicketMessage(
                      id: '0',
                      fromSupport: true,
                      content: '<p>A reply from the office.</p>',
                    ),
                  ],
                ),
              ),
            ),
          ],
          TicketThreadFailed(:final failure) => [
            HelpdeskFailureCard(
              failure: failure,
              title: t.helpdesk.threadFailed,
              onRetry: () => bloc.add(const TicketThreadEvent.refreshed()),
            ),
          ],
          TicketThreadReady(:final thread) => [_body(context, thread)],
        },
      ),
    );
  }

  Widget _body(BuildContext context, TicketThread thread) {
    final t = Translations.of(context).helpdesk;
    final c = context.h.colors;
    final x = thread.ticket;
    final dates = [
      if (ticketDate(x.openedAt) case final d?) t.opened(date: d),
      if (ticketDate(x.resolvedAt) case final d?) t.resolved(date: d),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(
          x.subject.isEmpty ? t.noSubject : x.subject,
          style: HTextStyle.headlineSm,
        ),
        HSpace.gap2,
        Wrap(
          spacing: HSpace.x2,
          runSpacing: HSpace.x1,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TicketStatusPill(x),
            for (final d in dates)
              HText(d, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          ],
        ),
        HSpace.gap4,
        if (thread.description.trim().isNotEmpty)
          _Message(
            who: requester ?? t.you,
            when: ticketDate(x.openedAt),
            html: thread.description,
          ),
        for (final m in thread.messages) ...[
          HSpace.gap3,
          _Message(
            who: m.fromSupport ? t.college : requester ?? t.you,
            when: ticketDate(m.createdAt),
            html: m.content,
            tint: m.fromSupport ? c.brandSoft : null,
          ),
        ],
        HSpace.gap4,
        HCard(
          elevation: HCardElevation.flat,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HIcon(
                HIcons.mail,
                size: HIconSize.sm,
                tone: HTextTone.secondary,
              ),
              HSpace.hgap2,
              Expanded(
                child: HText(
                  requester == null ? t.readOnly : t.queueReadOnly,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.who,
    required this.when,
    required this.html,
    this.tint,
  });

  final String who;
  final String? when;
  final String html;
  final Color? tint;

  @override
  Widget build(BuildContext context) => HCard(
    elevation: HCardElevation.flat,
    color: tint,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(
          [who, ?when].join(' · '),
          style: HTextStyle.labelSm,
          tone: HTextTone.secondary,
        ),
        HSpace.gap2,
        HtmlBody(html),
      ],
    ),
  );
}
