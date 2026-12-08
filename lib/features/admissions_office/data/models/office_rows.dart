import 'package:freezed_annotation/freezed_annotation.dart';

part 'office_rows.freezed.dart';
part 'office_rows.g.dart';

/// One interview or sports trial on the office calendar
/// (`intake/office/sessions/?day=`, `services/office.py:sessions`).
/// [bucket] is the office's word for where it stands: `upcoming`,
/// `unassigned`, `eval` (held, waiting for the write-up), `done`,
/// `noshow`, `cancelled`.
@freezed
abstract class OfficeSession with _$OfficeSession {
  /// Creates a session.
  const factory OfficeSession({
    required int application,
    @Default('interview') String kind,
    int? id,
    @Default('') String name,
    @Default('') String reference,
    @Default('') String level,
    String? at,
    @Default(30) int minutes,
    @Default('') String state,
    SessionWho? who,
    @Default('') String bucket,
    @Default('') String outcome,
    @Default(false) bool locked,
    String? sport,
  }) = _OfficeSession;

  /// From JSON.
  factory OfficeSession.fromJson(Map<String, dynamic> json) =>
      _$OfficeSessionFromJson(json);
}

/// The interviewer or coach on a session.
@freezed
abstract class SessionWho with _$SessionWho {
  /// Creates it.
  const factory SessionWho({int? id, @Default('') String name}) = _SessionWho;

  /// From JSON.
  factory SessionWho.fromJson(Map<String, dynamic> json) =>
      _$SessionWhoFromJson(json);
}

/// One row of `GET intake/applications/` (`serializers.listing_row`).
@freezed
abstract class ApplicationRow with _$ApplicationRow {
  /// Creates a row.
  const factory ApplicationRow({
    required int id,
    @Default('') String reference,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @Default('') String level,
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    String? round,
    String? school,
    @JsonKey(name: 'officer_name') String? officerName,
    @JsonKey(name: 'submitted_at') String? submittedAt,
  }) = _ApplicationRow;

  /// From JSON.
  factory ApplicationRow.fromJson(Map<String, dynamic> json) =>
      _$ApplicationRowFromJson(json);
}

/// One page of applications (limit/offset).
@freezed
abstract class ApplicationRowsPage with _$ApplicationRowsPage {
  /// Creates the page.
  const factory ApplicationRowsPage({
    @Default(0) int count,
    String? next,
    @Default(<ApplicationRow>[]) List<ApplicationRow> results,
  }) = _ApplicationRowsPage;

  /// From JSON.
  factory ApplicationRowsPage.fromJson(Map<String, dynamic> json) =>
      _$ApplicationRowsPageFromJson(json);
}

/// `GET intake/offers/approvals/`, the parts the phone shows: offers
/// waiting for approval (decided on the web, where the figures can be
/// changed) and proposed rejections (decided here).
@freezed
abstract class AdmissionsApprovals with _$AdmissionsApprovals {
  /// Creates the queue.
  const factory AdmissionsApprovals({
    @Default(<WaitingOffer>[]) List<WaitingOffer> offers,
    @Default(<ProposedRejection>[]) List<ProposedRejection> rejections,
  }) = _AdmissionsApprovals;

  /// From JSON.
  factory AdmissionsApprovals.fromJson(Map<String, dynamic> json) =>
      _$AdmissionsApprovalsFromJson(json);
}

/// An offer waiting for the approver.
@freezed
abstract class WaitingOffer with _$WaitingOffer {
  /// Creates it.
  const factory WaitingOffer({
    required int id,
    required int application,
    @Default('') String candidate,
    @Default('') String reference,
    @Default(1) int version,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @Default(false) bool held,
  }) = _WaitingOffer;

  /// From JSON.
  factory WaitingOffer.fromJson(Map<String, dynamic> json) =>
      _$WaitingOfferFromJson(json);
}

/// A rejection the Admission Manager proposed, waiting for the decision.
@freezed
abstract class ProposedRejection with _$ProposedRejection {
  /// Creates it.
  const factory ProposedRejection({
    required int application,
    @Default('') String candidate,
    @Default('') String reference,
    String? reason,
  }) = _ProposedRejection;

  /// From JSON.
  factory ProposedRejection.fromJson(Map<String, dynamic> json) =>
      _$ProposedRejectionFromJson(json);
}
