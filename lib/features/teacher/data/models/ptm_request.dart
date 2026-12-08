import 'package:freezed_annotation/freezed_annotation.dart';

part 'ptm_request.freezed.dart';
part 'ptm_request.g.dart';

/// A parent–teacher meeting request (`communication/serializers.py`): to a
/// teacher from a guardian, or from the teacher inviting a student's
/// guardians. `pending` → `responded` → `closed`.
@freezed
abstract class PtmRequest with _$PtmRequest {
  /// Creates the request.
  const factory PtmRequest({
    required String id,
    required int student,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'student_std_id') @Default('') String studentStdId,
    @JsonKey(name: 'guardian_name') String? guardianName,
    @JsonKey(name: 'guardian_names')
    @Default(<String>[])
    List<String> guardianNames,
    @JsonKey(name: 'requester_name') @Default('') String requesterName,
    @JsonKey(name: 'teacher_name') String? teacherName,
    @Default('') String subject,
    @Default('') String message,
    @Default('general_update') String action,
    @JsonKey(name: 'action_display') @Default('') String actionDisplay,
    @JsonKey(name: 'ptm_time') String? ptmTime,
    @Default('pending') String status,
    @JsonKey(name: 'admin_comment') @Default('') String comment,
    @JsonKey(name: 'responded_by_name') String? respondedByName,
    @JsonKey(name: 'responded_at') String? respondedAt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _PtmRequest;

  /// From JSON.
  factory PtmRequest.fromJson(Map<String, dynamic> json) =>
      _$PtmRequestFromJson(json);
}

/// A page of `GET ptm-requests/`.
@freezed
abstract class PtmPage with _$PtmPage {
  /// Creates the page.
  const factory PtmPage({
    @Default(0) int count,
    @Default(<PtmRequest>[]) List<PtmRequest> results,
  }) = _PtmPage;

  /// From JSON.
  factory PtmPage.fromJson(Map<String, dynamic> json) =>
      _$PtmPageFromJson(json);
}

/// A guardian of a student (`ptm-requests/guardians-for-student/`).
@freezed
abstract class GuardianContact with _$GuardianContact {
  /// Creates the contact.
  const factory GuardianContact({
    @JsonKey(name: 'guardian_id') required int guardianId,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @JsonKey(name: 'relationship_type') @Default('') String relationship,
    @JsonKey(name: 'is_primary_contact') @Default(false) bool isPrimary,
  }) = _GuardianContact;

  /// From JSON.
  factory GuardianContact.fromJson(Map<String, dynamic> json) =>
      _$GuardianContactFromJson(json);
}

/// `ptm-requests/my-teacher/`: the caller as a teacher.
@freezed
abstract class PtmSelf with _$PtmSelf {
  /// Creates the record.
  const factory PtmSelf({
    int? teacher,
    @JsonKey(name: 'teacher_name') @Default('') String teacherName,
    @Default('') String email,
  }) = _PtmSelf;

  /// From JSON.
  factory PtmSelf.fromJson(Map<String, dynamic> json) =>
      _$PtmSelfFromJson(json);
}
