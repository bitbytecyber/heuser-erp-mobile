import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/change_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// "Ask for a subject change", a page sheet: a student the teacher
/// teaches, then (from what the server allows for them) withdraw from the
/// subject or move to another section of it, and a reason for Counselling.
/// Reads [RaiseChangeCubit] and the options `LookupCubit<int, RaiseOptions>`.
class RaiseChangePage extends StatelessWidget {
  /// Creates the page.
  const RaiseChangePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.changes;
    final cubit = context.read<RaiseChangeCubit>();
    final options = context.watch<LookupCubit<int, RaiseOptions>>();
    return FormSheet<ChangeDraft, ChangeRequest>(
      cubit: cubit,
      title: t.formTitle,
      submitLabel: t.submit,
      doneMessage: t.created,
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems : const <ChangeProblem>{};
        final o = switch (options.state) {
          ReadReady(:final value) => value,
          _ => null,
        };
        final held = o?.held ?? const <HeldSubject>[];
        final subject = held.where((h) => h.course == d.course).firstOrNull;
        return [
          HText(t.intro, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          HSpace.gap4,
          HSearchSelect<StudentHit>(
            label: t.student,
            hint: t.studentHint,
            required: true,
            value: d.student == null
                ? null
                : StudentHit(student: d.student!, fullName: d.studentLabel),
            labelOf: (x) => x.fullName,
            subtitleOf: (x) => '${x.stdId} · ${x.program}',
            pageSize: 20,
            fetchPage: cubit.students,
            error: p.contains(ChangeProblem.student) ? t.studentRequired : null,
            labels: HSearchLabels(
              searchHint: tr.common.search,
              noResults: tr.common.noMatches,
              error: tr.common.tryAgainLoad,
              retry: tr.common.retry,
            ),
            onChanged: (x) {
              cubit.edit(
                (y) => ChangeDraft(
                  student: x.student,
                  studentLabel: x.fullName,
                  category: y.category,
                  reason: y.reason,
                ),
              );
              options.load(x.student).ignore();
            },
          ),
          HSpace.gap3,
          ...switch (options.state) {
            null => const <Widget>[],
            ReadLoading() => [_note(t.loadingOptions)],
            ReadFailed(:final failure) => [
              _note(
                '${t.optionsFailed}: ${failureMessage(failure, tr)}',
                danger: true,
              ),
            ],
            ReadReady(value: final o) when !o.enrolled => [
              _note(t.notEnrolled, danger: true),
            ],
            ReadReady(value: final o) when o.openRequest != null => [
              _note(t.openRequest, danger: true),
            ],
            ReadReady(value: final o) when o.held.isEmpty => [
              _note(t.notTaught, danger: true),
            ],
            ReadReady(value: final o) => [
              if (o.phase == 'late') _note(t.lateNote),
              if (o.count <= 3) _note(t.fewSubjects(n: o.count)),
              HSegmented<String>(
                segments: [
                  HSegment(value: 'drop', label: t.kindDrop),
                  HSegment(value: 'teacher', label: t.kindTeacher),
                ],
                value: d.category,
                onChanged: (v) =>
                    cubit.edit((x) => x.copyWith(category: v, toGroup: null)),
              ),
              HSpace.gap3,
              HSelect<int>(
                label: t.subject,
                value: d.course,
                required: true,
                hint: tr.common.choose,
                error: p.contains(ChangeProblem.subject)
                    ? t.subjectRequired
                    : null,
                options: [
                  for (final h in held)
                    HSelectOption(
                      value: h.course,
                      label: h.name,
                      subtitle: h.section,
                    ),
                ],
                onChanged: (v) =>
                    cubit.edit((x) => x.copyWith(course: v, toGroup: null)),
              ),
              if (d.category == 'teacher' && subject != null) ...[
                HSpace.gap3,
                if (subject.sections.isEmpty)
                  _note(t.noSections, danger: true)
                else
                  HSelect<int>(
                    label: t.section,
                    value: d.toGroup,
                    required: true,
                    hint: tr.common.choose,
                    error: p.contains(ChangeProblem.section)
                        ? t.sectionRequired
                        : null,
                    options: [
                      for (final g in subject.sections)
                        HSelectOption(value: g.id, label: g.name),
                    ],
                    onChanged: (v) => cubit.edit((x) => x.copyWith(toGroup: v)),
                  ),
              ],
              HSpace.gap3,
              HTextField(
                initialValue: d.reason,
                label: t.reasonLabel,
                hint: t.reasonHint,
                minLines: 2,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (v) => cubit.edit((x) => x.copyWith(reason: v)),
              ),
            ],
          },
        ];
      },
    );
  }

  static Widget _note(String text, {bool danger = false}) => Padding(
    padding: const EdgeInsets.only(bottom: HSpace.x3),
    child: HText(
      text,
      style: HTextStyle.bodySm,
      tone: danger ? HTextTone.danger : HTextTone.secondary,
    ),
  );
}
