import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/file_source_sheet.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/leave/leave_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/discard_guard.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';

/// "Ask for leave" as a page sheet: the dates (tomorrow at the earliest), a
/// reason and an optional document. Closes with the request once sent.
/// Reads [LeaveFormCubit].
class LeaveFormPage extends StatelessWidget {
  /// Creates the page.
  const LeaveFormPage({required this.now, this.reasonHint, super.key});

  /// The reason field's hint ("Why Minahil needs the leave" for a parent).
  final String? reasonHint;

  /// Today, for the earliest date.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final l = t.student.leave;
    final cubit = context.read<LeaveFormCubit>();
    final s = context.watch<LeaveFormCubit>().state;
    String? error(String field) {
      final p = s.problems[field];
      if (p != null) {
        return switch (p) {
          LeaveFormProblem.pickDates => l.pickDates,
          LeaveFormProblem.tooSoon => l.tooSoon,
          LeaveFormProblem.endBeforeStart => l.endBeforeStart,
          LeaveFormProblem.reasonRequired => l.reasonRequired,
          LeaveFormProblem.reasonTooLong => l.reasonTooLong,
          LeaveFormProblem.documentTooLarge => l.documentTooLarge,
        };
      }
      return s.serverErrors[field];
    }

    final earliest = earliestLeaveDay(now);
    final general =
        s.serverErrors[''] ??
        (s.failure == null ? null : failureMessage(s.failure!, t));
    final doc = s.document;
    return BlocListener<LeaveFormCubit, LeaveFormState>(
      listenWhen: (a, b) => a.sent == null && b.sent != null,
      listener: (context, s) {
        unawaited(HHaptics.success());
        Navigator.of(context).pop(s.sent);
      },
      child: DiscardGuard(
        dirty:
            s.sent == null &&
            (s.start != null ||
                s.end != null ||
                s.reason.trim().isNotEmpty ||
                s.document != null),
        child: HScaffold(
          appBar: HAppBar(
            title: l.formTitle,
            showBack: false,
            leading: HIconButton(
              icon: HIcons.close,
              semanticsLabel: t.common.cancel,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
          body: ListView(
            padding: HSpace.page,
            children: [
              HText(l.formNote, tone: HTextTone.secondary),
              HSpace.gap4,
              HDatePicker(
                label: l.from,
                value: s.start,
                firstDate: earliest,
                initialDate: s.start ?? earliest,
                lastDate: DateTime(now.year + 1, now.month, now.day),
                required: true,
                doneLabel: t.common.done,
                error: error('start_date'),
                onChanged: cubit.startChanged,
              ),
              HSpace.gap3,
              HDatePicker(
                label: l.to,
                value: s.end,
                firstDate: s.start ?? earliest,
                initialDate: s.end ?? s.start ?? earliest,
                lastDate: DateTime(now.year + 1, now.month, now.day),
                doneLabel: t.common.done,
                error: error('end_date'),
                onChanged: cubit.endChanged,
              ),
              HSpace.gap3,
              HTextField(
                label: l.reason,
                hint: reasonHint ?? l.reasonHint,
                required: true,
                maxLines: 4,
                minLines: 2,
                maxLength: leaveReasonMax,
                error: error('reason'),
                onChanged: cubit.reasonChanged,
              ),
              HSpace.gap3,
              HText(l.document, style: HTextStyle.labelMd),
              HSpace.gap2,
              if (doc == null)
                HButton.outline(
                  label: l.addDocument,
                  icon: HIcons.attach,
                  onPressed: () async {
                    final source = await FileSourceSheet.show(context);
                    if (source != null) await cubit.pickDocument(source);
                  },
                )
              else
                Row(
                  children: [
                    const HIcon(HIcons.file, tone: HTextTone.secondary),
                    HSpace.hgap2,
                    Expanded(child: HText(doc.name, maxLines: 1)),
                    HButton.ghost(
                      label: l.removeDocument,
                      size: HButtonSize.sm,
                      onPressed: cubit.removeDocument,
                    ),
                  ],
                ),
              if (error('document') case final e?) ...[
                HSpace.gap1,
                HText(e, style: HTextStyle.bodySm, tone: HTextTone.danger),
              ],
              if (general != null && general.isNotEmpty) ...[
                HSpace.gap4,
                HText(general, tone: HTextTone.danger),
              ],
            ],
          ),
          bottomBar: Padding(
            padding: const EdgeInsets.all(HSpace.gutter),
            child: HButton.filled(
              label: l.send,
              size: HButtonSize.lg,
              loading: s.sending,
              onPressed: s.sending ? null : () => unawaited(cubit.submit()),
            ),
          ),
        ),
      ),
    );
  }
}
