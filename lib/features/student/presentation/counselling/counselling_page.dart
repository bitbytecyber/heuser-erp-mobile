import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/counselling/counselling_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/counselling/counselling_rows.dart';
import 'package:heuser_erp_mobile/features/student/presentation/counselling/reject_sheet.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// Counselling: the counsellor, commitments waiting for an answer (first),
/// sessions coming up and past, and other commitments. Reads
/// [CounsellingBloc].
class CounsellingPage extends StatelessWidget {
  /// Creates the page.
  const CounsellingPage({this.clock = DateTime.now, super.key});

  /// The clock (tests): no answering after the answer-by day.
  final DateTime Function() clock;

  static const _placeholder = StudentCounselling(
    counsellor: 'Counsellor name',
    upcoming: [CounsellingMeeting(id: 0, typeLabel: 'Session', topic: 'Topic')],
    past: [
      CounsellingMeeting(
        id: 1,
        typeLabel: 'Session',
        topic: 'Topic',
        heldOn: '2026-01-01',
        studentNote: 'A note from the counsellor for the student.',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<CounsellingBloc>();
    return BlocListener<CounsellingBloc, CounsellingState>(
      listenWhen: (a, b) =>
          b is CounsellingReady &&
          b.notice != null &&
          (a is! CounsellingReady || a.noticeSeq != b.noticeSeq),
      listener: (context, s) => switch ((s as CounsellingReady).notice!) {
        CounsellingNoticeAnswered(:final accepted) => HToast.success(
          context,
          accepted
              ? t.student.counselling.acceptedToast
              : t.student.counselling.rejectedToast,
        ),
        CounsellingNoticeFailed(:final failure) => HToast.error(
          context,
          serverText(failure, t),
        ),
      },
      child: BlocBuilder<CounsellingBloc, CounsellingState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.counselling.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const CounsellingEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! CounsellingReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            CounsellingLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            CounsellingFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.student.counselling.loadFailedTitle,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => bloc.add(const CounsellingEvent.refreshed()),
                ),
              ),
            ],
            CounsellingRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            CounsellingReady(:final counselling, :final busyId) => [
              _body(context, counselling, busyId: busyId),
            ],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, StudentCounselling c, {int? busyId}) {
    final t = Translations.of(context).student.counselling;
    final bloc = context.read<CounsellingBloc>();
    final waiting = awaitingAnswer(c.commitments);
    final others = answeredCommitments(c.commitments);
    Future<void> reject(Commitment x) async {
      final reason = await RejectSheet.show(context);
      if (reason != null) {
        bloc.add(
          CounsellingEvent.answered(x.id, accept: false, reason: reason),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HCard(
          elevation: HCardElevation.flat,
          child: Row(
            children: [
              HAvatar(name: c.counsellor ?? ''),
              HSpace.hgap3,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(
                      t.yourCounsellor,
                      style: HTextStyle.labelSm,
                      tone: HTextTone.secondary,
                    ),
                    HText(
                      c.counsellor ?? t.noCounsellor,
                      style: c.counsellor == null
                          ? HTextStyle.bodyMd
                          : HTextStyle.titleMd,
                      tone: c.counsellor == null
                          ? HTextTone.secondary
                          : HTextTone.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (waiting.isNotEmpty) ...[
          HSpace.gap4,
          SectionCard(
            title: t.waiting,
            rows: [
              for (final x in waiting)
                AwaitingCommitment(
                  c: x,
                  busy: busyId == x.id,
                  expired: answerPassed(x.answerBy, clock()),
                  onAccept: () =>
                      bloc.add(CounsellingEvent.answered(x.id, accept: true)),
                  onReject: () => unawaited(reject(x)),
                ),
            ],
          ),
        ],
        HSpace.gap4,
        SectionCard(
          title: t.comingUp,
          empty: t.noUpcoming,
          rows: [for (final s in c.upcoming) SessionRow(s)],
        ),
        HSpace.gap4,
        SectionCard(
          title: t.past,
          empty: t.noPast,
          rows: [for (final s in c.past) SessionRow(s)],
        ),
        if (others.isNotEmpty) ...[
          HSpace.gap4,
          SectionCard(
            title: t.commitments,
            rows: [for (final x in others) CommitmentRow(x)],
          ),
        ],
      ],
    );
  }
}
