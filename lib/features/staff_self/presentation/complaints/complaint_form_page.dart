import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_complaint.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/complaint_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/presentation/staff_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// "File a complaint" (HR), a page sheet: who is making it, who it is
/// about (one or more, never the complainant), the category, what happened
/// and, optionally, when. Closes with the complaint. Reads
/// [ComplaintFormCubit] and `ReadCubit<ComplaintOptions>`.
class ComplaintFormPage extends StatelessWidget {
  /// Creates the page.
  const ComplaintFormPage({this.clock = DateTime.now, super.key});

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.staff.complaints;
    final cubit = context.read<ComplaintFormCubit>();
    final today = clock();
    final labels = HSearchLabels(
      searchHint: tr.common.search,
      noResults: tr.common.noMatches,
      error: tr.common.tryAgainLoad,
      retry: tr.common.retry,
    );
    return FormSheet<ComplaintDraft, StaffComplaint>(
      cubit: cubit,
      title: t.formTitle,
      submitLabel: t.file,
      doneMessage: t.filedToast,
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems(today) : const <ComplaintProblem>{};
        return [
          BlocBuilder<ReadCubit<ComplaintOptions>, ReadState<ComplaintOptions>>(
            builder: (context, o) => switch (o) {
              ReadLoading() => HText(
                t.loadingPeople,
                tone: HTextTone.secondary,
              ),
              ReadFailed(:final failure) => HText(
                failureMessage(failure, tr),
                tone: HTextTone.danger,
              ),
              ReadReady(:final value) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _PersonPicker(
                    label: t.complainant,
                    labels: labels,
                    people: value.employees,
                    value: d.complainant == null
                        ? null
                        : StaffPerson(
                            id: d.complainant!,
                            name: d.complainantName,
                          ),
                    error: p.contains(ComplaintProblem.complainant)
                        ? t.complainantRequired
                        : null,
                    onPick: (x) => cubit.edit(
                      (y) => y.copyWith(
                        complainant: x.id,
                        complainantName: x.name,
                      ),
                    ),
                  ),
                  HSpace.gap3,
                  _PersonPicker(
                    label: t.about,
                    labels: labels,
                    people: value.employees,
                    hint: t.addPerson,
                    error: p.contains(ComplaintProblem.subjects)
                        ? t.subjectsRequired
                        : null,
                    onPick: (x) => cubit.edit(
                      (y) =>
                          y.copyWith(subjects: {...y.subjects, x.id: x.name}),
                    ),
                  ),
                  if (d.subjects.isNotEmpty) ...[
                    HSpace.gap2,
                    Wrap(
                      spacing: HSpace.x2,
                      runSpacing: HSpace.x2,
                      children: [
                        for (final e in d.subjects.entries)
                          HChip(
                            e.value,
                            deleteLabel: t.remove,
                            onDelete: () => cubit.edit(
                              (y) => y.copyWith(
                                subjects: {...y.subjects}..remove(e.key),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                  HSpace.gap3,
                  HSelect<String>(
                    label: t.category,
                    value: d.category,
                    options: [
                      for (final c in value.complaintCategories)
                        HSelectOption(value: c.value, label: c.label),
                    ],
                    onChanged: (v) =>
                        cubit.edit((y) => y.copyWith(category: v)),
                  ),
                ],
              ),
            },
          ),
          HSpace.gap3,
          HTextField(
            initialValue: d.description,
            label: t.description,
            required: true,
            minLines: 3,
            maxLines: 8,
            textCapitalization: TextCapitalization.sentences,
            error: p.contains(ComplaintProblem.description)
                ? t.descriptionRequired
                : null,
            onChanged: (v) => cubit.edit((y) => y.copyWith(description: v)),
          ),
          HSpace.gap3,
          HDatePicker(
            label: t.incidentOn,
            value: d.incidentOn,
            firstDate: today.subtract(const Duration(days: 365)),
            lastDate: today,
            doneLabel: tr.common.done,
            helper: t.optional,
            error: p.contains(ComplaintProblem.date) ? t.dateInvalid : null,
            onChanged: (v) => cubit.edit((y) => y.copyWith(incidentOn: v)),
          ),
        ];
      },
    );
  }
}

class _PersonPicker extends StatelessWidget {
  const _PersonPicker({
    required this.label,
    required this.labels,
    required this.people,
    required this.onPick,
    this.value,
    this.hint,
    this.error,
  });

  final String label;
  final HSearchLabels labels;
  final List<StaffPerson> people;
  final ValueChanged<StaffPerson> onPick;
  final StaffPerson? value;
  final String? hint;
  final String? error;

  @override
  Widget build(BuildContext context) => HSearchSelect<StaffPerson>(
    label: label,
    hint: hint ?? Translations.of(context).staff.complaints.pickPerson,
    required: true,
    value: value,
    labelOf: (x) => x.name,
    subtitleOf: (x) => [
      x.designation,
      x.department,
    ].where((s) => s.isNotEmpty).toSet().join(' · '),
    pageSize: 25,
    fetchPage: (q, offset) async {
      final query = q.trim().toLowerCase();
      final hits = [
        for (final x in people)
          if (query.isEmpty || x.name.toLowerCase().contains(query)) x,
      ];
      return hits.skip(offset).take(25).toList();
    },
    error: error,
    labels: labels,
    onChanged: onPick,
  );
}
