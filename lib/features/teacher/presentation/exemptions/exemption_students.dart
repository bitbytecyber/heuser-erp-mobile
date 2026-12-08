import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_cubits.dart';

/// The students on an exemption being made: each as a removable chip, then
/// "Add a student" (name or ID) and "Add a class" (everyone in it that
/// day).
class ExemptionStudents extends StatelessWidget {
  /// Creates the block.
  const ExemptionStudents({required this.draft, this.error, super.key});

  /// The draft.
  final ExemptionDraft draft;

  /// Why it can't go yet.
  final String? error;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.exemptions;
    final cubit = context.read<ExemptionFormCubit>();
    final labels = HSearchLabels(
      searchHint: tr.common.search,
      noResults: tr.common.noMatches,
      error: tr.common.tryAgainLoad,
      retry: tr.common.retry,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(
          draft.students.isEmpty
              ? t.studentsHeader
              : t.students(n: draft.students.length),
          style: HTextStyle.labelLg,
        ),
        HSpace.gap2,
        if (draft.students.isNotEmpty) ...[
          Wrap(
            spacing: HSpace.x2,
            runSpacing: HSpace.x2,
            children: [
              for (final s in draft.students)
                HChip(
                  s.name,
                  deleteLabel: tr.common.remove,
                  onDelete: () => cubit.removeStudent(s.student),
                ),
            ],
          ),
          HSpace.gap3,
        ],
        HSearchSelect<ExemptStudent>(
          label: t.addStudent,
          hint: t.studentHint,
          value: null,
          labelOf: (x) => x.name,
          subtitleOf: (x) => x.stdId,
          fetchPage: cubit.students,
          labels: labels,
          error: error,
          leadingIcon: HIcons.person,
          onChanged: cubit.addStudent,
        ),
        HSpace.gap3,
        HSearchSelect<ExemptGroup>(
          label: t.addClass,
          hint: t.classHint,
          value: null,
          labelOf: (x) => x.name,
          subtitleOf: (x) => '${x.subject} · ${x.typeLabel}',
          fetchPage: cubit.groups,
          labels: labels,
          leadingIcon: HIcons.school,
          onChanged: (x) => cubit.addGroup(x).ignore(),
        ),
      ],
    );
  }
}
