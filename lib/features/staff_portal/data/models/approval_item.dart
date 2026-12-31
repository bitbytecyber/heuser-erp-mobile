import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/offer_lines.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';

part 'approval_item.freezed.dart';
part 'approval_item.g.dart';

/// What kind of decision an [ApprovalItem] asks for.
enum ApprovalKind {
  /// A student's or guardian's Leave request (operations leave, ADR 0003).
  @JsonValue('leave')
  leave,

  /// A student's application to tutor in Peer Learning.
  @JsonValue('tutor')
  tutor,

  /// An appeal against a CRP withdrawal.
  @JsonValue('crp_appeal')
  crpAppeal,

  /// A request in the HR leave queue.
  @JsonValue('staff_leave')
  staffLeave,

  /// An admissions offer waiting for approval (approve, or hold with a
  /// reason).
  @JsonValue('adm_offer')
  admOffer,

  /// An instalment plan proposed on an admissions offer.
  @JsonValue('adm_plan')
  admPlan,

  /// A rejection of an application the Admission Manager proposed.
  @JsonValue('adm_rejection')
  admRejection,

  /// A member of staff asking to interview applicants.
  @JsonValue('adm_interviewer')
  admInterviewer,

  /// A kind this version of the app does not know (shown, not decided).
  unknown,
}

/// One decision waiting on the person (`staff-portal/approvals/` items).
/// The common fields first; the rest belong to some kinds only.
@freezed
abstract class ApprovalItem with _$ApprovalItem {
  /// Creates the item.
  const factory ApprovalItem({
    @JsonKey(unknownEnumValue: ApprovalKind.unknown) required ApprovalKind kind,

    /// The id at the kind's own decide endpoint (a number or a UUID).
    required String id,
    @Default('') String name,

    /// The student's ID or the employee's code.
    @Default('') String code,
    @JsonKey(name: 'filed_at') String? filedAt,
    @Default('') String reason,

    /// A student's id (all but staff leave).
    int? student,

    // Leave (both kinds).
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    int? days,

    /// `parent_email`, `student` or `guardian`.
    String? via,
    @JsonKey(name: 'covers_assessment') @Default(false) bool coversAssessment,
    @JsonKey(name: 'received_before_the_day') bool? receivedBeforeTheDay,
    @JsonKey(name: 'document_url') String? documentUrl,

    // Peer Learning.
    String? subject,
    String? route,
    @JsonKey(name: 'raised_by') String? raisedBy,

    // CRP appeal.
    String? programme,
    String? group,
    @JsonKey(name: 'filed_as') String? filedAs,
    @JsonKey(name: 'withdrawal_reason') String? withdrawalReason,
    @JsonKey(name: 'withdrawn_on') String? withdrawnOn,

    // Staff leave.
    String? audience,
    @JsonKey(name: 'leave_type') String? leaveType,
    @JsonKey(name: 'half_day') @Default(false) bool halfDay,

    // Admissions (`programme` above is the level and cycle). The application
    // behind an offer, plan or rejection; the offer a plan is on.
    int? application,
    int? offer,
    int? version,
    @Default(false) bool held,
    @JsonKey(name: 'hold_note') @Default('') String holdNote,
    @JsonKey(name: 'held_at') String? heldAt,
    String? deadline,
    @Default('') String conditions,
    @Default(<OfferGrant>[]) List<OfferGrant> scholarships,
    @JsonKey(name: 'scholarship_percent') String? scholarshipPercent,
    @JsonKey(name: 'due_now') String? dueNow,
    String? monthly,
    @Default(<OfferFeeLine>[]) List<OfferFeeLine> fees,

    /// The instalment plan's template name.
    String? plan,
  }) = _ApprovalItem;

  /// From JSON.
  factory ApprovalItem.fromJson(Map<String, dynamic> json) =>
      _$ApprovalItemFromJson(json);
}

/// Everything waiting on the person at their campus, oldest first
/// (`GET staff-portal/approvals/`). [kinds] are those they decide at all.
@freezed
abstract class ApprovalsInbox with _$ApprovalsInbox {
  /// Creates the inbox.
  const factory ApprovalsInbox({
    required CampusRef campus,
    @Default(<String>[]) List<String> kinds,
    @Default(<ApprovalItem>[]) List<ApprovalItem> items,
  }) = _ApprovalsInbox;

  /// From JSON.
  factory ApprovalsInbox.fromJson(Map<String, dynamic> json) =>
      _$ApprovalsInboxFromJson(json);
}

/// Beside a Peer Learning application: the student's band and running
/// average in the subject, their attendance in it, and what rules them out
/// (`staff-portal/approvals/tutor/<id>/facts/`).
@freezed
abstract class TutorFacts with _$TutorFacts {
  /// Creates the facts.
  const factory TutorFacts({
    String? band,
    double? average,
    double? attendance,
    @Default(<String>[]) List<String> blocks,
  }) = _TutorFacts;

  /// From JSON.
  factory TutorFacts.fromJson(Map<String, dynamic> json) =>
      _$TutorFactsFromJson(json);
}

/// A student row from the search (`GET students/summary/?search=`).
@freezed
abstract class FoundStudent with _$FoundStudent {
  /// Creates the row.
  const factory FoundStudent({
    required int id,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    String? avatar,
    @JsonKey(name: 'database_status_display') @Default('') String status,

    /// Portal frozen by their counsellor; only sent to those who may read
    /// counselling (`counselling/marks/`).
    @Default(false) bool frozen,

    /// A Counselling flag in force, likewise.
    @Default(false) bool flagged,
  }) = _FoundStudent;

  /// From JSON.
  factory FoundStudent.fromJson(Map<String, dynamic> json) =>
      _$FoundStudentFromJson(json);
}
