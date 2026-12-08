import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

part 'crp_join_cubit.freezed.dart';

/// The join sheet: check first, then join on the student's confirmation.
@freezed
sealed class CrpJoinState with _$CrpJoinState {
  /// Checking the student's timetable.
  const factory CrpJoinState.checking() = CrpJoinChecking;

  /// The check's answer; [joining] once confirmed; [failure] when the join
  /// itself was refused (e.g. the last seat went meanwhile).
  const factory CrpJoinState.checked(
    CrpCheck check, {
    @Default(false) bool joining,
    Failure? failure,
  }) = CrpJoinChecked;

  /// The check could not run (offline…).
  const factory CrpJoinState.checkFailed(Failure failure) = CrpJoinCheckFailed;

  /// Joined: the sheet closes with the new place.
  const factory CrpJoinState.joined(CrpPlace place) = CrpJoinJoined;
}

/// Runs the check for [group] when created, and the join when confirmed.
class CrpJoinCubit extends Cubit<CrpJoinState> {
  /// Creates the cubit and starts the check.
  CrpJoinCubit(this._repo, this.group) : super(const CrpJoinState.checking());

  final CrpRepository _repo;

  /// The group.
  final int group;

  /// Checks whether the student can join (call once after creating).
  Future<void> check() async {
    emit(const CrpJoinState.checking());
    final r = await _repo.check(group);
    if (isClosed) return;
    emit(r.fold(CrpJoinState.checkFailed, CrpJoinState.checked));
  }

  /// Joins after the student confirmed an allowed check.
  Future<void> join() async {
    final s = state;
    if (s is! CrpJoinChecked || !s.check.allowed || s.joining) return;
    emit(CrpJoinState.checked(s.check, joining: true));
    final r = await _repo.join(group);
    if (isClosed) return;
    emit(
      r.fold(
        (f) => CrpJoinState.checked(s.check, failure: f),
        CrpJoinState.joined,
      ),
    );
  }
}
