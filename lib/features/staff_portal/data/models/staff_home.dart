import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_home.freezed.dart';
part 'staff_home.g.dart';

/// The campus a Staff read is about.
@freezed
abstract class CampusRef with _$CampusRef {
  /// Creates the campus.
  const factory CampusRef({required int id, @Default('') String name}) =
      _CampusRef;

  /// From JSON.
  factory CampusRef.fromJson(Map<String, dynamic> json) =>
      _$CampusRefFromJson(json);
}

/// One line of the live board: how many students stand where right now.
/// The buckets `in`, `out`, `absent` and `leave` add up to [strength];
/// [late] is apart (a student marked Late may be in or gone).
@freezed
abstract class BoardTally with _$BoardTally {
  /// Creates the tally.
  const factory BoardTally({
    /// The group's key for the drill-down (`null` for the campus).
    String? key,
    @Default('') String label,
    @Default(0) int strength,
    @JsonKey(name: 'in') @Default(0) int inNow,
    @Default(0) int out,
    @Default(0) int late,
    @Default(0) int absent,
    @Default(0) int leave,
  }) = _BoardTally;

  /// From JSON.
  factory BoardTally.fromJson(Map<String, dynamic> json) =>
      _$BoardTallyFromJson(json);
}

/// The attendance live board (`home.board`): the campus and each group
/// (homeroom section, else programme) as of [asOf].
@freezed
abstract class LiveBoard with _$LiveBoard {
  /// Creates the board.
  const factory LiveBoard({
    @JsonKey(name: 'as_of') required String asOf,
    required BoardTally totals,
    @Default(<BoardTally>[]) List<BoardTally> groups,
  }) = _LiveBoard;

  /// From JSON.
  factory LiveBoard.fromJson(Map<String, dynamic> json) =>
      _$LiveBoardFromJson(json);
}

/// The register so far today (`home.register`): the % attended of the
/// classes marked, and how many classes are on and marked.
@freezed
abstract class RegisterToday with _$RegisterToday {
  /// Creates it.
  const factory RegisterToday({
    double? percent,
    @Default(0) int classes,
    @JsonKey(name: 'classes_marked') @Default(0) int classesMarked,
  }) = _RegisterToday;

  /// From JSON.
  factory RegisterToday.fromJson(Map<String, dynamic> json) =>
      _$RegisterTodayFromJson(json);
}

/// What waits on the caller (`home.approvals`): the kinds they decide and
/// how many of each.
@freezed
abstract class ApprovalCounts with _$ApprovalCounts {
  /// Creates the counts.
  const factory ApprovalCounts({
    @Default(<String>[]) List<String> kinds,
    @Default(<String, int>{}) Map<String, int> counts,
    @Default(0) int total,
  }) = _ApprovalCounts;

  /// From JSON.
  factory ApprovalCounts.fromJson(Map<String, dynamic> json) =>
      _$ApprovalCountsFromJson(json);
}

/// The admissions office's day (`home.admissions`).
@freezed
abstract class AdmissionsToday with _$AdmissionsToday {
  /// Creates it.
  const factory AdmissionsToday({
    @Default(0) int pipeline,
    @JsonKey(name: 'interviews_today') @Default(0) int interviewsToday,
    @JsonKey(name: 'offers_to_approve') @Default(0) int offersToApprove,
    @JsonKey(name: 'to_enrol') @Default(0) int toEnrol,
  }) = _AdmissionsToday;

  /// From JSON.
  factory AdmissionsToday.fromJson(Map<String, dynamic> json) =>
      _$AdmissionsTodayFromJson(json);
}

/// Whether the person works the Helpdesk queue (`home.helpdesk`: the Admin
/// group while the `support` switch is on).
@freezed
abstract class HelpdeskToday with _$HelpdeskToday {
  /// Creates it.
  const factory HelpdeskToday({@Default(false) bool queue}) = _HelpdeskToday;

  /// From JSON.
  factory HelpdeskToday.fromJson(Map<String, dynamic> json) =>
      _$HelpdeskTodayFromJson(json);
}

/// Today for office staff (`GET staff-portal/home/`,
/// `academic_ops/api_staff_portal.py`): each part `null` when the person
/// may not see it.
@freezed
abstract class StaffHome with _$StaffHome {
  /// Creates it.
  const factory StaffHome({
    required String date,
    required CampusRef campus,
    LiveBoard? board,
    RegisterToday? register,
    @Default(ApprovalCounts()) ApprovalCounts approvals,
    AdmissionsToday? admissions,
    HelpdeskToday? helpdesk,
  }) = _StaffHome;

  /// From JSON.
  factory StaffHome.fromJson(Map<String, dynamic> json) =>
      _$StaffHomeFromJson(json);
}

/// One student behind a board figure (`GET staff-portal/board/`).
@freezed
abstract class BoardStudent with _$BoardStudent {
  /// Creates the row.
  const factory BoardStudent({
    required int id,
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('') String group,

    /// Their last gate event today, if any.
    String? at,
  }) = _BoardStudent;

  /// From JSON.
  factory BoardStudent.fromJson(Map<String, dynamic> json) =>
      _$BoardStudentFromJson(json);
}
