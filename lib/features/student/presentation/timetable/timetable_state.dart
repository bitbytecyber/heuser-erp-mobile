part of 'timetable_bloc.dart';

/// State of [TimetableBloc]. Every state but [TimetableRestricted] knows the
/// week (`monday`) and the selected `day`.
@freezed
sealed class TimetableState with _$TimetableState {
  const TimetableState._();

  /// Nothing cached for this week yet: the skeleton.
  const factory TimetableState.loading({
    required DateTime monday,
    required DateTime day,
  }) = TimetableLoading;

  /// The week; [refreshing] while a fetch runs behind it, [failure] when
  /// that fetch failed and this is the cached copy.
  const factory TimetableState.ready({
    required TimetableWeek week,
    required DateTime monday,
    required DateTime day,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = TimetableReady;

  /// The first load of this week failed and nothing is cached.
  const factory TimetableState.failed({
    required DateTime monday,
    required DateTime day,
    required Failure failure,
  }) = TimetableFailed;

  /// The portal is restricted.
  const factory TimetableState.restricted(Restriction restriction) =
      TimetableRestricted;

  /// The week on screen (this week while restricted).
  DateTime get weekStart => switch (this) {
    TimetableLoading(:final monday) ||
    TimetableReady(:final monday) ||
    TimetableFailed(:final monday) => monday,
    TimetableRestricted() => mondayOf(DateTime.now()),
  };

  /// The selected day.
  DateTime get selectedDay => switch (this) {
    TimetableLoading(:final day) ||
    TimetableReady(:final day) ||
    TimetableFailed(:final day) => day,
    TimetableRestricted() => dateOnly(DateTime.now()),
  };
}
