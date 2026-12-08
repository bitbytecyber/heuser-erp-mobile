import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// The student's leave: "Ask for leave", the requests (pending first) and
/// uninformed absences with their decisions. Reads [LeaveBloc].
class LeavePage extends StatelessWidget {
  /// Creates the page. [onAsk] opens the form and resolves with the request
  /// sent, or `null`.
  const LeavePage({
    required this.onAsk,
    this.canAsk = true,
    this.title,
    this.header,
    this.onSendDocuments,
    this.sendingAbsenceId,
    super.key,
  });

  /// Opens "Ask for leave".
  final Future<LeaveRow?> Function() onAsk;

  /// Offers "Ask for leave" (off for a Ward who has left).
  final bool canAsk;

  /// The page title; "Leave" by default.
  final String? title;

  /// Above everything (the parent portal's child switcher, a notice).
  final Widget? header;

  /// Sends documents for an uninformed absence (parent portal); `null`
  /// hides the button.
  final void Function(AbsenceRow absence)? onSendDocuments;

  /// The absence whose documents are uploading.
  final int? sendingAbsenceId;

  static const _placeholder = StudentLeave(
    leave: [
      LeaveRow(
        id: 0,
        startDate: '2026-01-01',
        endDate: '2026-01-02',
        days: 2,
        reason: 'A reason for the leave',
      ),
      LeaveRow(id: 1, startDate: '2026-01-05', endDate: '2026-01-05'),
    ],
    absences: [AbsenceRow(date: '2026-01-03', decision: 'Decision')],
  );

  Future<void> _ask(BuildContext context) async {
    final t = Translations.of(context).student.leave;
    final bloc = context.read<LeaveBloc>();
    final sent = await onAsk();
    if (sent == null || !context.mounted) return;
    HToast.success(context, t.sent);
    bloc.add(const LeaveEvent.refreshed());
  }

  Future<void> _withdraw(BuildContext context, LeaveRow row) async {
    final t = Translations.of(context);
    final bloc = context.read<LeaveBloc>();
    final yes = await HActionSheet.show<bool>(
      context,
      title: t.student.leave.withdrawTitle,
      message: t.student.leave.withdrawBody,
      cancelLabel: t.common.cancel,
      actions: [
        HSheetAction(
          label: t.student.leave.withdraw,
          value: true,
          icon: HIcons.delete,
          destructive: true,
        ),
      ],
    );
    if (yes ?? false) bloc.add(LeaveEvent.withdrawRequested(row.id));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<LeaveBloc>();
    return BlocListener<LeaveBloc, LeaveState>(
      listenWhen: (a, b) =>
          b is LeaveReady &&
          b.notice != null &&
          (a is! LeaveReady || a.noticeSeq != b.noticeSeq),
      listener: (context, s) => switch ((s as LeaveReady).notice!) {
        LeaveNoticeWithdrawn() => HToast.success(
          context,
          t.student.leave.withdrawnToast,
        ),
        LeaveNoticeFailed(:final failure) => HToast.error(
          context,
          serverText(failure, t),
        ),
      },
      child: BlocBuilder<LeaveBloc, LeaveState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: title ?? t.student.leave.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const LeaveEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! LeaveReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            LeaveLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            LeaveFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.student.leave.loadFailedTitle,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => bloc.add(const LeaveEvent.refreshed()),
                ),
              ),
            ],
            LeaveRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            LeaveReady(:final leave, :final busyId) => [
              _body(context, leave, busyId: busyId),
            ],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, StudentLeave leave, {int? busyId}) {
    final t = Translations.of(context).student.leave;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header case final top?) ...[top, HSpace.gap4],
        if (canAsk) ...[
          HButton.filled(
            label: t.ask,
            icon: HIcons.add,
            onPressed: () => unawaited(_ask(context)),
          ),
          HSpace.gap4,
        ],
        SectionCard(
          title: t.requests,
          empty: t.noRequests,
          rows: [
            for (final r in leaveInOrder(leave.leave))
              LeaveRowView(
                row: r,
                busy: busyId == r.id,
                onWithdraw: () => unawaited(_withdraw(context, r)),
              ),
          ],
        ),
        HSpace.gap4,
        SectionCard(
          title: t.absences,
          empty: t.noAbsences,
          rows: [
            for (final a in leave.absences)
              AbsenceRowView(
                a,
                onSendDocuments: onSendDocuments == null || !a.canSendDocuments
                    ? null
                    : () => onSendDocuments!(a),
                sending: a.id != null && a.id == sendingAbsenceId,
              ),
          ],
        ),
      ],
    );
  }
}
