import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/quiz_options.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "Declare a quiz", a page sheet (§31): the subject, the sections (only
/// the teacher's own), the cycle, a date after today and the total marks.
/// Closes with the new sitting's id. Reads `DraftFormCubit<QuizDraft, int>`.
class QuizFormPage extends StatelessWidget {
  /// Creates the page over [options].
  const QuizFormPage({
    required this.options,
    this.clock = DateTime.now,
    super.key,
  });

  /// The subjects, sections and cycles the teacher may use (`null` while
  /// they load).
  final QuizOptions? options;

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.quiz;
    final cubit = context.read<DraftFormCubit<QuizDraft, int>>();
    final today = clock();
    return FormSheet<QuizDraft, int>(
      cubit: cubit,
      title: t.title,
      submitLabel: t.submit,
      doneMessage: t.declared,
      fields: (context, s) {
        final options = this.options;
        if (options == null) {
          return [HText(tr.common.loading, tone: HTextTone.secondary)];
        }
        final d = s.draft;
        final problems = s.checked ? d.problems(today) : const <QuizProblem>{};
        final subject = options.subjects
            .where((x) => x.id == d.course)
            .firstOrNull;
        return [
          HText(t.intro, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          HSpace.gap4,
          if (options.quiz == null) HText(t.noQuiz, tone: HTextTone.danger),
          HSelect<int>(
            label: t.subject,
            value: d.course,
            required: true,
            hint: tr.common.choose,
            error: problems.contains(QuizProblem.subject)
                ? t.subjectRequired
                : null,
            options: [
              for (final x in options.subjects)
                HSelectOption(value: x.id, label: x.name),
            ],
            onChanged: (v) =>
                cubit.edit((x) => x.copyWith(course: v, groups: const {})),
          ),
          if (subject != null) ...[
            HSpace.gap3,
            HText(t.sections, style: HTextStyle.labelLg),
            HSpace.gap1,
            for (final g in subject.sections)
              HCheckbox(
                value: d.groups.contains(g.id),
                label: g.name,
                onChanged: (on) => cubit.edit(
                  (x) => x.copyWith(
                    groups: on
                        ? {...x.groups, g.id}
                        : ({...x.groups}..remove(g.id)),
                  ),
                ),
              ),
            if (problems.contains(QuizProblem.sections))
              HText(
                t.sectionsRequired,
                style: HTextStyle.bodySm,
                tone: HTextTone.danger,
              ),
          ],
          HSpace.gap3,
          HSelect<int>(
            label: t.cycle,
            value: d.cycle,
            required: true,
            hint: tr.common.choose,
            error: problems.contains(QuizProblem.cycle)
                ? t.cycleRequired
                : null,
            options: [
              for (final c in options.cycles)
                HSelectOption(value: c.id, label: c.title),
            ],
            onChanged: (v) => cubit.edit((x) => x.copyWith(cycle: v)),
          ),
          HSpace.gap3,
          HDatePicker(
            label: t.date,
            value: d.date,
            firstDate: DateTime(today.year, today.month, today.day + 1),
            lastDate: today.add(const Duration(days: 365)),
            doneLabel: tr.common.done,
            error: problems.contains(QuizProblem.date) ? t.dateRequired : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(date: v)),
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.maxMarks,
            label: t.maxMarks,
            required: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
            ],
            error: problems.contains(QuizProblem.maxMarks)
                ? t.maxRequired
                : null,
            onChanged: (v) => cubit.edit((x) => x.copyWith(maxMarks: v)),
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.title,
            label: t.titleLabel,
            hint: t.titleHint,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (v) => cubit.edit((x) => x.copyWith(title: v)),
          ),
        ];
      },
    );
  }
}
