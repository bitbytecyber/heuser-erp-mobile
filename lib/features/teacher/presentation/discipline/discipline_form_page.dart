import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_labels.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "New discipline record", a page sheet: the student (one of the
/// teacher's), the date (not after today), category, severity, who sees it
/// (staff only by default; public tells the guardians), points, what
/// happened and, optionally, what was done. Closes with the record. Reads
/// [DisciplineFormCubit].
class DisciplineFormPage extends StatelessWidget {
  /// Creates the page.
  const DisciplineFormPage({this.clock = DateTime.now, super.key});

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.discipline;
    final cubit = context.read<DisciplineFormCubit>();
    final today = clock();
    return FormSheet<DisciplineDraft, DisciplineCase>(
      cubit: cubit,
      title: t.formTitle,
      submitLabel: t.submit,
      doneMessage: t.created,
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems(today) : const <DisciplineProblem>{};
        String? err(DisciplineProblem x, String m) => p.contains(x) ? m : null;
        return [
          HSearchSelect<StudentPick>(
            label: t.student,
            hint: t.studentHint,
            required: true,
            value: d.student == null
                ? null
                : StudentPick(id: d.student!, fullName: d.studentLabel),
            labelOf: (x) => x.fullName,
            subtitleOf: (x) => x.stdId,
            pageSize: 25,
            fetchPage: cubit.students,
            error: err(DisciplineProblem.student, t.studentRequired),
            labels: HSearchLabels(
              searchHint: tr.common.search,
              noResults: tr.common.noMatches,
              error: tr.common.tryAgainLoad,
              retry: tr.common.retry,
            ),
            onChanged: (x) => cubit.edit(
              (y) => y.copyWith(student: x.id, studentLabel: x.fullName),
            ),
          ),
          HSpace.gap3,
          HDatePicker(
            label: t.date,
            value: d.date,
            lastDate: today,
            firstDate: today.subtract(const Duration(days: 365)),
            doneLabel: tr.common.done,
            error: err(DisciplineProblem.date, t.dateRequired),
            onChanged: (v) => cubit.edit((x) => x.copyWith(date: v)),
          ),
          HSpace.gap3,
          HSelect<String>(
            label: t.category,
            value: d.category,
            options: [
              for (final k in disciplineCategories)
                HSelectOption(value: k, label: categoryLabel(context, k)),
            ],
            onChanged: (v) => cubit.edit((x) => x.copyWith(category: v)),
          ),
          HSpace.gap3,
          HText(t.severity, style: HTextStyle.labelLg),
          HSpace.gap1,
          Wrap(
            spacing: HSpace.x2,
            runSpacing: HSpace.x2,
            children: [
              for (final k in disciplineSeverities)
                HChip(
                  severityLabel(context, k),
                  selected: d.severity == k,
                  onTap: () => cubit.edit((x) => x.copyWith(severity: k)),
                ),
            ],
          ),
          HSpace.gap3,
          HText(t.visibility, style: HTextStyle.labelLg),
          HSpace.gap1,
          HRadio<String>(
            value: 'internal',
            groupValue: d.visibility,
            label: t.visibilityInternal,
            description: t.visibilityInternalNote,
            onChanged: (v) => cubit.edit((x) => x.copyWith(visibility: v)),
          ),
          HRadio<String>(
            value: 'public',
            groupValue: d.visibility,
            label: t.visibilityPublic,
            description: t.visibilityPublicNote,
            onChanged: (v) => cubit.edit((x) => x.copyWith(visibility: v)),
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.points,
            label: t.pointsLabel,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            error: err(DisciplineProblem.points, t.pointsInvalid),
            onChanged: (v) => cubit.edit((x) => x.copyWith(points: v)),
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.description,
            label: t.description,
            hint: t.descriptionHint,
            required: true,
            minLines: 3,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            error: err(DisciplineProblem.description, t.descriptionRequired),
            onChanged: (v) => cubit.edit((x) => x.copyWith(description: v)),
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.actionTaken,
            label: t.actionTaken,
            hint: t.actionHint,
            minLines: 2,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (v) => cubit.edit((x) => x.copyWith(actionTaken: v)),
          ),
        ];
      },
    );
  }
}
