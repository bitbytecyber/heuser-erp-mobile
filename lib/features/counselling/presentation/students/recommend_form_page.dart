import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "Recommend to the Head of Academics", a page sheet: probation or a
/// suspension, and why. The counsellor never imposes either; the Head of
/// Academics decides and the counsellor is told. Closes with the
/// recommendation. Reads [RecommendFormCubit].
class RecommendFormPage extends StatelessWidget {
  /// Creates the page for [name].
  const RecommendFormPage({required this.name, super.key});

  /// The student's name.
  final String name;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final cubit = context.read<RecommendFormCubit>();
    return FormSheet<RecommendDraft, Recommendation>(
      cubit: cubit,
      title: t.recommendTitle,
      submitLabel: t.recommendSubmit,
      doneMessage: t.done['recommended'] ?? '',
      lead: HText(
        t.recommendLead(name: name),
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems() : const <DraftProblem>{};
        return [
          HText(t.recommendWants, style: HTextStyle.labelLg),
          HSpace.gap1,
          for (final w in const ['probation', 'suspension'])
            HRadio<String>(
              value: w,
              groupValue: d.wants,
              label: t.wants[w] ?? w,
              onChanged: (v) => cubit.edit((x) => x.copyWith(wants: v)),
            ),
          HSpace.gap3,
          HTextField(
            initialValue: d.reason,
            label: t.recommendReason,
            required: true,
            minLines: 3,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            error: p.contains(DraftProblem.text)
                ? t.recommendReasonRequired
                : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(reason: v)),
          ),
        ];
      },
    );
  }
}
