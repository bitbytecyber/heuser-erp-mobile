import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_join_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_schedule_text.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// Joining a Peer Learning class: the check runs first; blocks (a clash, a
/// full class) stop the join in the server's words, warnings only inform.
abstract final class PeerJoinSheet {
  /// Shows the sheet; resolves with the joined class, or `null`.
  static Future<PeerClassRow?> show(
    BuildContext context, {
    required PeerRepository repo,
    required PeerClassRow row,
  }) => HBottomSheet.show<PeerClassRow>(
    context,
    builder: (_) => BlocProvider(
      create: (_) {
        final c = PeerJoinCubit(repo, row.id);
        unawaited(c.check());
        return c;
      },
      child: _Body(row: row),
    ),
  );
}

class _Body extends StatelessWidget {
  const _Body({required this.row});
  final PeerClassRow row;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.peer;
    final cubit = context.read<PeerJoinCubit>();
    return BlocConsumer<PeerJoinCubit, PeerJoinState>(
      listener: (context, s) {
        if (s is PeerJoinJoined) Navigator.of(context).pop(s.row);
      },
      // Joined pops the sheet; keep the confirmation (with its busy
      // button) on screen while it slides away.
      buildWhen: (_, s) => s is! PeerJoinJoined,
      builder: (context, s) => HBottomSheet(
        title: row.title,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HText(
              t.byTutor(subject: row.subject, tutor: row.tutor),
              tone: HTextTone.secondary,
            ),
            HText(peerScheduleText(context, row), tone: HTextTone.secondary),
            HSpace.gap3,
            ...switch (s) {
              PeerJoinChecking() || PeerJoinJoined() => [
                Row(
                  children: [
                    const HSpinner(),
                    HSpace.hgap2,
                    HText(t.checking, tone: HTextTone.secondary),
                  ],
                ),
              ],
              PeerJoinCheckFailed(:final failure) => [
                HText(failureMessage(failure, tr), tone: HTextTone.danger),
                HSpace.gap3,
                HButton.outline(label: tr.common.retry, onPressed: cubit.check),
              ],
              PeerJoinChecked(:final check, :final joining, :final failure) => [
                if (check.blocks.isEmpty && check.warnings.isEmpty)
                  HText(t.noClash, style: HTextStyle.titleSm),
                for (final b in check.blocks) HText(b, tone: HTextTone.warning),
                for (final w in check.warnings)
                  HText(w, style: HTextStyle.bodySm, tone: HTextTone.secondary),
                if (failure != null)
                  HText(serverText(failure, tr), tone: HTextTone.danger),
                if (check.blocks.isEmpty) ...[
                  HSpace.gap4,
                  HButton.filled(
                    label: t.join(title: row.title),
                    loading: joining,
                    onPressed: joining ? null : cubit.join,
                  ),
                ],
              ],
            },
          ],
        ),
      ),
    );
  }
}
