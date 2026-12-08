import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';

part 'timetable_bloc.freezed.dart';
part 'timetable_event.dart';
part 'timetable_state.dart';

/// The Timetable tab: one week at a time, cache first, the next week
/// prefetched; a day selected within it.
class TimetableBloc extends Bloc<TimetableEvent, TimetableState> {
  /// Creates the bloc for the signed-in user (`userId`).
  TimetableBloc(
    this._repo, {
    required this._userId,
    DateTime Function()? clock,
    this.restrictionAfter,
  }) : _clock = clock ?? DateTime.now,
       super(_initial(clock ?? DateTime.now)) {
    // Loads run concurrently; a load that is no longer for the week on
    // screen drops its result (see [_load]), so a quick double week-change
    // never shows the wrong week.
    on<TimetableStarted>((e, emit) => _load(emit, force: true));
    on<TimetableWeekShifted>(_onWeekShifted);
    on<TimetableRefreshed>((e, emit) => _load(emit, force: e.force));
    on<TimetableDaySelected>(_onDaySelected);
  }

  static TimetableState _initial(DateTime Function() clock) {
    final o = openingDay(clock());
    return TimetableState.loading(monday: o.monday, day: o.day);
  }

  /// A non-forced refresh of a week loaded within this window is skipped.
  static const fresh = Duration(seconds: 30);

  final WeekSource _repo;
  final int _userId;

  /// Looks up the Restriction behind a failure; only the student's own
  /// portal passes one (a Ward's data never answers a Restriction).
  final RestrictionLookup? restrictionAfter;
  final DateTime Function() _clock;
  final _loadedAt = <DateTime, DateTime>{};

  Future<void> _onWeekShifted(
    TimetableWeekShifted e,
    Emitter<TimetableState> emit,
  ) async {
    final monday = shiftWeek(state.weekStart, e.weeks);
    final day = sameWeekday(monday, state.selectedDay);
    emit(TimetableState.loading(monday: monday, day: day));
    await _load(emit, force: false);
  }

  void _onDaySelected(TimetableDaySelected e, Emitter<TimetableState> emit) {
    final day = dateOnly(e.day);
    emit(switch (state) {
      TimetableLoading(:final monday) => TimetableState.loading(
        monday: monday,
        day: day,
      ),
      TimetableReady(:final week, :final monday, :final refreshing) =>
        TimetableState.ready(
          week: week,
          monday: monday,
          day: day,
          refreshing: refreshing,
        ),
      TimetableFailed(:final monday, :final failure) => TimetableState.failed(
        monday: monday,
        day: day,
        failure: failure,
      ),
      final TimetableRestricted s => s,
    });
  }

  Future<void> _load(
    Emitter<TimetableState> emit, {
    required bool force,
  }) async {
    final monday = state.weekStart;
    final at = _loadedAt[monday];
    if (!force && at != null && _clock().difference(at) < fresh) {
      final cached = await _repo.cachedWeek(userId: _userId, monday: monday);
      if (cached != null && !emit.isDone && state.weekStart == monday) {
        emit(_ready(cached));
      }
      return;
    }
    var shown = switch (state) {
      TimetableReady(:final week) => week,
      _ => null,
    };
    if (shown == null) {
      shown = await _repo.cachedWeek(userId: _userId, monday: monday);
      if (emit.isDone || state.weekStart != monday) return;
    }
    emit(
      shown == null
          ? TimetableState.loading(monday: monday, day: state.selectedDay)
          : _ready(shown, refreshing: true),
    );
    final r = await _repo.fetchWeek(userId: _userId, monday: monday);
    if (emit.isDone || state.weekStart != monday) return;
    await r.fold(
      (f) async {
        final restriction = await restrictionAfter?.call(f);
        if (emit.isDone || state.weekStart != monday) return;
        if (restriction != null) {
          emit(TimetableState.restricted(restriction));
        } else if (shown != null) {
          emit(_ready(shown, failure: f));
        } else {
          emit(
            TimetableState.failed(
              monday: monday,
              day: state.selectedDay,
              failure: f,
            ),
          );
        }
      },
      (week) async {
        _loadedAt[monday] = _clock();
        emit(_ready(week));
        // Swiping on to next week should feel instant.
        unawaited(
          _repo.fetchWeek(userId: _userId, monday: shiftWeek(monday, 1)),
        );
      },
    );
  }

  TimetableState _ready(
    TimetableWeek week, {
    bool refreshing = false,
    Failure? failure,
  }) => TimetableState.ready(
    week: week,
    monday: state.weekStart,
    day: state.selectedDay,
    refreshing: refreshing,
    failure: failure,
  );
}
