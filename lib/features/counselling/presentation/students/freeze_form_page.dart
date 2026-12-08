import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "Freeze the portal", a page sheet. It says first what a freeze is: the
/// student can still sign in but sees only "Please see your counsellor"
/// until it is lifted; classes, the gate and the parent portal are not
/// affected. The reason is internal (counselling, the Head of Academics
/// and the Dean), never shown to the student. Sending asks once more,
/// naming the student. Closes with the freeze. Reads [FreezeFormCubit].
class FreezeFormPage extends StatelessWidget {
  /// Creates the page for [name].
  const FreezeFormPage({
    required this.name,
    this.clock = DateTime.now,
    super.key,
  });

  /// The student's name.
  final String name;

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    final cubit = context.read<FreezeFormCubit>();
    final now = clock();
    final today = DateTime(now.year, now.month, now.day);
    return FormSheet<FreezeDraft, FreezeMark>(
      cubit: cubit,
      title: t.freezeFormTitle,
      submitLabel: t.freezePortal,
      doneMessage: t.done['frozen'] ?? '',
      lead: HCard(
        elevation: HCardElevation.flat,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HText(t.freezeWhatTitle(name: name), style: HTextStyle.titleSm),
            HSpace.gap2,
            HText(t.freezeStudentSees),
            HSpace.gap2,
            HText(
              t.freezeNotAffected,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          ],
        ),
      ),
      confirm: (context, d) => HDialog.confirm(
        context,
        title: t.freezeConfirmTitle(name: name),
        message: t.freezeConfirmMessage,
        confirmLabel: t.freezePortal,
        cancelLabel: tr.common.cancel,
        destructive: true,
        icon: HIcons.lock,
      ),
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems(now) : const <DraftProblem>{};
        return [
          HTextField(
            initialValue: d.reason,
            label: t.freezeReason,
            helper: t.freezeReasonWho,
            required: true,
            minLines: 3,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            error: p.contains(DraftProblem.text)
                ? t.freezeReasonRequired
                : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(reason: v)),
          ),
          HSpace.gap3,
          HDatePicker(
            label: t.reviewDate,
            value: d.reviewOn,
            firstDate: today.add(const Duration(days: 1)),
            lastDate: today.add(const Duration(days: 180)),
            doneLabel: tr.common.done,
            helper: t.reviewHelp,
            error: p.contains(DraftProblem.date) ? t.reviewInvalid : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(reviewOn: v)),
          ),
        ];
      },
    );
  }
}
