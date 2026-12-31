import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/clash_card.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_note_fields.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/widgets/counselling_labels.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

/// "Log a session" (one that happened, up to 30 days back), "Propose a
/// session" (a future time, checked against the student's classes) and
/// "Mark held", a page sheet. The student note and the private note are
/// separate fields with who reads each said under it; a Wellness session
/// keeps neither. Closes with the session. Reads [SessionFormCubit].
class SessionFormPage extends StatelessWidget {
  /// Creates the page.
  const SessionFormPage({this.clock = DateTime.now, super.key});

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    final cubit = context.read<SessionFormCubit>();
    final now = clock();
    final today = DateTime(now.year, now.month, now.day);
    final mode = cubit.state.draft.mode;
    return FormSheet<SessionDraft, CounsellingSession>(
      cubit: cubit,
      title: switch (mode) {
        SessionMode.log => t.logTitle,
        SessionMode.propose => t.proposeTitle,
        SessionMode.hold => t.holdTitle,
      },
      submitLabel: switch (mode) {
        SessionMode.log => t.logSubmit,
        SessionMode.propose => t.proposeSubmit,
        SessionMode.hold => t.markHeld,
      },
      doneMessage: switch (mode) {
        SessionMode.log => t.logged,
        SessionMode.propose => t.proposed,
        SessionMode.hold => t.held,
      },
      lead: HText(cubit.state.draft.studentLabel, style: HTextStyle.titleMd),
      fields: (context, s) {
        final d = s.draft;
        final p = s.checked ? d.problems(clock()) : const <SessionProblem>{};
        String? err(SessionProblem x, String m) => p.contains(x) ? m : null;
        void edit(
          SessionDraft Function(SessionDraft) f, {
          bool recheck = false,
        }) {
          cubit.edit(f);
          if (recheck) unawaited(cubit.recheck());
        }

        return [
          if (mode != SessionMode.hold) ...[
            HText(t.type, style: HTextStyle.labelLg),
            HSpace.gap1,
            // Three equal segments truncate at large text; chips wrap.
            if (MediaQuery.textScalerOf(context).scale(1) > 1.3)
              Wrap(
                spacing: HSpace.x2,
                runSpacing: HSpace.x2,
                children: [
                  for (final k in sessionKinds)
                    HChip(
                      kindLabel(context, k),
                      selected: d.kind == k,
                      onTap: () => edit((x) => x.copyWith(kind: k)),
                    ),
                ],
              )
            else
              HSegmented<String>(
                value: d.kind,
                segments: [
                  for (final k in sessionKinds)
                    HSegment(value: k, label: kindLabel(context, k)),
                ],
                onChanged: (v) => edit((x) => x.copyWith(kind: v)),
              ),
            HSpace.gap3,
            HTextField(
              initialValue: d.topic,
              label: t.topic,
              hint: t.topicHint,
              maxLength: 120,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (v) => edit((x) => x.copyWith(topic: v)),
            ),
            HSpace.gap3,
          ],
          if (mode == SessionMode.propose) ...[
            HDatePicker(
              label: t.day,
              value: d.day,
              firstDate: today,
              lastDate: today.add(const Duration(days: 120)),
              doneLabel: tr.common.done,
              helper: d.day?.weekday == DateTime.sunday ? t.sunday : null,
              error: err(SessionProblem.scheduledAt, t.timeRequired),
              onChanged: (v) => edit((x) => x.copyWith(day: v), recheck: true),
            ),
            HSpace.gap3,
            HTimePicker(
              label: t.time,
              value: d.hour == null
                  ? null
                  : (hour: d.hour!, minute: d.minute ?? 0),
              doneLabel: tr.common.done,
              onChanged: (v) => edit(
                (x) => x.copyWith(hour: v.hour, minute: v.minute),
                recheck: true,
              ),
            ),
            HSpace.gap3,
            HTextField(
              initialValue: d.duration,
              label: t.duration,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              error: err(SessionProblem.duration, t.durationInvalid),
              onChanged: (v) =>
                  edit((x) => x.copyWith(duration: v), recheck: true),
            ),
            HSpace.gap3,
            HTextField(
              initialValue: d.place,
              label: t.place,
              hint: t.placeHint,
              maxLength: 120,
              onChanged: (v) => edit((x) => x.copyWith(place: v)),
            ),
            HSpace.gap3,
            ClashCard(
              check: cubit.check,
              acknowledged: d.acknowledgeClash,
              mustConfirm: s.checked && cubit.unconfirmedClash,
              onAcknowledge: (v) =>
                  edit((x) => x.copyWith(acknowledgeClash: v)),
            ),
          ] else ...[
            HDatePicker(
              label: t.heldOn,
              value: d.heldOn,
              firstDate: today.subtract(const Duration(days: backdateDays)),
              lastDate: today,
              doneLabel: tr.common.done,
              helper: t.heldOnHelp,
              error: err(SessionProblem.heldOn, t.heldOnInvalid),
              onChanged: (v) => edit((x) => x.copyWith(heldOn: v)),
            ),
            HSpace.gap3,
            SessionNoteFields(
              draft: d,
              onStudentNote: (v) => edit((x) => x.copyWith(studentNote: v)),
              onPrivateNote: (v) => edit((x) => x.copyWith(privateNote: v)),
            ),
            HSpace.gap3,
            HDatePicker(
              label: t.followUp,
              value: d.followUpOn,
              firstDate: today,
              lastDate: today.add(const Duration(days: 180)),
              doneLabel: tr.common.done,
              helper: t.optional,
              onChanged: (v) => edit((x) => x.copyWith(followUpOn: v)),
            ),
          ],
        ];
      },
    );
  }
}
