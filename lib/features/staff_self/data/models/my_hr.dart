import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_hr.freezed.dart';
part 'my_hr.g.dart';

/// One day of your gate register (`hr.services.day_by_day`).
@freezed
abstract class GateDay with _$GateDay {
  /// Creates the day.
  const factory GateDay({
    required String date,
    @Default('present') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'time_in_at') String? timeInAt,
    @JsonKey(name: 'time_out_at') String? timeOutAt,
    @JsonKey(name: 'late_minutes') int? lateMinutes,
    @JsonKey(name: 'missing_checkout') @Default(false) bool missingCheckout,
  }) = _GateDay;

  /// From JSON.
  factory GateDay.fromJson(Map<String, dynamic> json) =>
      _$GateDayFromJson(json);
}

/// An upcoming HR meeting you are in (`meeting_row(hr=False)`: never HR's
/// own note).
@freezed
abstract class HrMeeting with _$HrMeeting {
  /// Creates the meeting.
  const factory HrMeeting({
    required int id,
    @Default('general') String kind,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default('') String purpose,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    @JsonKey(name: 'duration_minutes') @Default(30) int durationMinutes,
    @Default('') String place,
    @JsonKey(name: 'participant_note') @Default('') String participantNote,
    @JsonKey(name: 'my_role') String? myRole,
  }) = _HrMeeting;

  /// From JSON.
  factory HrMeeting.fromJson(Map<String, dynamic> json) =>
      _$HrMeetingFromJson(json);
}

/// An HR notice sent to you.
@freezed
abstract class HrNotice with _$HrNotice {
  /// Creates the notice.
  const factory HrNotice({
    required int id,
    @Default('') String title,
    @Default('') String body,
    @JsonKey(name: 'sent_at') String? sentAt,
    @Default(false) bool read,
  }) = _HrNotice;

  /// From JSON.
  factory HrNotice.fromJson(Map<String, dynamic> json) =>
      _$HrNoticeFromJson(json);
}

/// `GET hr/me/?month=`: your attendance with HR. `employee: false` for an
/// account that is not on the staff list.
@freezed
abstract class MyHr with _$MyHr {
  /// Creates the card.
  const factory MyHr({
    @Default(false) bool employee,
    @Default('') String from,
    @Default('') String to,
    @JsonKey(name: 'missing_checkouts') @Default(0) int missingCheckouts,
    @Default(<GateDay>[]) List<GateDay> days,
    @Default(<HrMeeting>[]) List<HrMeeting> meetings,
    @Default(<HrNotice>[]) List<HrNotice> notices,
  }) = _MyHr;

  /// From JSON.
  factory MyHr.fromJson(Map<String, dynamic> json) => _$MyHrFromJson(json);
}
