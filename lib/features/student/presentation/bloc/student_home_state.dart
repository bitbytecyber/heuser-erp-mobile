part of 'student_home_bloc.dart';

/// State of [StudentHomeBloc].
@freezed
sealed class StudentHomeState with _$StudentHomeState {
  /// Nothing to show yet (no cache): the skeleton.
  const factory StudentHomeState.loading() = StudentHomeLoading;

  /// Content to show. [refreshing] while a fetch runs behind it; [failure]
  /// when the last fetch failed and this is the cached copy.
  const factory StudentHomeState.ready({
    required StudentHome home,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = StudentHomeReady;

  /// The first load failed and there is no cache.
  const factory StudentHomeState.failure(Failure failure) = StudentHomeFailed;
}
