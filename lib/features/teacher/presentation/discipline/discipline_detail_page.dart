import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_labels.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// One discipline record: the student, when, what kind and how serious,
/// who sees it, what happened and what was done; Resolve while it is open
/// (the server allows it only for a student in the teacher's sections).
/// Reads `ReadCubit<DisciplineCase>` and [DisciplineActions].
class DisciplineCasePage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy, drawn while loading.
  const DisciplineCasePage({
    required this.summary,
    this.canResolve = false,
    super.key,
  });

  /// The record as listed.
  final DisciplineCase summary;

  /// The account may change records (`discipline_record.change`).
  final bool canResolve;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.discipline;
    return BlocListener<DisciplineActions, ActionState<DisciplineCase>>(
      listener: (context, s) {
        if (s.failure case final f? when !s.busy) {
          HToast.error(context, failureMessage(f, tr));
        }
        if (s.result case final r? when !s.busy && s.failure == null) {
          context.read<ReadCubit<DisciplineCase>>().replace(r);
          HToast.success(context, t.resolvedToast);
        }
      },
      listenWhen: (a, b) => a.busy && !b.busy,
      child: ReadPage<DisciplineCase>(
        title: t.detailTitle,
        failedTitle: t.loadFailed,
        placeholder: summary,
        builder: (context, r) => [
          HKeyValueGroup(
            title: r.studentName,

            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: HStatusPill(
                  r.isOpen ? t.open : t.resolved,
                  tone: r.isOpen ? HTone.warning : HTone.success,
                ),
              ),
              HKeyValue(
                label: t.student,
                value: '${r.studentName} · ${r.studentStdId}',
              ),
              HKeyValue(
                label: t.date,
                value: isoDateLabel(r.incidentDate, 'EEEE d MMMM y'),
              ),
              HKeyValue(
                label: t.category,
                value: categoryLabel(context, r.category),
              ),
              HKeyValue(
                label: t.severity,
                value: severityLabel(context, r.severity),
              ),
              HKeyValue(
                label: t.visibility,
                value: r.isPublic ? t.visibilityPublic : t.visibilityInternal,
              ),
              HKeyValue(label: t.pointsLabel, value: '${r.points}'),
            ],
          ),
          HSpace.gap4,
          HKeyValueGroup(
            title: t.description,
            children: [
              HText(r.description),
              if (r.actionTaken.isNotEmpty)
                HKeyValue(label: t.actionTaken, value: r.actionTaken),
              HText(
                [
                  t.reportedBy(name: r.reportedByName),
                  if (r.resolvedByName?.isNotEmpty ?? false)
                    t.resolvedBy(name: r.resolvedByName!),
                ].join(' · '),
                style: HTextStyle.bodySm,
                tone: HTextTone.tertiary,
              ),
            ],
          ),
          if (canResolve && r.isOpen) ...[
            HSpace.gap4,
            CappedText(
              child:
                  BlocBuilder<DisciplineActions, ActionState<DisciplineCase>>(
                    builder: (context, s) => HButton.tonal(
                      label: t.resolve,
                      icon: HIcons.check,
                      loading: s.busy,
                      onPressed: s.busy
                          ? null
                          : () => unawaited(_resolve(context, r)),
                    ),
                  ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _resolve(BuildContext context, DisciplineCase r) async {
    final t = Translations.of(context).teacher.discipline;
    final actions = context.read<DisciplineActions>();
    final text = await TextPromptSheet.show(
      context,
      title: t.resolveTitle,
      label: t.resolveLabel,
      send: t.resolve,
      requiredMessage: t.resolveRequired,
    );
    if (text != null) await actions.resolve(r.id, text);
  }
}
