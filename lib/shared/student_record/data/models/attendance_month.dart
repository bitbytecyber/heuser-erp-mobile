import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_month.freezed.dart';
part 'attendance_month.g.dart';

/// `GET student-portal/attendance/calendar/?month=YYYY-MM`
/// (`standing.month_calendar`): every day of the month, each class with its
/// mark, and the month's count per mark.
@freezed
abstract class AttendanceMonth with _$AttendanceMonth {
  /// Creates the payload.
  const factory AttendanceMonth({
    required String month,
    @Default(<CalendarDay>[]) List<CalendarDay> days,
    @Default(<String, int>{}) Map<String, int> counts,
  }) = _AttendanceMonth;

  /// From JSON.
  factory AttendanceMonth.fromJson(Map<String, dynamic> json) =>
      _$AttendanceMonthFromJson(json);
}

/// One day: a working day or not, whether its register is closed (final),
/// its worst mark (the day's colour) and its classes.
@freezed
abstract class CalendarDay with _$CalendarDay {
  /// Creates the day.
  const factory CalendarDay({
    required String date,
    @Default(false) bool working,
    @Default(false) bool holiday,
    @Default(false) bool closed,

    /// `absent`, `bunk`, `late`, `suspended`, `excused`, `present`, or `null`.
    String? worst,
    @Default(<MarkedClass>[]) List<MarkedClass> classes,
  }) = _CalendarDay;
  const CalendarDay._();

  /// From JSON.
  factory CalendarDay.fromJson(Map<String, dynamic> json) =>
      _$CalendarDayFromJson(json);

  /// The day as a local date.
  DateTime? get day => DateTime.tryParse(date);
}

/// One class of a day and the student's mark in it.
@freezed
abstract class MarkedClass with _$MarkedClass {
  /// Creates the row.
  const factory MarkedClass({
    @Default('') String period,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') String? endsAt,

    /// The subject, or the CRP's name for a CRP class.
    @Default('') String subject,

    /// `null` for a CRP class (it belongs to no subject, ADR 0004).
    int? course,
    @Default('') String group,
    @Default('') String kind,

    /// `regular`, `support`, `assessment`, `crp`.
    @Default('regular') String pool,
    @Default('') String state,
    @JsonKey(name: 'peer_learning') @Default(false) bool peerLearning,
    @Default(false) bool crp,

    /// What an Excused mark stands on (ADR 0002); `null` otherwise.
    @JsonKey(name: 'excused_by') ExcusedBy? excusedBy,
  }) = _MarkedClass;

  /// From JSON.
  factory MarkedClass.fromJson(Map<String, dynamic> json) =>
      _$MarkedClassFromJson(json);
}

/// The source of an Excused mark: `kind` is `leave` (the approved request
/// covering the day) or `exemption` (the issuing department and the reason,
/// `null` when the category is hidden from the student); any other kind
/// (a suspension, a hold) carries the server's `label`.
@freezed
abstract class ExcusedBy with _$ExcusedBy {
  /// Creates the source.
  const factory ExcusedBy({
    required String kind,
    String? department,
    String? reason,
    @JsonKey(name: 'off_campus') @Default(false) bool offCampus,

    /// The leave request's id (`kind: leave`).
    int? leave,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? label,
  }) = _ExcusedBy;

  /// From JSON.
  factory ExcusedBy.fromJson(Map<String, dynamic> json) =>
      _$ExcusedByFromJson(json);
}
