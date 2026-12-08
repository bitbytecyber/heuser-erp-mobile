import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "Add a commitment", a page sheet: what the student will do, by when,
/// and what happens if they don't. The student is told and has three days
/// to accept or reject it. Closes with the session. Reads
/// [CommitmentFormCubit].
class CommitmentFormPage extends StatelessWidget {
  /// Creates the page.
  const CommitmentFormPage({this.clock = DateTime.now, super.key});

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    final cubit = context.read<CommitmentFormCubit>();
    final now = clock();
    final today = DateTime(now.year, now.month, now.day);
    return FormSheet<CommitmentDraft, CounsellingSession>(
      cubit: cubit,
      title: t.commitTitle,
      submitLabel: t.addCommitment,
      doneMessage: t.committed,
      lead: HText(
        t.commitLead,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems(now) : const <DraftProblem>{};
        return [
          HTextField(
            initialValue: d.what,
            label: t.commitWhat,
            hint: t.commitWhatHint,
            required: true,
            minLines: 2,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            error: p.contains(DraftProblem.text) ? t.commitWhatRequired : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(what: v)),
          ),
          HSpace.gap3,
          HDatePicker(
            label: t.commitDue,
            value: d.dueOn,
            firstDate: today,
            lastDate: today.add(const Duration(days: 180)),
            doneLabel: tr.common.done,
            error: p.contains(DraftProblem.date) ? t.commitDueRequired : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(dueOn: v)),
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.consequence,
            label: t.commitConsequence,
            hint: t.commitConsequenceHint,
            required: true,
            minLines: 2,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            error: p.contains(DraftProblem.consequence)
                ? t.commitConsequenceRequired
                : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(consequence: v)),
          ),
        ];
      },
    );
  }
}
