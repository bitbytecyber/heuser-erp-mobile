import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/queries/query_labels.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/queries/query_thread_cubit.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:intl/intl.dart';

/// One question's thread for the teacher: who asked about which homework,
/// the messages (the teacher's on the right in `brandSoft`), a reply field
/// pinned above the keyboard, and Mark resolved / Reopen. Reads
/// [QueryThreadCubit].
class QueryThreadPage extends StatefulWidget {
  /// Creates the page.
  const QueryThreadPage({super.key});

  @override
  State<QueryThreadPage> createState() => _QueryThreadPageState();
}

class _QueryThreadPageState extends State<QueryThreadPage> {
  final _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.queries;
    final cubit = context.read<QueryThreadCubit>();
    return BlocConsumer<QueryThreadCubit, QueryThreadState>(
      listenWhen: (a, b) => switch ((a, b)) {
        (QueryThreadReady(sent: final x), QueryThreadReady(sent: final y))
            when y > x =>
          true,
        (QueryThreadReady(failure: null), QueryThreadReady(failure: _?)) =>
          true,
        _ => false,
      },
      listener: (context, s) {
        if (s case QueryThreadReady(:final failure?)) {
          HToast.error(context, failureMessage(failure, tr));
        } else {
          _reply.clear();
        }
      },
      builder: (context, s) {
        final q = switch (s) {
          QueryThreadLoading(:final question) => question,
          QueryThreadReady(:final question) => question,
          QueryThreadFailed() => null,
        };
        final busy = s is QueryThreadReady && s.busy;
        final closed = q?.status == QuestionStatus.closed;
        return HLargeTitleScaffold(
          title: t.threadTitle,
          onRefresh: cubit.start,
          refreshLabel: tr.common.loading,
          bottomBar: q == null || closed || s is! QueryThreadReady
              ? null
              : Padding(
                  padding: const EdgeInsets.all(HSpace.gutter),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: HTextField(
                          controller: _reply,
                          hint: t.replyHint,
                          maxLines: 4,
                          minLines: 1,
                          textCapitalization: TextCapitalization.sentences,
                        ),
                      ),
                      HSpace.hgap2,
                      HIconButton(
                        icon: HIcons.send,
                        variant: HIconButtonVariant.filled,
                        semanticsLabel: t.send,
                        onPressed: busy
                            ? null
                            : () => unawaited(cubit.reply(_reply.text)),
                      ),
                    ],
                  ),
                ),
          children: [
            if (s case QueryThreadFailed(:final failure))
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.threadFailed,
                  message: failureMessage(failure, tr),
                  actionLabel: tr.common.retry,
                  onAction: () => unawaited(cubit.start()),
                ),
              )
            else if (q != null) ...[
              _Head(q),
              HSpace.gap4,
              HSkeleton(
                enabled: s is QueryThreadLoading,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final m in q.messages) _Bubble(m),
                    if (s is QueryThreadLoading) ...[
                      const _Bubble(QuestionMessage(id: '', body: 'A message')),
                    ],
                  ],
                ),
              ),
              if (s is QueryThreadReady && !closed) ...[
                HSpace.gap2,
                Align(
                  alignment: Alignment.centerLeft,
                  child: HButton.ghost(
                    label: q.status == QuestionStatus.resolved
                        ? t.reopen
                        : t.resolve,
                    onPressed: busy
                        ? null
                        : () => unawaited(
                            cubit.resolve(
                              on: q.status != QuestionStatus.resolved,
                            ),
                          ),
                  ),
                ),
              ],
            ],
          ],
        );
      },
    );
  }
}

class _Head extends StatelessWidget {
  const _Head(this.q);
  final HomeworkQuestion q;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final (label, tone) = statusPill(tr, q.status);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HStatusPill(label, tone: tone),
        HSpace.gap2,
        HText(q.subject, style: HTextStyle.headlineSm),
        HSpace.gap1,
        HText(askedBy(tr, q), tone: HTextTone.secondary),
        HText(
          q.isPrivate
              ? tr.teacher.queries.private
              : tr.teacher.queries.classVisible,
          style: HTextStyle.bodySm,
          tone: HTextTone.tertiary,
        ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble(this.m);
  final QuestionMessage m;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final mine = m.fromStaff;
    final at = m.createdAt == null
        ? null
        : DateTime.tryParse(m.createdAt!)?.toLocal();
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: 0.86,
        alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(bottom: HSpace.x2),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: mine ? c.brandSoft : c.surfaceRaised,
              borderRadius: BorderRadius.circular(HRadius.md),
              border: mine ? null : Border.all(color: c.outlineSoft),
            ),
            child: Padding(
              padding: const EdgeInsets.all(HSpace.x3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(
                    [
                      if (mine)
                        Translations.of(context).teacher.queries.you
                      else
                        m.authorName,
                      if (at != null) DateFormat('d MMM, HH:mm').format(at),
                    ].join(' · '),
                    style: HTextStyle.labelSm,
                    tone: HTextTone.secondary,
                  ),
                  HSpace.gap1,
                  HText(m.body),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
