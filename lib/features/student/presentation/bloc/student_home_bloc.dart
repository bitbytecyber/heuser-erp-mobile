import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

part 'student_home_bloc.freezed.dart';
part 'student_home_event.dart';
part 'student_home_state.dart';

/// The Today tab: cache first, then the network.
class StudentHomeBloc extends Bloc<StudentHomeEvent, StudentHomeState> {
  /// Creates the bloc for the signed-in user (`userId`).
  StudentHomeBloc(
    this._repo, {
    required this._userId,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(const StudentHomeState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<StudentHomeStarted>(_onStarted, transformer: restartable());
    on<StudentHomeRefreshed>(_onRefreshed, transformer: restartable());
  }

  /// A non-forced refresh within this window is skipped.
  static const fresh = Duration(seconds: 30);

  final StudentRepository _repo;
  final int _userId;
  final DateTime Function() _clock;
  DateTime? _loadedAt;

  Future<void> _onStarted(
    StudentHomeStarted e,
    Emitter<StudentHomeState> emit,
  ) async {
    final cached = await _repo.cachedHome(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(StudentHomeState.ready(home: cached, refreshing: true));
    }
    await _fetch(emit, cached);
  }

  Future<void> _onRefreshed(
    StudentHomeRefreshed e,
    Emitter<StudentHomeState> emit,
  ) async {
    final at = _loadedAt;
    if (!e.force && at != null && _clock().difference(at) < fresh) return;
    final shown = switch (state) {
      StudentHomeReady(:final home) => home,
      _ => null,
    };
    emit(
      shown == null
          ? const StudentHomeState.loading()
          : StudentHomeState.ready(home: shown, refreshing: true),
    );
    await _fetch(emit, shown);
  }

  Future<void> _fetch(
    Emitter<StudentHomeState> emit,
    StudentHome? shown,
  ) async {
    final r = await _repo.fetchHome(userId: _userId);
    if (emit.isDone) return;
    r.fold(
      (f) => emit(
        shown == null
            ? StudentHomeState.failure(f)
            : StudentHomeState.ready(home: shown, failure: f),
      ),
      (home) {
        _loadedAt = _clock();
        emit(StudentHomeState.ready(home: home));
      },
    );
  }
}
