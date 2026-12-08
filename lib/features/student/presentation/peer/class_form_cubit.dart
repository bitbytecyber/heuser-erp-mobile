import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';

part 'class_form_cubit.freezed.dart';

/// The "New class" form. A single state with `copyWith`: a form with
/// several orthogonal fields (bloc rules).
@freezed
abstract class ClassFormState with _$ClassFormState {
  /// Creates the state.
  const factory ClassFormState({
    int? approval,
    @Default('') String title,
    int? period,
    RoomOption? room,
    DateTime? startsOn,
    DateTime? until,
    @Default('') String capacity,
    @Default(false) bool sending,
    @Default(<String, ClassFormProblem>{})
    Map<String, ClassFormProblem> problems,

    /// The server's refusal (room taken, a clash with the tutor's own
    /// class, a closed day…), in its own words.
    String? serverError,
    Failure? failure,

    /// The class as created; the page closes with it.
    PeerClassRow? created,
  }) = _ClassFormState;
}

/// Edits and sends the new class.
class ClassFormCubit extends Cubit<ClassFormState> {
  /// Creates the cubit; [approval] preselects the subject when there is
  /// one approved subject.
  ClassFormCubit(this._repo, {int? approval, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(ClassFormState(approval: approval));

  final PeerRepository _repo;
  final DateTime Function() _clock;

  ClassFormState _edit(ClassFormState s) =>
      s.copyWith(problems: const {}, serverError: null, failure: null);

  /// Picks the subject (approval).
  void approvalChanged(int id) => emit(_edit(state.copyWith(approval: id)));

  /// Sets the title.
  void titleChanged(String v) => emit(state.copyWith(title: v));

  /// Picks the period.
  void periodChanged(int id) => emit(_edit(state.copyWith(period: id)));

  /// Picks the room.
  void roomChanged(RoomOption r) => emit(_edit(state.copyWith(room: r)));

  /// Sets the first date.
  void startsOnChanged(DateTime d) => emit(_edit(state.copyWith(startsOn: d)));

  /// Sets the last date of a weekly series (`null` = one class).
  void untilChanged(DateTime? d) => emit(_edit(state.copyWith(until: d)));

  /// Sets the number of places.
  void capacityChanged(String v) => emit(state.copyWith(capacity: v));

  /// Checks and sends.
  Future<void> submit() async {
    if (state.sending) return;
    final capacity = int.tryParse(state.capacity.trim());
    final problems = checkClassForm(
      approval: state.approval,
      title: state.title,
      period: state.period,
      room: state.room,
      startsOn: state.startsOn,
      until: state.until,
      capacity: capacity,
      today: _clock(),
    );
    if (problems.isNotEmpty) {
      emit(state.copyWith(problems: problems));
      return;
    }
    emit(_edit(state.copyWith(sending: true)));
    final r = await _repo.createClass((
      approval: state.approval!,
      title: state.title.trim(),
      period: state.period!,
      room: state.room!.id,
      startsOn: state.startsOn!,
      until: state.until,
      capacity: capacity!,
    ));
    if (isClosed) return;
    r.fold(
      (f) => emit(
        state.copyWith(
          sending: false,
          serverError: f is Validation ? f.message : null,
          failure: f is Validation && f.message != null ? null : f,
        ),
      ),
      (row) => emit(state.copyWith(sending: false, created: row)),
    );
  }
}
