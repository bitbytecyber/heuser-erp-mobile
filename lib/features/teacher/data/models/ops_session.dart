import 'package:freezed_annotation/freezed_annotation.dart';

part 'ops_session.freezed.dart';
part 'ops_session.g.dart';

/// A class as the register sees it (`academic_ops/api.py` `_session_row`).
/// [state] is `cancelled`, `no_students`, `unmarked`, `partial` or `marked`.
@freezed
abstract class OpsSession with _$OpsSession {
  /// Creates the session.
  const factory OpsSession({
    required int id,
    @JsonKey(name: 'starts_at') required String startsAt,
    @JsonKey(name: 'ends_at') required String endsAt,
    @JsonKey(name: 'group_name') @Default('') String groupName,
    @JsonKey(name: 'course_name') String? courseName,
    @Default('') String kind,

    /// `regular` (counts in the subject's %), `support` or `assessment`.
    @Default('regular') String pool,
    @Default('') String period,
    String? room,
    String? teacher,
    @JsonKey(name: 'is_online') @Default(false) bool isOnline,

    /// The rota's marker for the day, by name (for display only).
    String? marker,

    /// What the caller may do with this class's register: `adm` (any
    /// class), `marker` (on its rota that day) or `null` (read only).
    @JsonKey(name: 'your_role') String? yourRole,
    @Default('unmarked') String state,
    @JsonKey(name: 'roster_size') @Default(0) int rosterSize,
    @Default(<String, int>{}) Map<String, int> tally,
    @JsonKey(name: 'actual_start') String? actualStart,
    @JsonKey(name: 'actual_end') String? actualEnd,
    @JsonKey(name: 'cancellation_reason')
    @Default('')
    String cancellationReason,
  }) = _OpsSession;
  const OpsSession._();

  /// From JSON.
  factory OpsSession.fromJson(Map<String, dynamic> json) =>
      _$OpsSessionFromJson(json);

  /// Cancelled: nothing to mark.
  bool get isCancelled => state == 'cancelled';

  /// The caller may mark this class (`your_role` is set).
  bool get canMark => yourRole != null;

  /// Every student on the roster has a mark.
  bool get isMarked => state == 'marked' || state == 'no_students';
}

/// `GET academic-ops/sessions/?campus=&date=`: a marker's classes that day
/// (only their rota without `att_session.view`) and whether the day is
/// still open.
@freezed
abstract class SessionsDay with _$SessionsDay {
  /// Creates the day.
  const factory SessionsDay({
    required String date,
    @JsonKey(name: 'day_status') @Default('open') String dayStatus,
    @Default(<OpsSession>[]) List<OpsSession> sessions,
  }) = _SessionsDay;

  /// From JSON.
  factory SessionsDay.fromJson(Map<String, dynamic> json) =>
      _$SessionsDayFromJson(json);
}
