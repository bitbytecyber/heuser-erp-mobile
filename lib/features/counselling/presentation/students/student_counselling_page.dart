import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_row.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_case_card.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_case_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// The student's sessions, newest first.
typedef History = SessionList;

/// One counselled student: where they stand (attendance, flags, freeze,
/// recommendation) and their counselling history, with what the
/// counsellor can do: log or propose a session, flag them for attendance,
/// freeze or lift their portal, recommend probation or suspension. Reads
/// `ReadCubit<SessionList>` (the history) and [StudentCaseCubit].
class StudentCounsellingPage extends StatelessWidget {
  /// Creates the page.
  const StudentCounsellingPage({
    required this.onLog,
    required this.onPropose,
    required this.onFreeze,
    required this.onRecommend,
    required this.onOpenSession,
    this.canAct = true,
    super.key,
  });

  /// Opens "Log a session".
  final VoidCallback onLog;

  /// Opens "Propose a session".
  final VoidCallback onPropose;

  /// Opens "Freeze the portal"; resolves with the freeze it made.
  final Future<FreezeMark?> Function() onFreeze;

  /// Opens "Recommend"; resolves with the recommendation it sent.
  final Future<Recommendation?> Function() onRecommend;

  /// Opens a session.
  final void Function(CounsellingSession s) onOpenSession;

  /// The account may log, flag and freeze (`counselling.log`).
  final bool canAct;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    return BlocListener<StudentCaseCubit, StudentCaseState>(
      listenWhen: (a, b) =>
          a.seq != b.seq || (a.failure == null && b.failure != null),
      listener: (context, s) {
        if (s.failure case final f? when !s.busy) {
          unawaited(HHaptics.error());
          HToast.error(context, failureMessage(f, tr));
        } else if (s.done case final d?) {
          unawaited(HHaptics.success());
          HToast.success(context, t.done[d.name] ?? '');
        }
      },
      child: BlocBuilder<StudentCaseCubit, StudentCaseState>(
        builder: (context, cs) => ReadPage<SessionList>(
          title: cs.student.name,
          failedTitle: t.historyFailed,
          placeholder: const SessionList(
            sessions: [
              CounsellingSession(
                id: 0,
                topic: 'Monthly check-in',
                heldOn: '2026-11-30',
              ),
            ],
          ),
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StudentCaseCard(
                student: cs.student,
                busy: cs.busy,
                onClearFlag: canAct
                    ? () => unawaited(_clearFlag(context))
                    : null,
                onLift: canAct ? () => unawaited(_lift(context)) : null,
              ),
              if (canAct) ...[
                HSpace.gap4,
                CappedText(
                  child: HButton.filled(
                    label: t.logSession,
                    icon: HIcons.edit,
                    onPressed: onLog,
                  ),
                ),
                HSpace.gap2,
                CappedText(
                  child: HButton.tonal(
                    label: t.proposeSession,
                    icon: HIcons.calendar,
                    onPressed: onPropose,
                  ),
                ),
                HSpace.gap2,
                CappedText(
                  child: HButton.ghost(
                    label: t.moreActions,
                    icon: HIcons.more,
                    onPressed: cs.busy
                        ? null
                        : () => unawaited(_more(context, cs.student)),
                  ),
                ),
              ],
            ],
          ),
          builder: (context, list) => [
            SectionCard(
              title: t.history,
              empty: t.noHistory,
              rows: [
                for (final s in list.sessions)
                  SessionRow(session: s, onTap: () => onOpenSession(s)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _more(BuildContext context, CounselledStudent s) async {
    final t = Translations.of(context).counselling;
    final cubit = context.read<StudentCaseCubit>();
    final pick = await HActionSheet.show<String>(
      context,
      cancelLabel: Translations.of(context).common.cancel,
      actions: [
        if (s.counsellingFlag == null)
          HSheetAction(label: t.raiseFlag, value: 'flag', icon: HIcons.warning),
        if (s.freeze == null)
          HSheetAction(
            label: t.freezePortal,
            value: 'freeze',
            icon: HIcons.lock,
            destructive: true,
          ),
        if (s.recommendation == null)
          HSheetAction(
            label: t.recommend,
            value: 'recommend',
            icon: HIcons.conduct,
          ),
      ],
    );
    if (!context.mounted) return;
    switch (pick) {
      case 'flag':
        final note = await TextPromptSheet.show(
          context,
          title: t.raiseFlagTitle,
          label: t.flagNote,
          hint: t.flagHint,
          send: t.raiseFlag,
          requiredMessage: t.flagRequired,
        );
        if (note != null) await cubit.raiseFlag(note);
      case 'freeze':
        final f = await onFreeze();
        if (f != null) cubit.frozen(f);
      case 'recommend':
        final r = await onRecommend();
        if (r != null) cubit.recommended(r);
    }
  }

  Future<void> _clearFlag(BuildContext context) async {
    final t = Translations.of(context).counselling;
    final cubit = context.read<StudentCaseCubit>();
    final note = await TextPromptSheet.show(
      context,
      title: t.clearFlagTitle,
      label: t.clearNote,
      send: t.clearFlag,
      requiredMessage: t.clearRequired,
    );
    if (note != null) await cubit.clearFlag(note);
  }

  Future<void> _lift(BuildContext context) async {
    final t = Translations.of(context).counselling;
    final cubit = context.read<StudentCaseCubit>();
    final note = await TextPromptSheet.show(
      context,
      title: t.liftTitle(name: cubit.state.student.name),
      label: t.liftNote,
      hint: t.liftHint,
      send: t.lift,
    );
    if (note != null) await cubit.lift(note);
  }
}
