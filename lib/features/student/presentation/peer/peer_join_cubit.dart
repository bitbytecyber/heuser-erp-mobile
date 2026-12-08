import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';

part 'peer_join_cubit.freezed.dart';

/// The join sheet of a Peer Learning class: check first (blocks and
/// warnings), then join on the student's confirmation.
@freezed
sealed class PeerJoinState with _$PeerJoinState {
  /// Checking the student's timetable.
  const factory PeerJoinState.checking() = PeerJoinChecking;

  /// The check; [joining] once confirmed; [failure] when the join itself
  /// was refused.
  const factory PeerJoinState.checked(
    PeerCheck check, {
    @Default(false) bool joining,
    Failure? failure,
  }) = PeerJoinChecked;

  /// The check could not run.
  const factory PeerJoinState.checkFailed(Failure failure) =
      PeerJoinCheckFailed;

  /// Joined: the sheet closes.
  const factory PeerJoinState.joined(PeerClassRow row) = PeerJoinJoined;
}

/// Checks and joins class [classId].
class PeerJoinCubit extends Cubit<PeerJoinState> {
  /// Creates the cubit.
  PeerJoinCubit(this._repo, this.classId)
    : super(const PeerJoinState.checking());

  final PeerRepository _repo;

  /// The class.
  final int classId;

  /// Runs the check (call once after creating).
  Future<void> check() async {
    emit(const PeerJoinState.checking());
    final r = await _repo.check(classId);
    if (isClosed) return;
    emit(r.fold(PeerJoinState.checkFailed, PeerJoinState.checked));
  }

  /// Joins after the student confirmed a check with no blocks.
  Future<void> join() async {
    final s = state;
    if (s is! PeerJoinChecked || s.check.blocks.isNotEmpty || s.joining) {
      return;
    }
    emit(PeerJoinState.checked(s.check, joining: true));
    final r = await _repo.actOnClass(classId, ClassAction.join);
    if (isClosed) return;
    emit(
      r.fold(
        (f) => PeerJoinState.checked(s.check, failure: f),
        PeerJoinState.joined,
      ),
    );
  }
}
