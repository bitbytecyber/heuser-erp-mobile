import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/timetable_rules.dart';

part 'calendar_bloc.freezed.dart';

/// Events of [CalendarBloc].
@freezed
sealed class CalendarEvent with _$CalendarEvent {
  /// Open on this month.
  const factory CalendarEvent.started() = CalendarStarted;

  /// Previous (`-1`) or next (`1`) month.
  const factory CalendarEvent.monthShifted(int delta) = CalendarMonthShifted;

  /// A day tapped: its classes show under the grid.
  const factory CalendarEvent.daySelected(DateTime day) = CalendarDaySelected;

  /// Pull to refresh: the month shown, again.
  const factory CalendarEvent.refreshed() = CalendarRefreshed;
}

/// State of [CalendarBloc]. Every state knows its [month] so the header can
/// move on while a month loads.
@freezed
sealed class CalendarState with _$CalendarState {
  /// [month] has nothing cached yet.
  const factory CalendarState.loading({required DateTime month}) =
      CalendarLoading;

  /// [data] for [month]; [selected] day (its classes are listed);
  /// [refreshing] behind it; [failure] when the refresh failed.
  const factory CalendarState.ready({
    required DateTime month,
    required AttendanceMonth data,
    DateTime? selected,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = CalendarReady;

  /// [month] failed to load and nothing is cached.
  const factory CalendarState.failure({
    required DateTime month,
    required Failure failure,
  }) = CalendarFailed;
}

/// The month calendar of daily marks, one month at a time, cache first.
class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  /// Creates the bloc; [today] is the campus day (tests pass their own).
  CalendarBloc(this._repo, {required this._userId, required DateTime today})
    : _today = dateOnly(today),
      super(CalendarState.loading(month: firstOfMonth(today))) {
    // restartable: flicking through months only finishes the last one.
    on<CalendarStarted>(
      (e, emit) => _open(emit, firstOfMonth(_today)),
      transformer: restartable(),
    );
    on<CalendarMonthShifted>(
      (e, emit) => _open(emit, shiftMonth(state.month, e.delta)),
      transformer: restartable(),
    );
    on<CalendarRefreshed>(
      (e, emit) => _fetch(emit, state.month),
      transformer: restartable(),
    );
    on<CalendarDaySelected>(_onDay);
  }

  final AttendanceRepository _repo;
  final int _userId;
  final DateTime _today;

  Future<void> _open(Emitter<CalendarState> emit, DateTime month) async {
    final cached = await _repo.cachedMonth(userId: _userId, month: month);
    if (emit.isDone) return;
    emit(
      cached == null
          ? CalendarState.loading(month: month)
          : CalendarState.ready(
              month: month,
              data: cached,
              selected: initialDay(cached, _today),
              refreshing: true,
            ),
    );
    await _fetch(emit, month);
  }

  Future<void> _fetch(Emitter<CalendarState> emit, DateTime month) async {
    final s = state;
    if (s is CalendarReady && !s.refreshing) {
      emit(
        CalendarState.ready(
          month: s.month,
          data: s.data,
          selected: s.selected,
          refreshing: true,
        ),
      );
    }
    if (s is CalendarFailed) emit(CalendarState.loading(month: month));
    final r = await _repo.fetchMonth(userId: _userId, month: month);
    if (emit.isDone) return;
    final now = state;
    r.fold(
      (f) => emit(switch (now) {
        CalendarReady() => CalendarState.ready(
          month: now.month,
          data: now.data,
          selected: now.selected,
          failure: f,
        ),
        _ => CalendarState.failure(month: month, failure: f),
      }),
      (data) => emit(
        CalendarState.ready(
          month: month,
          data: data,
          // Keep the student's own pick across a refresh.
          selected: now is CalendarReady && now.selected != null
              ? now.selected
              : initialDay(data, _today),
        ),
      ),
    );
  }

  void _onDay(CalendarDaySelected e, Emitter<CalendarState> emit) {
    final s = state;
    if (s is! CalendarReady) return;
    emit(
      CalendarState.ready(
        month: s.month,
        data: s.data,
        selected: dateOnly(e.day),
        refreshing: s.refreshing,
        failure: s.failure,
      ),
    );
  }
}
