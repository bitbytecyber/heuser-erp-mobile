part of 'student_home_bloc.dart';

/// Events of [StudentHomeBloc].
@freezed
sealed class StudentHomeEvent with _$StudentHomeEvent {
  /// First load: the cached copy (if any), then the network.
  const factory StudentHomeEvent.started() = StudentHomeStarted;

  /// Pull to refresh / app resume pass [force]; otherwise a load within
  /// [StudentHomeBloc.fresh] is reused.
  const factory StudentHomeEvent.refreshed({@Default(false) bool force}) =
      StudentHomeRefreshed;
}
