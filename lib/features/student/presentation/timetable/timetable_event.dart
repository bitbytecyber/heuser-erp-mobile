part of 'timetable_bloc.dart';

/// Events of [TimetableBloc].
@freezed
sealed class TimetableEvent with _$TimetableEvent {
  /// First load: the opening week, cache first.
  const factory TimetableEvent.started() = TimetableStarted;

  /// Previous (`-1`) or next (`1`) week.
  const factory TimetableEvent.weekShifted(int weeks) = TimetableWeekShifted;

  /// A day picked in the selector or by a swipe.
  const factory TimetableEvent.daySelected(DateTime day) = TimetableDaySelected;

  /// Pull to refresh / resume pass [force].
  const factory TimetableEvent.refreshed({@Default(false) bool force}) =
      TimetableRefreshed;
}
