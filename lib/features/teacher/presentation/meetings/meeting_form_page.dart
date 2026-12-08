import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_labels.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// "Invite parents to a meeting", a page sheet: one of the teacher's
/// students, which of their guardians to invite (all by default), the
/// reason, a subject and message, and a proposed time. Reads
/// [MeetingFormCubit] and the guardians `LookupCubit`.
class MeetingFormPage extends StatelessWidget {
  /// Creates the page.
  const MeetingFormPage({this.clock = DateTime.now, super.key});

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.meetings;
    final cubit = context.read<MeetingFormCubit>();
    final guardians = context.watch<LookupCubit<int, List<GuardianContact>>>();
    final now = clock();
    return BlocListener<
      LookupCubit<int, List<GuardianContact>>,
      ReadState<List<GuardianContact>>?
    >(
      // Everyone linked is invited until the teacher says otherwise.
      listener: (context, s) {
        if (s case ReadReady(:final value)) {
          cubit.edit(
            (d) => d.copyWith(guardians: {for (final g in value) g.guardianId}),
          );
        }
      },
      child: FormSheet<MeetingDraft, PtmRequest>(
        cubit: cubit,
        title: t.formTitle,
        submitLabel: t.submit,
        doneMessage: t.created,
        fields: (context, s) {
          final d = s.draft;
          final p = s.checked ? d.problems : const <MeetingProblem>{};
          String? err(MeetingProblem x, String m) => p.contains(x) ? m : null;
          return [
            HText(t.intro, style: HTextStyle.bodySm, tone: HTextTone.secondary),
            HSpace.gap4,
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
              error: err(MeetingProblem.student, t.studentRequired),
              labels: HSearchLabels(
                searchHint: tr.common.search,
                noResults: tr.common.noMatches,
                error: tr.common.tryAgainLoad,
                retry: tr.common.retry,
              ),
              onChanged: (x) {
                cubit.edit(
                  (y) => y.copyWith(
                    student: x.id,
                    studentLabel: x.fullName,
                    guardians: const {},
                  ),
                );
                guardians.load(x.id).ignore();
              },
            ),
            HSpace.gap3,
            ...switch (guardians.state) {
              null => const <Widget>[],
              ReadLoading() => [
                HText(t.loadingGuardians, style: HTextStyle.bodySm),
              ],
              // The server lists only a student the teacher teaches.
              ReadFailed(failure: NotFound()) => [
                HText(
                  t.notYourStudent,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.danger,
                ),
              ],
              ReadFailed(:final failure) => [
                HText(
                  failureMessage(failure, tr),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.danger,
                ),
              ],
              ReadReady(:final value) when value.isEmpty => [
                HText(
                  t.noGuardians,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.danger,
                ),
              ],
              ReadReady(:final value) => [
                HText(t.guardians, style: HTextStyle.labelLg),
                for (final g in value)
                  HCheckbox(
                    value: d.guardians.contains(g.guardianId),
                    label: g.fullName,
                    description: g.relationship,
                    onChanged: (on) => cubit.edit(
                      (x) => x.copyWith(
                        guardians: on
                            ? {...x.guardians, g.guardianId}
                            : ({...x.guardians}..remove(g.guardianId)),
                      ),
                    ),
                  ),
                if (p.contains(MeetingProblem.guardians))
                  HText(
                    t.guardiansRequired,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.danger,
                  ),
              ],
            },
            HSpace.gap3,
            HSelect<String>(
              label: t.reason,
              value: d.action,
              options: [
                for (final k in meetingActions)
                  HSelectOption(value: k, label: actionLabel(context, k)),
              ],
              onChanged: (v) => cubit.edit((x) => x.copyWith(action: v)),
            ),
            HSpace.gap3,
            HTextField(
              initialValue: d.subject,
              label: t.subject,
              hint: t.subjectHint,
              required: true,
              textCapitalization: TextCapitalization.sentences,
              error: err(MeetingProblem.subject, t.subjectRequired),
              onChanged: (v) => cubit.edit((x) => x.copyWith(subject: v)),
            ),
            HSpace.gap3,
            HTextField(
              initialValue: d.message,
              label: t.message,
              hint: t.messageHint,
              required: true,
              minLines: 3,
              maxLines: 6,
              textCapitalization: TextCapitalization.sentences,
              error: err(MeetingProblem.message, t.messageRequired),
              onChanged: (v) => cubit.edit((x) => x.copyWith(message: v)),
            ),
            HSpace.gap3,
            HDatePicker(
              label: t.when,
              helper: t.whenHint,
              value: d.at,
              firstDate: DateTime(now.year, now.month, now.day),
              lastDate: now.add(const Duration(days: 120)),
              doneLabel: tr.common.done,
              onChanged: (v) => cubit.edit(
                (x) => x.copyWith(
                  at: DateTime(
                    v.year,
                    v.month,
                    v.day,
                    x.at?.hour ?? 14,
                    x.at?.minute ?? 0,
                  ),
                ),
              ),
            ),
            if (d.at != null) ...[
              HSpace.gap3,
              HTimePicker(
                label: t.when,
                value: (hour: d.at!.hour, minute: d.at!.minute),
                doneLabel: tr.common.done,
                onChanged: (v) => cubit.edit(
                  (x) => x.copyWith(
                    at: DateTime(
                      x.at!.year,
                      x.at!.month,
                      x.at!.day,
                      v.hour,
                      v.minute,
                    ),
                  ),
                ),
              ),
            ],
          ];
        },
      ),
    );
  }
}
