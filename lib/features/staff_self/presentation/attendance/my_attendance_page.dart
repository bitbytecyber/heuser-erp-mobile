import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';
import 'package:heuser_erp_mobile/features/staff_self/presentation/attendance/gate_month_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/tally_strip.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// My attendance: your gate register a month at a time (this month first,
/// earlier ones by the arrows): days present, late and absent, missing
/// checkouts (scan out when you leave; HR counts them), then each day with
/// its check-in and check-out. Reads [GateMonthCubit].
class MyAttendancePage extends StatelessWidget {
  /// Creates the page.
  const MyAttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.staff.attendance;
    final cubit = context.read<GateMonthCubit>();
    return BlocBuilder<GateMonthCubit, GateMonthState>(
      builder: (context, s) => HLargeTitleScaffold(
        title: t.title,
        refreshLabel: tr.common.loading,
        onRefresh: cubit.refresh,
        children: [
          Row(
            children: [
              HIconButton(
                icon: HIcons.back,
                semanticsLabel: t.earlier,
                onPressed: () => unawaited(cubit.shift(-1)),
              ),
              Expanded(
                child: HText(
                  isoDateLabel('${s.month}-01', 'MMMM y'),
                  style: HTextStyle.titleMd,
                  align: TextAlign.center,
                ),
              ),
              HIconButton(
                icon: HIcons.chevronRight,
                semanticsLabel: t.later,
                onPressed: s.canNext ? () => unawaited(cubit.shift(1)) : null,
              ),
            ],
          ),
          HSpace.gap3,
          ...switch (s.read) {
            ReadLoading() => [
              const HSkeleton(
                enabled: true,
                child: _Body(
                  hr: MyHr(employee: true, days: [GateDay(date: '2026-12-01')]),
                ),
              ),
            ],
            ReadFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.loadFailed,
                  message: failureMessage(failure, tr),
                  actionLabel: tr.common.retry,
                  onAction: () => unawaited(cubit.refresh()),
                ),
              ),
            ],
            ReadReady(:final value) => [_Body(hr: value)],
          },
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.hr});

  final MyHr hr;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.attendance;
    if (!hr.employee) {
      return HCard(
        elevation: HCardElevation.flat,
        child: HText(t.notStaff, tone: HTextTone.secondary),
      );
    }
    final g = gateTally(hr.days);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TallyStrip(
          items: [
            (figure: '${g.present}', label: t.present),
            (figure: '${g.late}', label: t.late),
            (figure: '${g.absent}', label: t.absent),
            (figure: '${hr.missingCheckouts}', label: t.missing),
          ],
        ),
        if (hr.missingCheckouts > 0) ...[
          HSpace.gap2,
          HText(t.scanOut, style: HTextStyle.bodySm, tone: HTextTone.warning),
        ],
        HSpace.gap4,
        SectionCard(
          title: t.days,
          empty: t.noDays,
          rows: [for (final d in hr.days) _DayRow(day: d)],
        ),
      ],
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({required this.day});

  final GateDay day;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.attendance;
    final d = day;
    final inAt = isoDateLabel(d.timeInAt, 'HH:mm');
    final outAt = isoDateLabel(d.timeOutAt, 'HH:mm');
    final tone = switch (d.status) {
      'present' => HTone.success,
      'late' => HTone.warning,
      'absent' => HTone.danger,
      'excused' => HTone.info,
      _ => HTone.neutral,
    };
    return WorkRow(
      title: isoDateLabel(d.date, 'EEE d MMM'),
      line: inAt.isEmpty
          ? null
          : [
              t.inAt(time: inAt),
              if (outAt.isNotEmpty) t.outAt(time: outAt),
              if (d.lateMinutes != null) t.lateBy(n: d.lateMinutes!),
            ].join(' · '),
      pill: d.missingCheckout
          ? (label: t.noCheckout, tone: HTone.warning)
          : (label: t.status[d.status] ?? d.statusLabel, tone: tone),
    );
  }
}
