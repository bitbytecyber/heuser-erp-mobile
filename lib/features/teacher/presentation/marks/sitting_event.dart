part of 'sitting_bloc.dart';

/// Events of [SittingBloc].
@freezed
sealed class SittingEvent with _$SittingEvent {
  /// Opening: the cached sitting and any unsent marks, then the server.
  const factory SittingEvent.started() = SittingStarted;

  /// Pull to refresh / resume.
  const factory SittingEvent.refreshed() = SittingRefreshed;

  /// A row tapped: the pad now types into [student].
  const factory SittingEvent.picked(int? student) = SittingPicked;

  /// A key on the pad: `0`–`9`, `.` or `del`.
  const factory SittingEvent.keyed(String key) = SittingKeyed;

  /// "Absent": the row missed it (counts as zero), or back to marks.
  const factory SittingEvent.absentToggled() = SittingAbsentToggled;

  /// "Next": the row is kept on the phone and the pad moves on.
  const factory SittingEvent.advanced() = SittingAdvanced;

  /// Which section the list shows (`null`: all of the caller's).
  const factory SittingEvent.sectionShown(int? group) = SittingSectionShown;

  /// Show only rows with nothing entered.
  const factory SittingEvent.onlyLeftToggled() = SittingOnlyLeftToggled;

  /// Send the marks: Save, the quiet send after typing stops, or the queue
  /// re-sending ([auto]).
  const factory SittingEvent.saved({@Default(false) bool auto}) = SittingSaved;

  /// The connection came back ([online]) or went.
  const factory SittingEvent.connectivityChanged({required bool online}) =
      SittingConnectivityChanged;

  /// "Send to the Head of Academics" for section [group].
  const factory SittingEvent.sectionSubmitted(int group) =
      SittingSectionSubmitted;
}
