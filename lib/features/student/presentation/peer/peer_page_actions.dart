import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_join_sheet.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_sheets.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';

/// The toast for a finished action.
String doneText(Translations t, PeerDone what) => switch (what) {
  PeerDone.leftClass => t.student.peer.leftToast,
  PeerDone.applied => t.student.peer.appliedToast,
  PeerDone.accepted => t.student.peer.acceptedToast,
  PeerDone.declined => t.student.peer.declinedToast,
  PeerDone.withdrawn => t.student.peer.withdrawnToast,
  PeerDone.edited => t.student.peer.editedToast,
  PeerDone.classCancelled => t.student.peer.classCancelledToast,
  PeerDone.sessionCancelled => t.student.peer.sessionCancelledToast,
};

/// The Peer Learning page's sheets: each asks, then hands the answer to the
/// bloc (or, for a join or a new class, refreshes once done).
class PeerPageActions {
  /// Creates the helper for [context].
  PeerPageActions(this.context, {required this.repo})
    : bloc = context.read<PeerBloc>();

  /// The page's context.
  final BuildContext context;

  /// For the join sheet.
  final PeerRepository repo;

  /// The page's bloc.
  final PeerBloc bloc;

  Translations$student$peer$en get _t => Translations.of(context).student.peer;

  /// Check, then join, a class.
  Future<void> join(PeerClassRow c) async {
    final t = _t;
    final joined = await PeerJoinSheet.show(context, repo: repo, row: c);
    if (joined == null || !context.mounted) return;
    HToast.success(context, t.joinedToast(title: joined.title));
    bloc.add(const PeerEvent.refreshed());
  }

  /// Apply to tutor one of [subjects].
  Future<void> apply(List<NamedRef> subjects) async {
    final r = await ApplySheet.show(context, subjects);
    if (r != null) bloc.add(PeerEvent.apply(r.$1, r.$2));
  }

  /// Open the class form; refresh when a class was created.
  Future<void> newClass(
    Future<PeerClassRow?> Function(StudentPeer) open,
    StudentPeer peer,
  ) async {
    final t = _t;
    final created = await open(peer);
    if (created == null || !context.mounted) return;
    HToast.success(context, t.createdToast);
    bloc.add(const PeerEvent.refreshed());
  }

  /// Edit a class's title, places or room.
  Future<void> edit(PeerClassRow c, List<RoomOption> rooms) async {
    final r = await EditClassSheet.show(context, c, rooms);
    if (r == null || (r.$1 == null && r.$2 == null && r.$3 == null)) return;
    bloc.add(
      PeerEvent.editClass(c.id, title: r.$1, capacity: r.$2, room: r.$3),
    );
  }

  Future<String?> _reason() {
    final t = _t;
    return TextPromptSheet.show(
      context,
      title: t.reasonTitle,
      label: t.reasonLabel,
      hint: t.reasonHint,
      send: t.reasonSend,
      requiredMessage: t.reasonRequired,
    );
  }

  /// Cancel a whole class, with a reason.
  Future<void> cancelClass(PeerClassRow c) async {
    final reason = await _reason();
    if (reason != null) bloc.add(PeerEvent.cancelClass(c.id, reason));
  }

  /// Cancel one session, with a reason.
  Future<void> cancelSession(PeerSessionRow s) async {
    final reason = await _reason();
    if (reason != null) bloc.add(PeerEvent.cancelSession(s.id, reason));
  }
}
