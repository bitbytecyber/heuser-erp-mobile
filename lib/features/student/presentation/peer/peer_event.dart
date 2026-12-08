part of 'peer_bloc.dart';

/// Events of [PeerBloc].
@freezed
sealed class PeerEvent with _$PeerEvent {
  /// First load: the cached copy (if any), then the network.
  const factory PeerEvent.started() = PeerStarted;

  /// Pull to refresh, resume, or after a join or a new class.
  const factory PeerEvent.refreshed() = PeerRefreshed;

  /// Leave a class the student joined.
  const factory PeerEvent.leaveClass(int id) = PeerLeaveClass;

  /// Apply to tutor [course] with a short [note].
  const factory PeerEvent.apply(int course, String note) = PeerApply;

  /// Accept, decline or withdraw approval [id].
  const factory PeerEvent.approvalAction(int id, ApprovalAction action) =
      PeerApprovalAction;

  /// Edit the tutor's class [id].
  const factory PeerEvent.editClass(
    int id, {
    String? title,
    int? capacity,
    int? room,
  }) = PeerEditClass;

  /// Cancel the tutor's whole class [id].
  const factory PeerEvent.cancelClass(int id, String reason) = PeerCancelClass;

  /// Cancel one session [id] of the tutor's class.
  const factory PeerEvent.cancelSession(int id, String reason) =
      PeerCancelSession;
}
