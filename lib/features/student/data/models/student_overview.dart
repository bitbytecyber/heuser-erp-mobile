import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_overview.freezed.dart';
part 'student_overview.g.dart';

/// `GET student-portal/overview/` (`assessment_ops/api_student.py`
/// `OverviewView`): who the student is, this year's programme and
/// subjects. Answered (200) under every Restriction, which it carries.
@freezed
abstract class StudentOverview with _$StudentOverview {
  /// Creates the payload.
  const factory StudentOverview({
    required OverviewStudent student,
    @Default('') String campus,
    String? year,
    String? program,
    @Default(<OverviewSubject>[]) List<OverviewSubject> subjects,

    /// Called to an office.
    Map<String, dynamic>? hold,

    /// Suspended today.
    Map<String, dynamic>? suspension,

    /// Portal frozen by the counsellor.
    Map<String, dynamic>? frozen,

    /// Portal blocked by a CRP Head.
    @JsonKey(name: 'crp_block') Map<String, dynamic>? crpBlock,
  }) = _StudentOverview;
  const StudentOverview._();

  /// From JSON.
  factory StudentOverview.fromJson(Map<String, dynamic> json) =>
      _$StudentOverviewFromJson(json);

  /// Suspended today: Appeals stay open (§49.2).
  bool get suspended => suspension != null;

  /// Any Restriction in force (the rest of the portal is closed).
  bool get restricted =>
      hold != null || suspension != null || frozen != null || crpBlock != null;
}

/// The student's name and ID.
@freezed
abstract class OverviewStudent with _$OverviewStudent {
  /// Creates the block.
  const factory OverviewStudent({
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
  }) = _OverviewStudent;

  /// From JSON.
  factory OverviewStudent.fromJson(Map<String, dynamic> json) =>
      _$OverviewStudentFromJson(json);
}

/// A subject this year, with the section (its teacher) and lab group.
@freezed
abstract class OverviewSubject with _$OverviewSubject {
  /// Creates the row.
  const factory OverviewSubject({
    required int course,
    @Default('') String name,
    String? section,
    @JsonKey(name: 'lab_group') String? labGroup,
  }) = _OverviewSubject;
  const OverviewSubject._();

  /// From JSON.
  factory OverviewSubject.fromJson(Map<String, dynamic> json) =>
      _$OverviewSubjectFromJson(json);

  /// The teacher, from a section named "AS ACC – Adeel Paperwala".
  String? get teacher {
    final s = section;
    if (s == null) return null;
    final i = s.indexOf('–');
    if (i < 0) return null;
    final name = s.substring(i + 1).trim();
    return name.isEmpty ? null : name;
  }
}

/// The contact details on the student's own profile (`GET me/profile/`),
/// as the web's "Profile & password" page shows them.
@freezed
abstract class ProfileContact with _$ProfileContact {
  /// Creates the block.
  const factory ProfileContact({
    @Default('') String email,
    @Default('') String phone,
    @Default('') String address,
    @Default('') String emergencyContact,
    @Default('') String emergencyRelation,
    @Default('') String firstName,
    @Default('') String lastName,

    /// The display name (`person.full_name`).
    @Default('') String fullName,
  }) = _ProfileContact;

  /// From JSON (the cache).
  factory ProfileContact.fromJson(Map<String, dynamic> json) =>
      _$ProfileContactFromJson(json);

  /// From the `me/profile/` body `{user, person, guardian}`.
  factory ProfileContact.fromProfile(Map<String, dynamic> body) {
    final user = body['user'];
    final person = body['person'];
    String s(Object? m, String key) {
      final v = m is Map ? m[key] : null;
      return v is String ? v.trim() : '';
    }

    return ProfileContact(
      email: s(user, 'email'),
      phone: s(person, 'cell_no'),
      address: s(person, 'address'),
      emergencyContact: s(person, 'emergency_contact'),
      emergencyRelation: s(person, 'emergency_contact_relation'),
      firstName: s(user, 'first_name'),
      lastName: s(user, 'last_name'),
      fullName: s(person, 'full_name'),
    );
  }
}

/// The overview page's data, fetched and cached together. [contact] is
/// `null` when the profile could not be read (the overview still shows).
@freezed
abstract class OverviewBundle with _$OverviewBundle {
  /// Creates the bundle.
  const factory OverviewBundle({
    required StudentOverview overview,
    ProfileContact? contact,
  }) = _OverviewBundle;

  /// From JSON (the cache).
  factory OverviewBundle.fromJson(Map<String, dynamic> json) =>
      _$OverviewBundleFromJson(json);
}
