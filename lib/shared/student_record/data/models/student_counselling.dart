import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_counselling.freezed.dart';
part 'student_counselling.g.dart';

/// Where a commitment stands (`subject_change.models.CommitmentStatus`).
enum CommitmentStatus {
  /// Waiting for the student's answer.
  @JsonValue('awaiting')
  awaiting,

  /// Accepted.
  @JsonValue('accepted')
  accepted,

  /// Rejected (with a reason).
  @JsonValue('rejected')
  rejected,

  /// Not answered in time.
  @JsonValue('not_answered')
  notAnswered,

  /// Kept.
  @JsonValue('kept')
  kept,

  /// Broken.
  @JsonValue('broken')
  broken,

  /// Dropped by the counsellor.
  @JsonValue('dropped')
  dropped,

  /// A status this build does not know.
  unknown,
}

/// `GET student-portal/counselling/` (`MyCounsellingView`): the assigned
/// counsellor, sessions coming up and past, and commitments.
@freezed
abstract class StudentCounselling with _$StudentCounselling {
  /// Creates the payload.
  const factory StudentCounselling({
    String? counsellor,
    @Default(<CounsellingMeeting>[]) List<CounsellingMeeting> upcoming,
    @Default(<CounsellingMeeting>[]) List<CounsellingMeeting> past,
    @Default(<Commitment>[]) List<Commitment> commitments,
  }) = _StudentCounselling;

  /// From JSON.
  factory StudentCounselling.fromJson(Map<String, dynamic> json) =>
      _$StudentCounsellingFromJson(json);
}

/// One counselling session (`_my_session`): never the private note.
@freezed
abstract class CounsellingMeeting with _$CounsellingMeeting {
  /// Creates a session.
  const factory CounsellingMeeting({
    required int id,

    /// `wellness`, `academic` or `career`.
    @JsonKey(name: 'session_type') @Default('') String sessionType,
    @JsonKey(name: 'type_label') @Default('') String typeLabel,

    /// `proposed`, `held`, `missed` or `cancelled`.
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @Default('') String topic,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    @Default('') String place,
    @JsonKey(name: 'held_on') String? heldOn,
    String? counsellor,

    /// What the counsellor wrote for the student (held sessions only).
    @JsonKey(name: 'student_note') @Default('') String studentNote,
  }) = _CounsellingMeeting;

  /// From JSON.
  factory CounsellingMeeting.fromJson(Map<String, dynamic> json) =>
      _$CounsellingMeetingFromJson(json);
}

/// One commitment agreed in a session (`commitments.as_dict`).
@freezed
abstract class Commitment with _$Commitment {
  /// Creates a commitment.
  const factory Commitment({
    required int id,
    int? session,
    @Default('') String what,
    @JsonKey(name: 'due_on') String? dueOn,
    @Default('') String consequence,
    @JsonKey(unknownEnumValue: CommitmentStatus.unknown)
    @Default(CommitmentStatus.awaiting)
    CommitmentStatus status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'answer_by') String? answerBy,
    @JsonKey(name: 'responded_at') String? respondedAt,
    @JsonKey(name: 'reject_reason') @Default('') String rejectReason,
    @JsonKey(name: 'closed_at') String? closedAt,
    @JsonKey(name: 'close_note') @Default('') String closeNote,
    int? revises,

    /// The session it was agreed in. Absent from older cached payloads.
    @JsonKey(name: 'session_info') CommitmentSession? sessionInfo,
  }) = _Commitment;

  /// From JSON.
  factory Commitment.fromJson(Map<String, dynamic> json) =>
      _$CommitmentFromJson(json);
}

/// The session a commitment was agreed in (`session_info`).
@freezed
abstract class CommitmentSession with _$CommitmentSession {
  /// Creates the block.
  const factory CommitmentSession({
    @JsonKey(name: 'session_type') @Default('') String sessionType,
    @JsonKey(name: 'type_label') @Default('') String typeLabel,
    @Default('') String topic,
    @JsonKey(name: 'held_on') String? heldOn,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
  }) = _CommitmentSession;

  /// From JSON.
  factory CommitmentSession.fromJson(Map<String, dynamic> json) =>
      _$CommitmentSessionFromJson(json);
}
