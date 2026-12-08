import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/crp/crp_join_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/crp_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// Joining a CRP group: the check runs first; a clash names the class it
/// clashes with, a full group or a closed window explains itself (the
/// server's own sentence); only an allowed check offers "Join".
abstract final class CrpJoinSheet {
  /// Shows the sheet; resolves with the new place, or `null`.
  static Future<CrpPlace?> show(
    BuildContext context, {
    required CrpRepository repo,
    required CrpOffer crp,
    required CrpGroupRow group,
  }) => HBottomSheet.show<CrpPlace>(
    context,
    builder: (_) => BlocProvider(
      create: (_) {
        final c = CrpJoinCubit(repo, group.id);
        unawaited(c.check());
        return c;
      },
      child: _Body(crp: crp, group: group),
    ),
  );
}

class _Body extends StatelessWidget {
  const _Body({required this.crp, required this.group});
  final CrpOffer crp;
  final CrpGroupRow group;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.crp;
    final cubit = context.read<CrpJoinCubit>();
    return BlocConsumer<CrpJoinCubit, CrpJoinState>(
      listener: (context, s) {
        if (s is CrpJoinJoined) Navigator.of(context).pop(s.place);
      },
      // Joined pops the sheet; keep the confirmation (with its busy
      // button) on screen while it slides away.
      buildWhen: (_, s) => s is! CrpJoinJoined,
      builder: (context, s) => HBottomSheet(
        title: group.name,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final slot in group.slots)
              HText(slotLabel(slot), tone: HTextTone.secondary, tabular: true),
            HSpace.gap3,
            ...switch (s) {
              CrpJoinChecking() || CrpJoinJoined() => [
                Row(
                  children: [
                    const HSpinner(),
                    HSpace.hgap2,
                    HText(t.checking, tone: HTextTone.secondary),
                  ],
                ),
              ],
              CrpJoinCheckFailed(:final failure) => [
                HText(failureMessage(failure, tr), tone: HTextTone.danger),
                HSpace.gap3,
                HButton.outline(label: tr.common.retry, onPressed: cubit.check),
              ],
              CrpJoinChecked(:final check, :final joining, :final failure) =>
                check.allowed
                    ? [
                        HText(t.allowed, style: HTextStyle.titleSm),
                        HText(
                          t.joinFee(
                            amount: formatMoneyString(check.fee ?? crp.fee),
                          ),
                          tone: HTextTone.secondary,
                        ),
                        if (failure != null) ...[
                          HSpace.gap2,
                          HText(
                            serverText(failure, tr),
                            tone: HTextTone.danger,
                          ),
                        ],
                        HSpace.gap4,
                        HButton.filled(
                          label: t.join(group: group.name),
                          loading: joining,
                          onPressed: joining ? null : cubit.join,
                        ),
                      ]
                    : [
                        // The server names the clash, the full group or
                        // the closed window in its own words.
                        HText(
                          check.detail,
                          tone: refusalOf(check) == CrpRefusal.other
                              ? HTextTone.secondary
                              : HTextTone.warning,
                        ),
                        if (refusalOf(check)
                            case CrpRefusal.clash || CrpRefusal.full) ...[
                          HSpace.gap4,
                          HButton.outline(
                            label: t.tryAnother,
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ],
            },
          ],
        ),
      ),
    );
  }
}
