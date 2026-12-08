import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_students_repository.dart';

part 'student_search_bloc.freezed.dart';

/// Events of [StudentSearchBloc].
@freezed
sealed class StudentSearchEvent with _$StudentSearchEvent {
  /// Opening: the first twenty students taught.
  const factory StudentSearchEvent.started() = StudentSearchStarted;

  /// The search text changed.
  const factory StudentSearchEvent.queryChanged(String query) =
      StudentSearchQueryChanged;
}

/// State of [StudentSearchBloc].
@freezed
sealed class StudentSearchState with _$StudentSearchState {
  /// Searching (the skeleton).
  const factory StudentSearchState.loading() = StudentSearchLoading;

  /// The matches for [query].
  const factory StudentSearchState.results(
    String query,
    List<StudentHit> hits,
  ) = StudentSearchResults;

  /// The search failed.
  const factory StudentSearchState.failed(String query, Failure failure) =
      StudentSearchFailed;
}

/// Searches the students the teacher teaches by name or ID. Typing restarts
/// the search after [debounce] (`restartable()`: only the latest query's
/// answer shows).
class StudentSearchBloc extends Bloc<StudentSearchEvent, StudentSearchState> {
  /// Creates the bloc.
  StudentSearchBloc(
    this._repo, {
    required this.userId,
    this.debounce = const Duration(milliseconds: 300),
  }) : super(const StudentSearchState.loading()) {
    on<StudentSearchStarted>((e, emit) => _search('', emit));
    on<StudentSearchQueryChanged>((e, emit) async {
      if (debounce > Duration.zero) await Future<void>.delayed(debounce);
      if (emit.isDone) return;
      await _search(e.query, emit);
    }, transformer: restartable());
  }

  final TeacherStudentsRepository _repo;

  /// The signed-in user.
  final int userId;

  /// The pause after typing before the search runs.
  final Duration debounce;

  Future<void> _search(String q, Emitter<StudentSearchState> emit) async {
    emit(const StudentSearchState.loading());
    final r = await _repo.search(q, userId: userId);
    if (emit.isDone) return;
    emit(
      r.fold(
        (f) => StudentSearchState.failed(q, f),
        (hits) => StudentSearchState.results(q, hits),
      ),
    );
  }
}
