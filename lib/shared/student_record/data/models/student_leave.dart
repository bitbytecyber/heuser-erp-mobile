import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_leave.freezed.dart';
part 'student_leave.g.dart';

/// Where a leave request stands (`academic_ops.models.LeaveStatus`).
enum LeaveStatus {
  /// Waiting for the Dean or the Head of Academics.
  @JsonValue('pending')
  pending,

  /// Granted.
  @JsonValue('approved')
  approved,

  /// Refused.
  @JsonValue('declined')
  declined,

  /// Withdrawn before a decision.
  @JsonValue('withdrawn')
  withdrawn,

  /// A status this build does not know.
  unknown,
}

/// `GET student-portal/leave/` (`LeaveView`): the student's leave requests
/// (never the internal decision note) and their uninformed absences. The
/// parent portal's `child/{id}/leave/` is the same payload plus the Ward's
/// [access] and, per absence, the documents it may still take.
@freezed
abstract class StudentLeave with _$StudentLeave {
  /// Creates the payload.
  const factory StudentLeave({
    @Default(<LeaveRow>[]) List<LeaveRow> leave,
    @Default(<AbsenceRow>[]) List<AbsenceRow> absences,

    /// Parent portal only: `full` or `read_only`.
    String? access,
  }) = _StudentLeave;

  /// From JSON.
  factory StudentLeave.fromJson(Map<String, dynamic> json) =>
      _$StudentLeaveFromJson(json);
}

/// One leave request (`_my_leave_row`).
@freezed
abstract class LeaveRow with _$LeaveRow {
  /// Creates a row.
  const factory LeaveRow({
    required int id,
    @JsonKey(name: 'start_date') required String startDate,
    @JsonKey(name: 'end_date') required String endDate,
    @Default(1) int days,
    @Default('') String reason,
    @JsonKey(unknownEnumValue: LeaveStatus.unknown)
    @Default(LeaveStatus.pending)
    LeaveStatus status,
    @JsonKey(name: 'received_at') String? receivedAt,

    /// `parent_email`, `student` or `guardian`.
    @Default('') String via,

    /// Parent portal only: who asked, in words ("A parent").
    @JsonKey(name: 'asked_by') @Default('') String askedBy,

    /// Granted on documents after an absence.
    @JsonKey(name: 'after_absence') @Default(false) bool afterAbsence,
    @JsonKey(name: 'has_document') @Default(false) bool hasDocument,

    /// Falls on an assessment: only the Head of Academics decides it.
    @JsonKey(name: 'covers_assessment') @Default(false) bool coversAssessment,
    @JsonKey(name: 'can_withdraw') @Default(false) bool canWithdraw,
  }) = _LeaveRow;

  /// From JSON.
  factory LeaveRow.fromJson(Map<String, dynamic> json) =>
      _$LeaveRowFromJson(json);
}

/// One uninformed absence and what became of it.
@freezed
abstract class AbsenceRow with _$AbsenceRow {
  /// Creates a row.
  const factory AbsenceRow({
    required String date,

    /// The case's id (parent portal; documents are sent against it).
    int? id,

    /// `open`, `no_contact` or `closed`.
    @Default('') String status,
    @JsonKey(name: 'documents_received_on') String? documentsReceivedOn,

    /// "Treated as leave", "Uninformed absence stands" or empty.
    @Default('') String decision,

    /// Parent portal: whether it still counts (Section 7.5) and which one
    /// it is in the year's running count.
    bool? counts,
    @JsonKey(name: 'running_count') int? runningCount,

    /// Parent portal: the documents sent so far, the last day they may be
    /// sent (2 working days), and whether this Guardian may send them now.
    @Default(<AbsenceDocument>[]) List<AbsenceDocument> documents,
    @JsonKey(name: 'documents_due_by') String? documentsDueBy,
    @JsonKey(name: 'can_send_documents') @Default(false) bool canSendDocuments,
  }) = _AbsenceRow;

  /// From JSON.
  factory AbsenceRow.fromJson(Map<String, dynamic> json) =>
      _$AbsenceRowFromJson(json);
}

/// A document sent for an absence.
@freezed
abstract class AbsenceDocument with _$AbsenceDocument {
  /// Creates a row.
  const factory AbsenceDocument({
    @Default('') String name,
    @JsonKey(name: 'uploaded_at') String? uploadedAt,
  }) = _AbsenceDocument;

  /// From JSON.
  factory AbsenceDocument.fromJson(Map<String, dynamic> json) =>
      _$AbsenceDocumentFromJson(json);
}
