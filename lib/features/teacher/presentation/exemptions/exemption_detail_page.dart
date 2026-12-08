import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_labels.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// One exemption: the reason, the window, off campus or not, and each
/// student, with "Came back" for one still out (the register then takes
/// them as the gate shows them). End early sends everyone back; Cancel
/// undoes it. Reads `ReadCubit<Exemption>` and [ExemptionActions].
class ExemptionDetailPage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy.
  const ExemptionDetailPage({required this.summary, super.key});

  /// The exemption as listed.
  final Exemption summary;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.exemptions;
    return BlocListener<ExemptionActions, ActionState<Exemption>>(
      listenWhen: (a, b) => a.busy && !b.busy,
      listener: (context, s) {
        if (s.failure case final f?) {
          unawaited(HHaptics.error());
          HToast.error(context, failureMessage(f, tr));
        } else if (s.result case final e?) {
          unawaited(HHaptics.success());
          context.read<ReadCubit<Exemption>>().replace(e);
          HToast.success(
            context,
            e.status == 'cancelled' ? t.cancelledToast : t.released,
          );
        }
      },
      child: BlocBuilder<ExemptionActions, ActionState<Exemption>>(
        builder: (context, act) => ReadPage<Exemption>(
          title: t.detailTitle,
          failedTitle: t.loadFailed,
          placeholder: summary,
          builder: (context, e) {
            final live = e.status == 'active' && e.canManage;
            final out = [
              for (final s in e.students)
                if (s.releasedAt == null) s,
            ];
            final pill = exemptionPill(context, e, DateTime.now());
            final actions = context.read<ExemptionActions>();
            return [
              HKeyValueGroup(
                title: exemptionTitle(e),

                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: HStatusPill(pill.label, tone: pill.tone),
                  ),
                  HText(exemptionReason(e), tone: HTextTone.secondary),
                  HText(exemptionWindow(context, e), style: HTextStyle.titleSm),
                  if (e.offCampus)
                    HStatusPill(
                      t.offCampus,
                      tone: HTone.info,
                      icon: HIcons.location,
                    ),
                  if (e.issuedBy != null)
                    HText(
                      t.issuedBy(name: e.issuedBy!),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.tertiary,
                    ),
                ],
              ),
              HSpace.gap4,
              HKeyValueGroup(
                title: t.students(n: e.students.length),
                children: [
                  for (final s in e.students)
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HText(s.name, style: HTextStyle.titleSm),
                              HText(
                                s.releasedAt == null
                                    ? '${s.stdId} · ${t.out}'
                                    : '${s.stdId} · ${t.backAt(time: _time(s.releasedAt!))}',
                                style: HTextStyle.bodySm,
                                tone: HTextTone.secondary,
                              ),
                            ],
                          ),
                        ),
                        if (live && s.releasedAt == null)
                          CappedText(
                            child: HButton.tonal(
                              label: t.cameBack,
                              size: HButtonSize.sm,
                              expand: false,
                              onPressed: act.busy
                                  ? null
                                  : () => unawaited(
                                      actions.release(e.id, ids: [s.student]),
                                    ),
                            ),
                          ),
                      ],
                    ),
                ],
              ),
              if (live) ...[
                HSpace.gap4,
                if (out.isNotEmpty)
                  CappedText(
                    child: HButton.filled(
                      label: t.endEarly,
                      loading: act.busy,
                      onPressed: act.busy
                          ? null
                          : () => unawaited(_confirm(context, end: true, e: e)),
                    ),
                  ),
                HSpace.gap2,
                CappedText(
                  child: HButton.ghost(
                    label: t.cancel,
                    expand: true,
                    onPressed: act.busy
                        ? null
                        : () => unawaited(_confirm(context, end: false, e: e)),
                  ),
                ),
              ],
            ];
          },
        ),
      ),
    );
  }

  static String _time(String hms) => hhmm(minutesOf(hms) ?? 0);

  Future<void> _confirm(
    BuildContext context, {
    required bool end,
    required Exemption e,
  }) async {
    final tr = Translations.of(context);
    final t = tr.teacher.exemptions;
    final actions = context.read<ExemptionActions>();
    final yes = await HActionSheet.show<bool>(
      context,
      title: end ? t.endEarlyTitle : t.cancelTitle,
      message: end ? t.endEarlyBody : t.cancelBody,
      cancelLabel: tr.common.back,
      actions: [
        HSheetAction(
          label: end ? t.endEarly : t.cancel,
          value: true,
          destructive: !end,
        ),
      ],
    );
    if (yes != true) return;
    if (end) {
      await actions.release(e.id);
    } else {
      await actions.cancel(e.id);
    }
  }
}
