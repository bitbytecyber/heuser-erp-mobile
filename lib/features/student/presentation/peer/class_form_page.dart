import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/class_form_cubit.dart';

/// "New Peer Learning class", a page sheet: the subject (an approved post),
/// title, period and room from the page's own lists, the first date and an
/// optional weekly end, and places. The server's refusal (a room taken, a
/// clash with the tutor's own class) shows under the form in its words.
/// Reads [ClassFormCubit]; closes with the created class.
class ClassFormPage extends StatelessWidget {
  /// Creates the page.
  const ClassFormPage({required this.peer, required this.now, super.key});

  /// The page payload (approved subjects, periods, rooms, last day).
  final StudentPeer peer;

  /// Today, for the date pickers.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.peer;
    final cubit = context.read<ClassFormCubit>();
    final s = context.watch<ClassFormCubit>().state;
    String? error(String field) => switch (s.problems[field]) {
      null => null,
      ClassFormProblem.pickSubject => t.pickSubject,
      ClassFormProblem.needsTitle => t.needsTitle,
      ClassFormProblem.pickPeriod => t.pickPeriod,
      ClassFormProblem.pickRoom => t.pickRoom,
      ClassFormProblem.pickDate => t.pickDate,
      ClassFormProblem.endBeforeStart => t.endBeforeStart,
      ClassFormProblem.badCapacity => t.badCapacity,
      ClassFormProblem.overRoom => t.overRoom,
    };
    final today = DateTime(now.year, now.month, now.day);
    final last =
        DateTime.tryParse(peer.lastDay ?? '') ??
        DateTime(now.year + 1, now.month, now.day);
    final approved = approvedTutoring(peer.approvals);
    final general =
        s.serverError ??
        (s.failure == null ? null : failureMessage(s.failure!, tr));
    return BlocListener<ClassFormCubit, ClassFormState>(
      listenWhen: (a, b) => a.created == null && b.created != null,
      listener: (context, s) => Navigator.of(context).pop(s.created),
      child: HScaffold(
        appBar: HAppBar(
          title: t.formTitle,
          showBack: false,
          leading: HIconButton(
            icon: HIcons.close,
            semanticsLabel: tr.common.cancel,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: ListView(
          padding: HSpace.page,
          children: [
            HText(t.formNote, tone: HTextTone.secondary),
            HSpace.gap4,
            if (approved.length > 1) ...[
              HSelect<int>(
                label: t.subject,
                sheetTitle: t.subject,
                required: true,
                value: s.approval,
                error: error('approval'),
                options: [
                  for (final a in approved)
                    HSelectOption(value: a.id, label: a.subject),
                ],
                onChanged: cubit.approvalChanged,
              ),
              HSpace.gap3,
            ],
            HTextField(
              label: t.classTitle,
              hint: t.classTitleHint,
              required: true,
              maxLength: 120,
              error: error('title'),
              onChanged: cubit.titleChanged,
            ),
            HSpace.gap3,
            HSelect<int>(
              label: t.period,
              sheetTitle: t.period,
              required: true,
              value: s.period,
              error: error('period'),
              options: [
                for (final p in peer.periods)
                  HSelectOption(
                    value: p.id,
                    label: '${_hm(p.startsAt)}–${_hm(p.endsAt)}',
                  ),
              ],
              onChanged: cubit.periodChanged,
            ),
            HSpace.gap3,
            HSelect<int>(
              label: t.room,
              sheetTitle: t.room,
              required: true,
              value: s.room?.id,
              error: error('room'),
              options: [
                for (final r in peer.rooms)
                  HSelectOption(
                    value: r.id,
                    label: r.capacity == null
                        ? r.name
                        : t.roomSeats(room: r.name, n: '${r.capacity}'),
                  ),
              ],
              onChanged: (v) =>
                  cubit.roomChanged(peer.rooms.firstWhere((r) => r.id == v)),
            ),
            HSpace.gap3,
            HDatePicker(
              label: t.firstDate,
              required: true,
              value: s.startsOn,
              firstDate: today,
              lastDate: last,
              initialDate: s.startsOn ?? today,
              doneLabel: tr.common.done,
              error: error('starts_on'),
              onChanged: cubit.startsOnChanged,
            ),
            HSpace.gap3,
            HDatePicker(
              label: t.until,
              value: s.until,
              firstDate: s.startsOn ?? today,
              lastDate: last,
              initialDate: s.until ?? s.startsOn ?? today,
              doneLabel: tr.common.done,
              error: error('until'),
              onChanged: cubit.untilChanged,
            ),
            HSpace.gap3,
            HTextField(
              label: t.capacity,
              required: true,
              keyboardType: TextInputType.number,
              error: error('capacity'),
              onChanged: cubit.capacityChanged,
            ),
            if (general != null && general.isNotEmpty) ...[
              HSpace.gap4,
              HText(general, tone: HTextTone.danger),
            ],
          ],
        ),
        bottomBar: Padding(
          padding: const EdgeInsets.all(HSpace.gutter),
          child: HButton.filled(
            label: t.create,
            size: HButtonSize.lg,
            loading: s.sending,
            onPressed: s.sending ? null : () => unawaited(cubit.submit()),
          ),
        ),
      ),
    );
  }

  static String _hm(String hms) => hms.length >= 5 ? hms.substring(0, 5) : hms;
}
