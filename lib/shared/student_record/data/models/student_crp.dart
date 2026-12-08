import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_crp.freezed.dart';
part 'student_crp.g.dart';

/// `GET student-portal/crp/` (`crp/api_student.py`): open Career Readiness
/// Programs (not ones the student already holds a place in) and the
/// student's places with their CRP attendance (kept apart, ADR 0004).
@freezed
abstract class StudentCrp with _$StudentCrp {
  /// Creates the payload.
  const factory StudentCrp({
    @Default(<CrpOffer>[]) List<CrpOffer> open,
    @Default(<CrpPlace>[]) List<CrpPlace> mine,
  }) = _StudentCrp;

  /// From JSON.
  factory StudentCrp.fromJson(Map<String, dynamic> json) =>
      _$StudentCrpFromJson(json);
}

/// A subject reference (`{id, name}`).
@freezed
abstract class NamedRef with _$NamedRef {
  /// Creates the reference.
  const factory NamedRef({required int id, @Default('') String name}) =
      _NamedRef;

  /// From JSON.
  factory NamedRef.fromJson(Map<String, dynamic> json) =>
      _$NamedRefFromJson(json);
}

/// An open CRP (`crp_row` plus `suits_you`, `open_now`).
@freezed
abstract class CrpOffer with _$CrpOffer {
  /// Creates the row.
  const factory CrpOffer({
    required int id,
    @Default('') String name,
    @Default('') String description,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'signup_closes_on') String? signupClosesOn,
    @Default('0.00') String fee,
    @JsonKey(name: 'refund_leave_pct') @Default(100) int refundLeavePct,
    @JsonKey(name: 'suited_courses')
    @Default(<NamedRef>[])
    List<NamedRef> suitedCourses,
    @Default(<CrpGroupRow>[]) List<CrpGroupRow> groups,
    @JsonKey(name: 'suits_you') @Default(false) bool suitsYou,
    @JsonKey(name: 'open_now') @Default(false) bool openNow,
  }) = _CrpOffer;

  /// From JSON.
  factory CrpOffer.fromJson(Map<String, dynamic> json) =>
      _$CrpOfferFromJson(json);
}

/// One group of a CRP (`group_row`).
@freezed
abstract class CrpGroupRow with _$CrpGroupRow {
  /// Creates the row.
  const factory CrpGroupRow({
    required int id,
    @Default(1) int number,
    @Default('') String name,
    @JsonKey(name: 'seat_cap') @Default(0) int seatCap,
    @JsonKey(name: 'seats_left') @Default(0) int seatsLeft,
    @JsonKey(name: 'class_count') @Default(0) int classCount,
    @Default(0) int held,
    String? next,
    @Default(<CrpSlot>[]) List<CrpSlot> slots,
  }) = _CrpGroupRow;

  /// From JSON.
  factory CrpGroupRow.fromJson(Map<String, dynamic> json) =>
      _$CrpGroupRowFromJson(json);
}

/// A weekly time of a group (`slot_row`).
@freezed
abstract class CrpSlot with _$CrpSlot {
  /// Creates the slot.
  const factory CrpSlot({
    /// 0 = Monday.
    @Default(0) int weekday,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,
    @JsonKey(name: 'room_name') String? roomName,
  }) = _CrpSlot;

  /// From JSON.
  factory CrpSlot.fromJson(Map<String, dynamic> json) =>
      _$CrpSlotFromJson(json);
}

/// One of the student's places (`membership_row`).
@freezed
abstract class CrpPlace with _$CrpPlace {
  /// Creates the row.
  const factory CrpPlace({
    required int id,
    @JsonKey(name: 'crp_name') @Default('') String crpName,
    @JsonKey(name: 'group_name') @Default('') String groupName,

    /// `held`, `active`, `left`, `withdrawn`, `completed`, `not_completed`.
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'joined_on') String? joinedOn,
    @JsonKey(name: 'fee_due') @Default('0.00') String feeDue,
    @JsonKey(name: 'hold_expires_on') String? holdExpiresOn,
    String? invoice,
    CrpFigure? figure,
    CrpWithdrawalRow? withdrawal,

    /// The student may still leave: a live place before the group's second
    /// class. Only a CRP Head can take them off after that.
    @JsonKey(name: 'can_leave') @Default(false) bool canLeave,
  }) = _CrpPlace;

  /// From JSON.
  factory CrpPlace.fromJson(Map<String, dynamic> json) =>
      _$CrpPlaceFromJson(json);
}

/// CRP attendance (`percent.figure`): never mixed with class attendance.
@freezed
abstract class CrpFigure with _$CrpFigure {
  /// Creates the figure.
  const factory CrpFigure({
    @Default(0) int delivered,
    @Default(0) int attended,
    double? percent,
    @Default(false) bool active,
    @JsonKey(name: 'activates_in') @Default(0) int activatesIn,
    @Default(0) int remaining,
  }) = _CrpFigure;

  /// From JSON.
  factory CrpFigure.fromJson(Map<String, dynamic> json) =>
      _$CrpFigureFromJson(json);
}

/// A withdrawal by the CRP Head, and any appeal.
@freezed
abstract class CrpWithdrawalRow with _$CrpWithdrawalRow {
  /// Creates the row.
  const factory CrpWithdrawalRow({
    required int id,
    @Default('') String reason,
    @JsonKey(name: 'decided_on') String? decidedOn,
    @JsonKey(name: 'appeal_by') String? appealBy,
    @JsonKey(name: 'reinstated_on') String? reinstatedOn,
    CrpAppealRow? appeal,
  }) = _CrpWithdrawalRow;

  /// From JSON.
  factory CrpWithdrawalRow.fromJson(Map<String, dynamic> json) =>
      _$CrpWithdrawalRowFromJson(json);
}

/// An appeal to the Head of Academics.
@freezed
abstract class CrpAppealRow with _$CrpAppealRow {
  /// Creates the row.
  const factory CrpAppealRow({
    required int id,

    /// `pending`, `upheld`, `dismissed`.
    @Default('') String status,
    @Default('') String grounds,
    @Default('') String decision,
  }) = _CrpAppealRow;

  /// From JSON.
  factory CrpAppealRow.fromJson(Map<String, dynamic> json) =>
      _$CrpAppealRowFromJson(json);
}

/// `GET crp/groups/{id}/check/`: whether the student can join, and if
/// not, why (`clash` names the class; `full`, `window_closed`, …).
@freezed
abstract class CrpCheck with _$CrpCheck {
  /// Creates the result.
  const factory CrpCheck({
    @Default(false) bool allowed,
    String? code,
    @Default('') String detail,
    String? fee,
  }) = _CrpCheck;

  /// From JSON.
  factory CrpCheck.fromJson(Map<String, dynamic> json) =>
      _$CrpCheckFromJson(json);
}
