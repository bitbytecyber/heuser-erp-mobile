import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';

part 'student_brief.freezed.dart';
part 'student_brief.g.dart';

/// A guardian on a student's record: name, relationship and how to reach
/// them.
@freezed
abstract class GuardianBrief with _$GuardianBrief {
  /// Creates the guardian.
  const factory GuardianBrief({
    @Default('') String name,
    @Default('') String relation,
    @Default(<String>[]) List<String> contacts,
    @Default(false) bool primary,
  }) = _GuardianBrief;

  /// From JSON.
  factory GuardianBrief.fromJson(Map<String, dynamic> json) =>
      _$GuardianBriefFromJson(json);
}

/// How many discipline records a student has, and how many are open.
@freezed
abstract class DisciplineBrief with _$DisciplineBrief {
  /// Creates it.
  const factory DisciplineBrief({@Default(0) int count, @Default(0) int open}) =
      _DisciplineBrief;

  /// From JSON.
  factory DisciplineBrief.fromJson(Map<String, dynamic> json) =>
      _$DisciplineBriefFromJson(json);
}

/// A student's fee account in figures.
@freezed
abstract class FeesBrief with _$FeesBrief {
  /// Creates it.
  const factory FeesBrief({
    @Default('PKR') String currency,
    @Default(0) num billed,
    @Default(0) num paid,
    @Default(0) num outstanding,
  }) = _FeesBrief;

  /// From JSON.
  factory FeesBrief.fromJson(Map<String, dynamic> json) =>
      _$FeesBriefFromJson(json);
}

/// What staff see of a student (`GET students/{id}/360/`), the teacher's
/// and the office's view alike: who they
/// are, their guardians and the record's alerts, with [attendance] from the
/// A-Level standing (`academic-ops/…/attendance/standing/`, `null` when it
/// could not be read). The 360's own attendance and marks KPIs come from the
/// K-12 modules and read zero, so the app leaves them out.
@freezed
abstract class StudentBrief with _$StudentBrief {
  /// Creates the brief.
  const factory StudentBrief({
    required int id,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    String? avatar,
    @Default('') String status,
    @Default('') String gender,
    @JsonKey(name: 'campus_name') @Default('') String campusName,
    @Default(<GuardianBrief>[]) List<GuardianBrief> guardians,
    @Default(<String>[]) List<String> alerts,
    AttendanceStanding? attendance,

    /// The student's own phone numbers and emails.
    @Default(<String>[]) List<String> contacts,

    /// Discipline records (the 360's `discipline` section; `null` when it
    /// was not asked for or the viewer may not see it).
    DisciplineBrief? discipline,

    /// The fee account (the 360's `fees` section, likewise).
    FeesBrief? fees,

    /// Portal frozen by their counsellor; only sent to those who may read
    /// counselling (`counselling/marks/`).
    @Default(false) bool frozen,

    /// A Counselling flag in force, likewise.
    @Default(false) bool flagged,
  }) = _StudentBrief;

  /// From the cached JSON.
  factory StudentBrief.fromJson(Map<String, dynamic> json) =>
      _$StudentBriefFromJson(json);

  /// From the 360 payload (unwrapped).
  factory StudentBrief.fromServer(Map<String, dynamic> json) {
    final id = json['identity'] as Map<String, dynamic>? ?? const {};
    final profile =
        (json['sections'] as Map<String, dynamic>?)?['profile']
            as Map<String, dynamic>?;
    final data = profile?['data'] as Map<String, dynamic>?;
    Map<String, dynamic>? section(String key) {
      final s = (json['sections'] as Map<String, dynamic>?)?[key];
      return s is Map<String, dynamic> &&
              s['available'] == true &&
              s['data'] is Map<String, dynamic>
          ? s['data'] as Map<String, dynamic>
          : null;
    }

    final discipline = section('discipline');
    final fees = section('fees');
    return StudentBrief(
      id: (id['id'] as num?)?.toInt() ?? (json['student_id'] as num).toInt(),
      stdId: id['std_id'] as String? ?? '',
      fullName: id['full_name'] as String? ?? '',
      avatar: id['avatar'] as String?,
      status: id['database_status_display'] as String? ?? '',
      gender: id['gender_display'] as String? ?? '',
      campusName: id['campus_name'] as String? ?? '',
      guardians: [
        for (final g in data?['guardians'] as List<dynamic>? ?? const [])
          if (g is Map<String, dynamic>) _guardian(g),
      ],
      alerts: [
        for (final a in json['alerts'] as List<dynamic>? ?? const [])
          if (a is Map && a['message'] is String) a['message'] as String,
      ],
      contacts: [
        for (final c in id['contacts'] as List<dynamic>? ?? const [])
          if (c is Map && (c['value'] as String? ?? '').isNotEmpty)
            c['value'] as String,
      ],
      discipline: discipline == null
          ? null
          : DisciplineBrief(
              count: (discipline['count'] as num?)?.toInt() ?? 0,
              open: (discipline['open_count'] as num?)?.toInt() ?? 0,
            ),
      fees: fees == null
          ? null
          : FeesBrief(
              currency: fees['currency'] as String? ?? 'PKR',
              billed: fees['total_billed'] as num? ?? 0,
              paid: fees['total_paid'] as num? ?? 0,
              outstanding: fees['outstanding'] as num? ?? 0,
            ),
    );
  }
}

GuardianBrief _guardian(Map<String, dynamic> g) {
  final person =
      (g['guardian'] as Map<String, dynamic>?)?['person']
          as Map<String, dynamic>? ??
      const {};
  return GuardianBrief(
    name: person['full_name'] as String? ?? '',
    relation: g['relationship_type_display'] as String? ?? '',
    primary: g['is_primary_contact'] == true,
    contacts: [
      if ((person['cell_no'] as String? ?? '').isNotEmpty)
        person['cell_no'] as String,
      for (final c in person['contacts'] as List<dynamic>? ?? const [])
        if (c is Map && (c['value'] as String? ?? '').isNotEmpty)
          c['value'] as String,
    ],
  );
}
