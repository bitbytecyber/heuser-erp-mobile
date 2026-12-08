import 'package:freezed_annotation/freezed_annotation.dart';

part 'ward_meeting.freezed.dart';
part 'ward_meeting.g.dart';

/// `GET parent-portal/child/{id}/meetings/`: meetings the family is called
/// to (the PNM with a parent, the Head of Academics' parent meeting),
/// coming up first. The office's note stays internal.
@freezed
abstract class WardMeetings with _$WardMeetings {
  /// Creates the list.
  const factory WardMeetings({
    @Default(<WardMeeting>[]) List<WardMeeting> meetings,
  }) = _WardMeetings;

  /// From JSON.
  factory WardMeetings.fromJson(Map<String, dynamic> json) =>
      _$WardMeetingsFromJson(json);
}

/// One meeting.
@freezed
abstract class WardMeeting with _$WardMeeting {
  /// Creates a meeting.
  const factory WardMeeting({
    required int id,
    @Default('') String kind,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default('') String purpose,
    @Default('') String rule,

    /// `to_schedule`, `scheduled`, `held`, `missed`, `cancelled`.
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'scheduled_for') String? scheduledFor,
    @JsonKey(name: 'held_at') String? heldAt,
    @JsonKey(name: 'undertaking_required')
    @Default(false)
    bool undertakingRequired,
    @JsonKey(name: 'undertaking_signed') @Default(false) bool undertakingSigned,
    @Default(false) bool upcoming,
  }) = _WardMeeting;
  const WardMeeting._();

  /// From JSON.
  factory WardMeeting.fromJson(Map<String, dynamic> json) =>
      _$WardMeetingFromJson(json);

  /// When it is set for, device-local.
  DateTime? get when =>
      scheduledFor == null ? null : DateTime.tryParse(scheduledFor!)?.toLocal();
}
