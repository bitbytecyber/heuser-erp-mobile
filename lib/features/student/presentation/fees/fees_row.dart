import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/fees_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

/// The Me tab's "Fees" row: the outstanding total in the display face
/// (warning ink when some of it is overdue), opening the Fees page.
class FeesRow extends StatelessWidget {
  /// Creates the row.
  const FeesRow({required this.onOpen, super.key});

  /// Opens the Fees page.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.fees;
    final state = context.watch<FeesBloc>().state;
    final trailing = switch (state) {
      FeesReady(:final fees) when fees.enabled => () {
        final s = feeSummary(fees);
        return HText(
          s.outstanding == 0
              ? t.rowClear
              : formatMoney(s.outstanding, currency: fees.currency),
          style: s.outstanding == 0 ? HTextStyle.bodyMd : HTextStyle.figure,
          tone: s.overdue > 0
              ? HTextTone.warning
              : s.outstanding == 0
              ? HTextTone.secondary
              : HTextTone.primary,
          weight: s.outstanding == 0 ? null : FontWeight.w700,
          tabular: true,
        );
      }(),
      FeesLoading() => const HSpinner(),
      _ => null,
    };
    return HListSection(
      children: [
        HListTile(
          icon: HIcons.payment,
          title: t.row,
          trailing: trailing,
          onTap: onOpen,
        ),
      ],
    );
  }
}
