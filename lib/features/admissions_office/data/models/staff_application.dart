import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_application.freezed.dart';
part 'staff_application.g.dart';

/// `GET intake/applications/{id}/` as the office reads it
/// (`serializers.application(staff=True)` plus the view's `offers`): the
/// parts the phone shows.
@freezed
abstract class StaffApplication with _$StaffApplication {
  /// Creates the application.
  const factory StaffApplication({
    required int id,
    @Default('') String reference,
    @Default('') String cycle,
    String? round,
    @Default('') String level,
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @JsonKey(name: 'school_name') @Default('') String schoolName,
    @JsonKey(name: 'city_name') @Default('') String cityName,
    @JsonKey(name: 'officer_name') String? officerName,
    @JsonKey(name: 'rejection_pending') @Default(false) bool rejectionPending,
    @JsonKey(name: 'documents_cleared') @Default(false) bool documentsCleared,
    @Default(ApplicantProfile()) ApplicantProfile profile,
    @Default(<ApplicantGuardian>[]) List<ApplicantGuardian> guardians,
    @Default(<ApplicationDocumentRow>[]) List<ApplicationDocumentRow> documents,
    ApplicationInterview? interview,
    @Default(<StaffOffer>[]) List<StaffOffer> offers,
  }) = _StaffApplication;

  /// From JSON.
  factory StaffApplication.fromJson(Map<String, dynamic> json) =>
      _$StaffApplicationFromJson(json);
}

/// The applicant's own details.
@freezed
abstract class ApplicantProfile with _$ApplicantProfile {
  /// Creates it.
  const factory ApplicantProfile({
    @Default('') String email,
    @Default('') String mobile,
    @JsonKey(name: 'date_of_birth') String? dateOfBirth,
  }) = _ApplicantProfile;

  /// From JSON.
  factory ApplicantProfile.fromJson(Map<String, dynamic> json) =>
      _$ApplicantProfileFromJson(json);
}

/// A parent or guardian on the form.
@freezed
abstract class ApplicantGuardian with _$ApplicantGuardian {
  /// Creates it.
  const factory ApplicantGuardian({
    required int id,
    @Default('') String relation,
    @JsonKey(name: 'first_name') @Default('') String firstName,
    @JsonKey(name: 'last_name') @Default('') String lastName,
    @Default('') String mobile,
    @Default('') String email,
  }) = _ApplicantGuardian;

  /// From JSON.
  factory ApplicantGuardian.fromJson(Map<String, dynamic> json) =>
      _$ApplicantGuardianFromJson(json);
}

/// One required document and where it stands: `pending` (uploaded, not
/// reviewed), `approved`, `rejected`, `later` or `missing`.
@freezed
abstract class ApplicationDocumentRow with _$ApplicationDocumentRow {
  /// Creates it.
  const factory ApplicationDocumentRow({
    required int id,
    @Default('') String name,
    @Default('missing') String state,
    @Default('') String reason,
  }) = _ApplicationDocumentRow;

  /// From JSON.
  factory ApplicationDocumentRow.fromJson(Map<String, dynamic> json) =>
      _$ApplicationDocumentRowFromJson(json);
}

/// The live interview: [state] is `upcoming`, `delayed`, `held`,
/// `cancelled`, `no_show` or `completed`; [locked] once completed.
@freezed
abstract class ApplicationInterview with _$ApplicationInterview {
  /// Creates it.
  const factory ApplicationInterview({
    required int id,
    @Default('upcoming') String state,
    @JsonKey(name: 'starts_at') String? startsAt,
    @JsonKey(name: 'interviewer_name') String? interviewerName,
    @Default('') String outcome,
    @Default(false) bool locked,
  }) = _ApplicationInterview;

  /// From JSON.
  factory ApplicationInterview.fromJson(Map<String, dynamic> json) =>
      _$ApplicationInterviewFromJson(json);
}

/// One version of an offer, with its payments.
@freezed
abstract class StaffOffer with _$StaffOffer {
  /// Creates it.
  const factory StaffOffer({
    required int id,
    @Default(1) int version,
    @Default('') String state,
    @JsonKey(name: 'state_label') @Default('') String stateLabel,
    String? deadline,
    @Default(<OfferInstalment>[]) List<OfferInstalment> instalments,
  }) = _StaffOffer;

  /// From JSON.
  factory StaffOffer.fromJson(Map<String, dynamic> json) =>
      _$StaffOfferFromJson(json);
}

/// A payment due on an offer; amounts are decimal strings.
@freezed
abstract class OfferInstalment with _$OfferInstalment {
  /// Creates it.
  const factory OfferInstalment({
    required int id,
    @Default(1) int sequence,
    @Default('') String amount,
    @JsonKey(name: 'due_date') String? dueDate,
    @Default(false) bool paid,
    @Default('0') String remaining,
  }) = _OfferInstalment;

  /// From JSON.
  factory OfferInstalment.fromJson(Map<String, dynamic> json) =>
      _$OfferInstalmentFromJson(json);
}
