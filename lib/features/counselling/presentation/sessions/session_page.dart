import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/commitment_rows.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/note_cards.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_facts.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/share_rows.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// One counselling session: what and when, the two notes kept apart, its
/// commitments and who its private note is shared with, and what can be
/// done next (mark held, missed or cancelled while proposed; add a
/// commitment once held; share the private note). Reads
/// `ReadCubit<CounsellingSession>` and [SessionActions].
class SessionPage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy, drawn while loading.
  const SessionPage({
    required this.summary,
    required this.onHold,
    required this.onCommit,
    required this.onShare,
    this.clock = DateTime.now,
    super.key,
  });

  /// The session as listed.
  final CounsellingSession summary;

  /// Opens "Mark held"; resolves with the session.
  final Future<CounsellingSession?> Function(CounsellingSession s) onHold;

  /// Opens "Add a commitment"; resolves with the session.
  final Future<CounsellingSession?> Function(CounsellingSession s) onCommit;

  /// Opens "Share the private note"; resolves with the session.
  final Future<CounsellingSession?> Function(CounsellingSession s) onShare;

  /// The clock (tests): "Missed" only once the time has passed.
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    final read = context.read<ReadCubit<CounsellingSession>>();
    void fresh(CounsellingSession? s) {
      if (s == null) return;
      final old = switch (read.state) {
        ReadReady(:final value) => value,
        _ => summary,
      };
      read.replace(s.keepingStudentOf(old));
    }

    return BlocListener<SessionActions, ActionState<CounsellingSession>>(
      listenWhen: (a, b) => a.busy && !b.busy,
      listener: (context, s) {
        if (s.failure case final f?) {
          unawaited(HHaptics.error());
          HToast.error(context, failureMessage(f, tr));
        } else if (s.result case final r?) {
          fresh(r);
          HToast.success(context, t.saved);
        }
      },
      child: ReadPage<CounsellingSession>(
        title: t.sessionTitle,
        failedTitle: t.sessionFailed,
        placeholder: summary,
        builder: (context, s) {
          final at = DateTime.tryParse(s.scheduledAt ?? '');
          final passed = at != null && !at.isAfter(clock());
          return [
            SessionFacts(session: s),
            HSpace.gap4,
            NoteCards(session: s),
            if (s.can.act && s.isProposed) ...[
              HSpace.gap4,
              if (s.isDueBy(clock()))
                CappedText(
                  child: HButton.filled(
                    label: t.markHeld,
                    icon: HIcons.check,
                    onPressed: () async => fresh(await onHold(s)),
                  ),
                ),
              if (passed) ...[
                HSpace.gap2,
                CappedText(
                  child: HButton.tonal(
                    label: t.markMissed,
                    onPressed: () => unawaited(_miss(context, s)),
                  ),
                ),
              ],
              HSpace.gap2,
              CappedText(
                child: HButton.ghost(
                  label: t.cancelSession,
                  onPressed: () => unawaited(_cancel(context, s)),
                ),
              ),
            ],
            if (s.commitments.isNotEmpty || s.can.commit) ...[
              HSpace.gap4,
              CommitmentRows(
                session: s,
                today: clock(),
                onAdd: s.can.commit
                    ? () async => fresh(await onCommit(s))
                    : null,
              ),
            ],
            if (s.can.share || s.shares.isNotEmpty) ...[
              HSpace.gap4,
              ShareRows(
                session: s,
                onShare: s.can.share && (s.privateNote ?? '').trim().isNotEmpty
                    ? () async => fresh(await onShare(s))
                    : null,
              ),
            ],
            if (s.log.isNotEmpty) ...[
              HSpace.gap4,
              HKeyValueGroup(
                title: t.historyLog,
                children: [
                  for (final e in s.log)
                    HKeyValue(
                      label: t.logAction[e.action] ?? e.action,
                      value: logLine(e),
                    ),
                ],
              ),
            ],
          ];
        },
      ),
    );
  }

  Future<void> _miss(BuildContext context, CounsellingSession s) async {
    final t = Translations.of(context).counselling;
    final actions = context.read<SessionActions>();
    final yes = await HDialog.confirm(
      context,
      title: t.missedTitle,
      message: t.missedMessage(name: s.studentName),
      confirmLabel: t.markMissed,
      cancelLabel: Translations.of(context).common.cancel,
    );
    if (yes) await actions.miss(s.id);
  }

  Future<void> _cancel(BuildContext context, CounsellingSession s) async {
    final t = Translations.of(context).counselling;
    final actions = context.read<SessionActions>();
    final reason = await TextPromptSheet.show(
      context,
      title: t.cancelTitle,
      label: t.cancelReason,
      hint: t.cancelHint,
      send: t.cancelSession,
    );
    if (reason != null) await actions.cancel(s.id, reason);
  }
}
