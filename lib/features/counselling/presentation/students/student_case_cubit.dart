import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/counselling_repository.dart';

part 'student_case_cubit.freezed.dart';

/// What the last student action did (the page toasts it).
enum StudentDone {
  /// A Counselling flag raised.
  flagged,

  /// The flag cleared.
  cleared,

  /// The portal frozen.
  frozen,

  /// The freeze lifted.
  lifted,

  /// A recommendation sent to the Head of Academics.
  recommended,
}

/// One counselled student on screen: the row as it now stands (updated
/// from each action's answer, so the page never re-reads the whole list),
/// one action at a time, its failure, and what the last success was
/// ([seq] counts them so a listener sees each one).
@freezed
abstract class StudentCaseState with _$StudentCaseState {
  /// Creates the state.
  const factory StudentCaseState({
    required CounselledStudent student,
    @Default(false) bool busy,
    Failure? failure,
    StudentDone? done,
    @Default(0) int seq,
  }) = _StudentCaseState;
}

/// The student-level actions: flag and clear, freeze and lift, recommend.
/// The server decides who may (the student's counsellor or the Head of
/// Counselling); a refusal arrives as a failure.
class StudentCaseCubit extends Cubit<StudentCaseState> {
  /// Creates the cubit over [student].
  StudentCaseCubit(
    this._repo, {
    required CounselledStudent student,
    required this.userId,
  }) : super(StudentCaseState(student: student));

  final CounsellingRepository _repo;

  /// The signed-in user.
  final int userId;

  int get _id => state.student.student;

  Future<bool> _run<T>(
    Future<Result<T>> Function() job,
    StudentDone done,
    CounselledStudent Function(CounselledStudent s, T v) apply,
  ) async {
    if (state.busy) return false;
    emit(state.copyWith(busy: true, failure: null));
    final r = await job();
    if (isClosed) return false;
    switch (r) {
      case Left(value: final f):
        emit(state.copyWith(busy: false, failure: f));
        return false;
      case Right(value: final v):
        emit(
          state.copyWith(
            busy: false,
            student: apply(state.student, v),
            done: done,
            seq: state.seq + 1,
          ),
        );
        return true;
    }
  }

  /// Raises a Counselling flag with [note].
  Future<bool> raiseFlag(String note) => _run(
    () => _repo.raiseFlag(_id, note, userId: userId),
    StudentDone.flagged,
    (s, f) => s.copyWith(counsellingFlag: f),
  );

  /// Clears the flag with [note].
  Future<bool> clearFlag(String note) async {
    final flag = state.student.counsellingFlag;
    if (flag == null) return false;
    return await _run(
      () => _repo.clearFlag(flag.id, note),
      StudentDone.cleared,
      (s, _) => s.copyWith(counsellingFlag: null),
    );
  }

  /// Replaces the student with the row as last read (when the page was
  /// opened without one); ignored once an action has changed it.
  void seed(CounselledStudent row) {
    if (state.seq == 0 && !state.busy) emit(state.copyWith(student: row));
  }

  /// The freeze the form made (no request: the form sent it).
  void frozen(FreezeMark f) => emit(
    state.copyWith(
      student: state.student.copyWith(freeze: f),
      done: StudentDone.frozen,
      seq: state.seq + 1,
    ),
  );

  /// Lifts the freeze with [note].
  Future<bool> lift(String note) async {
    final f = state.student.freeze;
    if (f == null) return false;
    return await _run(
      () => _repo.lift(f.id, note),
      StudentDone.lifted,
      (s, _) => s.copyWith(freeze: null),
    );
  }

  /// The recommendation the form sent.
  void recommended(Recommendation r) => emit(
    state.copyWith(
      student: state.student.copyWith(
        recommendation: RecommendationMark(
          id: r.id,
          wants: r.wants,
          since: r.at,
        ),
      ),
      done: StudentDone.recommended,
      seq: state.seq + 1,
    ),
  );
}
