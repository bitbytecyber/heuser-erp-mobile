import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_leave.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';
import 'package:heuser_erp_mobile/features/staff_self/presentation/leave/leave_balance_strip.dart';
import 'package:heuser_erp_mobile/features/staff_self/presentation/staff_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// My leave: what is left of each leave type this year, then the requests
/// (pending first), each withdrawable while pending; "Apply for leave" is
/// the page's action. Off the campus's attendance roster it says so and
/// offers nothing. Reads `ReadCubit<MyLeave>` and [LeaveActions].
class StaffLeavePage extends StatelessWidget {
  /// Creates the page.
  const StaffLeavePage({required this.onApply, super.key});

  /// Opens "Apply for leave".
  final VoidCallback onApply;

  static const _placeholder = MyLeave(
    balances: LeaveBalances(
      onRoster: true,
      balances: [
        LeaveBalance(
          leaveType: '0',
          name: 'Annual Leave',
          remaining: '14',
          opening: '14',
        ),
        LeaveBalance(
          leaveType: '1',
          name: 'Casual Leave',
          remaining: '10',
          opening: '10',
        ),
      ],
    ),
    requests: [
      StaffLeaveRequest(
        id: '0',
        fromDate: '2026-12-03',
        toDate: '2026-12-04',
        days: 2,
        reason: 'Reason',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.staff.leave;
    return BlocListener<LeaveActions, ActionState<StaffLeaveRequest>>(
      listenWhen: (a, b) => a.busy && !b.busy,
      listener: (context, s) {
        if (s.failure case final f?) {
          HToast.error(context, failureMessage(f, tr));
        } else {
          HToast.success(context, t.withdrawn);
          unawaited(context.read<ReadCubit<MyLeave>>().refresh());
        }
      },
      child: ReadPage<MyLeave>(
        title: t.title,
        failedTitle: t.loadFailed,
        placeholder: _placeholder,
        builder: (context, leave) {
          if (!leave.balances.onRoster) {
            return [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.info,
                  title: t.notOnRoster,
                  message: t.notOnRosterBody,
                ),
              ),
            ];
          }
          final pending = [
            for (final r in leave.requests)
              if (r.isPending) r,
          ];
          final rest = [
            for (final r in leave.requests)
              if (!r.isPending) r,
          ];
          return [
            LeaveBalanceStrip(balances: leave.balances.balances),
            HSpace.gap4,
            CappedText(
              child: HButton.filled(
                label: t.apply,
                icon: HIcons.add,
                onPressed: onApply,
              ),
            ),
            HSpace.gap4,
            SectionCard(
              title: t.pending,
              empty: t.noPending,
              rows: [
                for (final r in pending)
                  _Row(
                    request: r,
                    onWithdraw: () => unawaited(_withdraw(context, r)),
                  ),
              ],
            ),
            HSpace.gap4,
            SectionCard(
              title: t.decided,
              empty: t.noDecided,
              rows: [for (final r in rest) _Row(request: r)],
            ),
          ];
        },
      ),
    );
  }

  Future<void> _withdraw(BuildContext context, StaffLeaveRequest r) async {
    final tr = Translations.of(context);
    final t = tr.staff.leave;
    final actions = context.read<LeaveActions>();
    final yes = await HDialog.confirm(
      context,
      title: t.withdrawTitle,
      message: t.withdrawMessage(dates: dateRangeLabel(r.fromDate, r.toDate)),
      confirmLabel: t.withdraw,
      cancelLabel: tr.common.cancel,
      destructive: true,
    );
    if (yes) await actions.withdraw(r.id);
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.request, this.onWithdraw});

  final StaffLeaveRequest request;
  final VoidCallback? onWithdraw;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.leave;
    final r = request;
    final tone = switch (r.status) {
      'approved' => HTone.success,
      'rejected' || 'voided' => HTone.danger,
      'pending' => HTone.warning,
      _ => HTone.neutral,
    };
    final row = WorkRow(
      title: dateRangeLabel(r.fromDate, r.toDate),
      line: [
        if (r.leaveTypeName.isEmpty) t.unspecified else r.leaveTypeName,
        if (r.halfDay)
          t.halfDay
        else
          t.days(n: r.days, shown: daysText(r.days)),
      ].join(' · '),
      detail: [
        r.reason,
        if (r.decisionNote.isNotEmpty) r.decisionNote,
      ].join(' · '),
      pill: (label: t.status[r.status] ?? r.statusLabel, tone: tone),
    );
    if (onWithdraw == null) return row;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row,
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.x3,
            0,
            HSpace.x3,
            HSpace.x3,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: HButton.ghost(label: t.withdraw, onPressed: onWithdraw),
          ),
        ),
      ],
    );
  }
}
