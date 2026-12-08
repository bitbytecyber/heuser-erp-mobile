import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';

part 'student_peer.freezed.dart';
part 'student_peer.g.dart';

/// Where a tutor approval stands (`peer_learning.models.ApprovalStatus`).
enum ApprovalStatus {
  /// Applied, waiting for a decision.
  @JsonValue('applied')
  applied,

  /// Offered by staff, waiting for the student.
  @JsonValue('offered')
  offered,

  /// Approved: the student can run classes.
  @JsonValue('approved')
  approved,

  /// Not approved.
  @JsonValue('rejected')
  rejected,

  /// The student declined an offer.
  @JsonValue('declined')
  declined,

  /// Withdrawn.
  @JsonValue('withdrawn')
  withdrawn,

  /// Revoked by an approver.
  @JsonValue('revoked')
  revoked,

  /// Stood down.
  @JsonValue('stood_down')
  stoodDown,

  /// A status this build does not know.
  unknown,
}

/// `GET student-portal/peer-learning/` (`peer_learning/api_student.py`).
@freezed
abstract class StudentPeer with _$StudentPeer {
  /// Creates the payload.
  const factory StudentPeer({
    @Default(<TutorApprovalRow>[]) List<TutorApprovalRow> approvals,
    @JsonKey(name: 'can_apply') @Default(<NamedRef>[]) List<NamedRef> canApply,

    /// Why the student can't tutor now ("On probation", …).
    @Default(<String>[]) List<String> blocks,
    @JsonKey(name: 'to_join')
    @Default(<PeerClassRow>[])
    List<PeerClassRow> toJoin,
    @Default(<PeerClassRow>[]) List<PeerClassRow> teaching,
    @Default(<PeriodOption>[]) List<PeriodOption> periods,
    @Default(<RoomOption>[]) List<RoomOption> rooms,
    @JsonKey(name: 'last_day') String? lastDay,
  }) = _StudentPeer;

  /// From JSON.
  factory StudentPeer.fromJson(Map<String, dynamic> json) =>
      _$StudentPeerFromJson(json);
}

/// A tutor application or offer (`approval_row`); who raised it is not
/// shown to the student.
@freezed
abstract class TutorApprovalRow with _$TutorApprovalRow {
  /// Creates the row.
  const factory TutorApprovalRow({
    required int id,
    @Default(0) int course,
    @Default('') String subject,

    /// `application` or `offer`.
    @Default('') String route,
    @JsonKey(unknownEnumValue: ApprovalStatus.unknown)
    @Default(ApprovalStatus.applied)
    ApprovalStatus status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @Default('') String note,
    @JsonKey(name: 'decision_note') @Default('') String decisionNote,
    @JsonKey(name: 'end_reason') @Default('') String endReason,
  }) = _TutorApprovalRow;

  /// From JSON.
  factory TutorApprovalRow.fromJson(Map<String, dynamic> json) =>
      _$TutorApprovalRowFromJson(json);
}

/// A Peer Learning class (`class_row`); [roster] only for the tutor.
@freezed
abstract class PeerClassRow with _$PeerClassRow {
  /// Creates the row.
  const factory PeerClassRow({
    required int id,
    @Default('') String title,
    @Default('') String subject,
    @Default('') String tutor,
    @Default(0) int approval,
    @Default('') String room,
    @JsonKey(name: 'room_id') int? roomId,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,

    /// 0 = Monday.
    @Default(0) int weekday,
    @JsonKey(name: 'starts_on') String? startsOn,
    String? until,
    @Default(false) bool series,
    @Default(0) int capacity,
    @Default(0) int joined,
    @Default(false) bool cancelled,
    @JsonKey(name: 'cancel_reason') @Default('') String cancelReason,
    PeerSessionRow? next,
    @Default(<PeerSessionRow>[]) List<PeerSessionRow> upcoming,

    /// The tutor's own class only: sessions cancelled from today on.
    @JsonKey(name: 'cancelled_sessions')
    @Default(<PeerSessionRow>[])
    List<PeerSessionRow> cancelledSessions,
    List<RosterRow>? roster,
    @JsonKey(name: 'is_joined') @Default(false) bool isJoined,
  }) = _PeerClassRow;

  /// From JSON.
  factory PeerClassRow.fromJson(Map<String, dynamic> json) =>
      _$PeerClassRowFromJson(json);
}

/// One session of a class (`session_row`).
@freezed
abstract class PeerSessionRow with _$PeerSessionRow {
  /// Creates the row.
  const factory PeerSessionRow({
    required int id,
    required String date,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,
    String? room,
    @Default(false) bool cancelled,
    @JsonKey(name: 'cancel_note') @Default('') String cancelNote,
  }) = _PeerSessionRow;

  /// From JSON.
  factory PeerSessionRow.fromJson(Map<String, dynamic> json) =>
      _$PeerSessionRowFromJson(json);
}

/// Who joined (names only: never marks or contact details).
@freezed
abstract class RosterRow with _$RosterRow {
  /// Creates the row.
  const factory RosterRow({
    required int student,
    @Default('') String name,
    @JsonKey(name: 'joined_on') String? joinedOn,
  }) = _RosterRow;

  /// From JSON.
  factory RosterRow.fromJson(Map<String, dynamic> json) =>
      _$RosterRowFromJson(json);
}

/// A teaching period for the class form.
@freezed
abstract class PeriodOption with _$PeriodOption {
  /// Creates the option.
  const factory PeriodOption({
    required int id,
    @Default('') String name,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,
  }) = _PeriodOption;

  /// From JSON.
  factory PeriodOption.fromJson(Map<String, dynamic> json) =>
      _$PeriodOptionFromJson(json);
}

/// A room for the class form.
@freezed
abstract class RoomOption with _$RoomOption {
  /// Creates the option.
  const factory RoomOption({
    required int id,
    @Default('') String name,
    int? capacity,
  }) = _RoomOption;

  /// From JSON.
  factory RoomOption.fromJson(Map<String, dynamic> json) =>
      _$RoomOptionFromJson(json);
}

/// `GET peer-learning/classes/{id}/check/`: what stops a join, and what
/// only warns.
@freezed
abstract class PeerCheck with _$PeerCheck {
  /// Creates the result.
  const factory PeerCheck({
    @Default(<String>[]) List<String> blocks,
    @Default(<String>[]) List<String> warnings,
  }) = _PeerCheck;

  /// From JSON.
  factory PeerCheck.fromJson(Map<String, dynamic> json) =>
      _$PeerCheckFromJson(json);
}
