import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_preview.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_students.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "Pull students out", a page sheet: what for (one of the Issuer's
/// departments and its category, and a note), the day and window, off
/// campus for a trip, the students (one by one or a whole class), and a
/// check of the classes they would miss (an assessment in the window needs
/// "Pull them out anyway"). Reads [ExemptionFormCubit].
class ExemptionFormPage extends StatelessWidget {
  /// Creates the page over the Issuer's [options].
  const ExemptionFormPage({
    required this.options,
    this.optionsFailed = false,
    this.clock = DateTime.now,
    super.key,
  });

  /// The departments and categories the caller issues for (`null` while
  /// they load).
  final ExemptionOptions? options;

  /// They could not be read.
  final bool optionsFailed;

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.exemptions;
    final cubit = context.read<ExemptionFormCubit>();
    final today = clock();
    return FormSheet<ExemptionDraft, Exemption>(
      cubit: cubit,
      title: t.formTitle,
      submitLabel: t.submit,
      doneMessage: t.created,
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems(today) : const <ExemptionProblem>{};
        String? err(ExemptionProblem x, String m) => p.contains(x) ? m : null;
        final options = this.options;
        if (options == null || options.departments.isEmpty) {
          return [
            HText(
              optionsFailed
                  ? t.loadOptionsFailed
                  : (options == null ? tr.common.loading : t.noDepartment),
              tone: options == null && !optionsFailed
                  ? HTextTone.secondary
                  : HTextTone.danger,
            ),
          ];
        }
        final stacked = MediaQuery.textScalerOf(context).scale(1) > 1.3;
        final dept = options.departments
            .where((x) => x.id == d.department)
            .firstOrNull;
        return [
          HSelect<int>(
            label: t.department,
            value: d.department,
            required: true,
            hint: tr.common.choose,
            options: [
              for (final x in options.departments)
                HSelectOption(value: x.id, label: x.name),
            ],
            onChanged: (v) =>
                cubit.edit((x) => x.copyWith(department: v, category: null)),
          ),
          HSpace.gap3,
          HSelect<int>(
            label: t.category,
            value: d.category,
            required: true,
            enabled: dept != null,
            hint: tr.common.choose,
            error: err(ExemptionProblem.reason, t.reasonRequired),
            options: [
              for (final c in dept?.categories ?? const <Named>[])
                HSelectOption(value: c.id, label: c.name),
            ],
            onChanged: (v) => cubit.edit((x) => x.copyWith(category: v)),
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.note,
            label: t.note,
            hint: t.noteHint,
            required: true,
            maxLength: 255,
            textCapitalization: TextCapitalization.sentences,
            error: err(ExemptionProblem.note, t.noteRequired),
            onChanged: (v) => cubit.edit((x) => x.copyWith(note: v)),
          ),
          HSpace.gap3,
          HDatePicker(
            label: t.date,
            value: d.date,
            firstDate: DateTime(today.year, today.month, today.day),
            lastDate: today.add(const Duration(days: 180)),
            doneLabel: tr.common.done,
            error: err(ExemptionProblem.date, t.dateRequired),
            onChanged: (v) => cubit.edit(
              (x) => x.copyWith(date: v, acknowledgeClashes: false),
            ),
          ),
          HSpace.gap3,
          Flex(
            // Side by side; one above the other at large text.
            direction: stacked ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: stacked
                ? CrossAxisAlignment.stretch
                : CrossAxisAlignment.start,
            children: [
              _fit(
                context,
                _time(
                  context,
                  t.from,
                  d.startsAt,
                  (m) => cubit.edit((x) => x.withStart(m)),
                ),
              ),
              HSpace.hgap3,
              _fit(
                context,
                _time(
                  context,
                  t.to,
                  d.endsAt,
                  (m) => cubit.edit(
                    (x) => x.copyWith(endsAt: m, acknowledgeClashes: false),
                  ),
                ),
              ),
            ],
          ),
          if (p.contains(ExemptionProblem.window))
            HText(
              t.windowRequired,
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          if (options.canOffCampus) ...[
            HSpace.gap3,
            HSwitch(
              value: d.offCampus,
              label: t.offCampusLabel,
              description: t.offCampusNote,
              onChanged: (v) => cubit.edit((x) => x.copyWith(offCampus: v)),
            ),
          ],
          HSpace.gap4,
          ExemptionStudents(
            draft: d,
            error: err(ExemptionProblem.students, t.studentsRequired),
          ),
          HSpace.gap3,
          ExemptionPreviewCard(draft: d),
        ];
      },
    );
  }

  Widget _fit(BuildContext context, Widget child) =>
      MediaQuery.textScalerOf(context).scale(1) > 1.3
      ? Padding(
          padding: const EdgeInsets.only(bottom: HSpace.x3),
          child: child,
        )
      : Expanded(child: child);

  Widget _time(
    BuildContext context,
    String label,
    int? minutes,
    void Function(int m) onChanged,
  ) => HTimePicker(
    label: label,
    value: minutes == null ? null : (hour: minutes ~/ 60, minute: minutes % 60),
    doneLabel: Translations.of(context).common.done,
    onChanged: (v) => onChanged(v.hour * 60 + v.minute),
  );
}
