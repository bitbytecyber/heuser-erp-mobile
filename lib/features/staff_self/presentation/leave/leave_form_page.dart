import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_leave.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/leave_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';
import 'package:heuser_erp_mobile/features/staff_self/presentation/staff_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "Apply for leave", a page sheet: the leave type (optional), the dates (a
/// half day only for a single day), the reason. Under the type, what is
/// left of it and how many days this covers; only days you were rostered
/// to work are charged. Closes with the request. Reads [StaffLeaveFormCubit].
class StaffLeaveFormPage extends StatelessWidget {
  /// Creates the page over the types and balances already read.
  const StaffLeaveFormPage({required this.leave, super.key});

  /// Your leave as last read (types and balances).
  final MyLeave leave;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.staff.leave;
    final cubit = context.read<StaffLeaveFormCubit>();
    final now = DateTime.now();
    final first = DateTime(now.year - 1, now.month, now.day);
    final last = DateTime(now.year + 1, now.month, now.day);
    return FormSheet<LeaveDraft, StaffLeaveRequest>(
      cubit: cubit,
      title: t.formTitle,
      submitLabel: t.submit,
      doneMessage: t.submitted,
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems() : const <LeaveProblem>{};
        final balance = [
          for (final b in leave.balances.balances)
            if (b.leaveType == d.leaveType) b,
        ].firstOrNull;
        return [
          HSelect<String>(
            label: t.type,
            value: d.leaveType ?? '',
            options: [
              HSelectOption(value: '', label: t.unspecified),
              for (final x in leave.types)
                HSelectOption(value: x.id, label: x.name),
            ],
            onChanged: (v) =>
                cubit.edit((x) => x.copyWith(leaveType: v.isEmpty ? null : v)),
          ),
          if (balance != null) ...[
            HSpace.gap2,
            HCard(
              elevation: HCardElevation.flat,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(
                    t.leftLine(
                      n: num.tryParse(balance.opening) ?? 0,
                      left: daysFromString(balance.remaining),
                      total: daysFromString(balance.opening),
                    ),
                    style: HTextStyle.titleSm,
                    tone: (num.tryParse(balance.remaining) ?? 0) < 0
                        ? HTextTone.warning
                        : HTextTone.primary,
                  ),
                  if (d.days != null && balance.deductsBalance)
                    HText(
                      t.covers(n: d.days!, shown: daysText(d.days!)),
                      style: HTextStyle.bodySm,
                    ),
                  HText(
                    balance.deductsBalance ? t.chargedNote : t.notCountedNote,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ],
              ),
            ),
          ],
          HSpace.gap3,
          HDatePicker(
            label: t.from,
            value: d.from,
            firstDate: first,
            lastDate: last,
            doneLabel: tr.common.done,
            error: p.contains(LeaveProblem.dates) ? t.datesRequired : null,
            onChanged: (v) => cubit.edit(
              (x) => x.copyWith(
                from: v,
                to: x.to == null || x.to!.isBefore(v) ? v : x.to,
              ),
            ),
          ),
          HSpace.gap3,
          HDatePicker(
            label: t.to,
            value: d.to,
            firstDate: d.from ?? first,
            lastDate: last,
            doneLabel: tr.common.done,
            error: p.contains(LeaveProblem.order)
                ? t.orderInvalid
                : p.contains(LeaveProblem.tooLong)
                ? t.tooLong(n: maxLeaveDays)
                : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(to: v)),
          ),
          if (d.span == 1) ...[
            HSpace.gap3,
            HSwitch(
              value: d.halfDay,
              label: t.halfDay,
              description: t.halfDayNote,
              onChanged: (v) => cubit.edit((x) => x.copyWith(halfDay: v)),
            ),
          ],
          HSpace.gap3,
          HTextField(
            initialValue: d.reason,
            label: t.reason,
            hint: t.reasonHint,
            required: true,
            minLines: 2,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            error: p.contains(LeaveProblem.reason) ? t.reasonRequired : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(reason: v)),
          ),
        ];
      },
    );
  }
}
