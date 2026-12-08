part of 'register_bloc.dart';

/// Events of [RegisterBloc].
@freezed
sealed class RegisterEvent with _$RegisterEvent {
  /// Opening: the cached register and any unsent marks, then the server.
  const factory RegisterEvent.started() = RegisterStarted;

  /// Pull to refresh / resume.
  const factory RegisterEvent.refreshed() = RegisterRefreshed;

  /// A mark tapped on a row.
  const factory RegisterEvent.marked(int student, MarkState state) =
      RegisterMarked;

  /// "Everyone else present".
  const factory RegisterEvent.restPresent() = RegisterRestPresent;

  /// The door-closed time, in minutes after midnight (`null` clears it).
  const factory RegisterEvent.doorClosedSet(int? minutes) =
      RegisterDoorClosedSet;

  /// The class-ended time, in minutes after midnight (`null` clears it).
  const factory RegisterEvent.classEndedSet(int? minutes) =
      RegisterClassEndedSet;

  /// Send the marks: Save, or the queue re-sending ([auto]) when the
  /// connection is back.
  const factory RegisterEvent.saved({@Default(false) bool auto}) =
      RegisterSaved;

  /// The connection came back ([online]) or went.
  const factory RegisterEvent.connectivityChanged({required bool online}) =
      RegisterConnectivityChanged;
}
