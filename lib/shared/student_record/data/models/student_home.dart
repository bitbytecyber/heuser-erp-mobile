import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';

part 'student_home.freezed.dart';
part 'student_home.g.dart';

/// `GET api/v1/student-portal/home/` (`assessment_ops/api_student_home.py`):
/// everything the Today tab draws in one payload. Under a [restriction]
/// every block but [student] is `null`.
@freezed
abstract class StudentHome with _$StudentHome {
  /// Creates the payload.
  const factory StudentHome({
    required String date,
    required StudentInfo student,
    Restriction? restriction,
    Standing? standing,
    GateTimes? gate,
    List<TodayClass>? classes,

    /// The first class after today (within three weeks), for an empty or
    /// finished day. Absent from older payloads.
    @JsonKey(name: 'next_class') TodayClass? nextClass,
  }) = _StudentHome;
  const StudentHome._();

  /// From JSON.
  factory StudentHome.fromJson(Map<String, dynamic> json) =>
      _$StudentHomeFromJson(json);

  /// The server's "today" (campus calendar date).
  DateTime? get day => DateTime.tryParse(date);
}

/// Who the student is.
@freezed
abstract class StudentInfo with _$StudentInfo {
  /// Creates the block.
  const factory StudentInfo({
    @Default('') String name,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    String? program,
    String? year,
  }) = _StudentInfo;

  /// From JSON.
  factory StudentInfo.fromJson(Map<String, dynamic> json) =>
      _$StudentInfoFromJson(json);
}

/// Today's first gate entry and last exit (ISO date-times with offset).
@freezed
abstract class GateTimes with _$GateTimes {
  /// Creates the block.
  const factory GateTimes({
    @JsonKey(name: 'in') String? inAt,
    @JsonKey(name: 'out') String? outAt,
  }) = _GateTimes;
  const GateTimes._();

  /// From JSON.
  factory GateTimes.fromJson(Map<String, dynamic> json) =>
      _$GateTimesFromJson(json);

  /// First entry, device-local.
  DateTime? get entered =>
      inAt == null ? null : DateTime.tryParse(inAt!)?.toLocal();
}
