import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'homework_bloc.freezed.dart';

/// Events of [HomeworkBloc].
@freezed
sealed class HomeworkEvent with _$HomeworkEvent {
  /// First load: the cached list (if any), then the network.
  const factory HomeworkEvent.started() = HomeworkStarted;

  /// Pull to refresh / resume.
  const factory HomeworkEvent.refreshed() = HomeworkRefreshed;

  /// A piece was handed in (anywhere in the app): its row catches up.
  const factory HomeworkEvent.handedIn(HomeworkItem item) = HomeworkHandedIn;

  /// The status tab changed.
  const factory HomeworkEvent.tabChanged(HomeworkFilter tab) =
      HomeworkTabChanged;

  /// The subject filter changed (`null`: all subjects).
  const factory HomeworkEvent.subjectChanged(int? course) =
      HomeworkSubjectChanged;
}

/// State of [HomeworkBloc].
@freezed
sealed class HomeworkState with _$HomeworkState {
  /// Nothing cached yet.
  const factory HomeworkState.loading() = HomeworkLoading;

  /// The list; [tab] and [course] filter it; [failure] when a refresh behind
  /// the cached copy failed.
  const factory HomeworkState.ready({
    required HomeworkList list,
    @Default(HomeworkFilter.toDo) HomeworkFilter tab,
    int? course,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = HomeworkReady;

  /// The first load failed and nothing is cached.
  const factory HomeworkState.failure(Failure failure) = HomeworkFailed;

  /// The portal is restricted.
  const factory HomeworkState.restricted(Restriction restriction) =
      HomeworkRestricted;
}

/// The student's homework list, cache first, with the status tab and the
/// subject filter. Also feeds Today's homework card.
class HomeworkBloc extends Bloc<HomeworkEvent, HomeworkState> {
  /// Creates the bloc for the signed-in user (`userId`).
  HomeworkBloc(this._repo, this._student, {required this._userId})
    : super(const HomeworkState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<HomeworkStarted>(_onStarted, transformer: restartable());
    on<HomeworkRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
    on<HomeworkHandedIn>(
      (e, emit) =>
          _update(emit, (s) => _with(s, list: withRow(s.list, e.item))),
    );
    _sub = _repo.handedIn.listen((i) => add(HomeworkEvent.handedIn(i)));
    on<HomeworkTabChanged>(
      (e, emit) => _update(emit, (s) => _with(s, tab: e.tab)),
    );
    on<HomeworkSubjectChanged>(
      (e, emit) => _update(emit, (s) => _with(s, course: e.course, all: true)),
    );
  }

  final HomeworkRepository _repo;
  final StudentRepository _student;
  final int _userId;
  late final StreamSubscription<HomeworkItem> _sub;

  @override
  Future<void> close() async {
    await _sub.cancel();
    await super.close();
  }

  static HomeworkState _with(
    HomeworkReady s, {
    HomeworkList? list,
    HomeworkFilter? tab,
    int? course,
    bool all = false,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
  }) => HomeworkState.ready(
    list: list ?? s.list,
    tab: tab ?? s.tab,
    course: all ? course : s.course,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
  );

  void _update(
    Emitter<HomeworkState> emit,
    HomeworkState Function(HomeworkReady) f,
  ) {
    final s = state;
    if (s is HomeworkReady) emit(f(s));
  }

  Future<void> _onStarted(
    HomeworkStarted e,
    Emitter<HomeworkState> emit,
  ) async {
    final cached = await _repo.cachedList(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(HomeworkState.ready(list: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<HomeworkState> emit) async {
    final s = state;
    if (s is HomeworkReady && !s.refreshing) emit(_with(s, refreshing: true));
    if (s is HomeworkFailed) emit(const HomeworkState.loading());
    final r = await _repo.fetchList(userId: _userId);
    if (emit.isDone) return;
    await r.fold(
      (f) async {
        final restriction = await restrictionBehind(
          f,
          _student,
          userId: _userId,
        );
        if (emit.isDone) return;
        final now = state;
        emit(
          restriction != null
              ? HomeworkState.restricted(restriction)
              : now is HomeworkReady
              ? _with(now, refreshing: false, failure: f)
              : HomeworkState.failure(f),
        );
      },
      (list) async {
        final now = state;
        emit(
          now is HomeworkReady
              ? _with(now, list: list, refreshing: false, keepFailure: false)
              : HomeworkState.ready(list: list),
        );
      },
    );
  }
}
