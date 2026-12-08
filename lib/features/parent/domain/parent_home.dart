import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_status.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_today.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';

part 'parent_home.freezed.dart';
part 'parent_home.g.dart';

/// Everything the parent's Today draws for one Ward, read together and
/// cached as one file: the day ([today]), the status banner, the standing,
/// the parent-level steps, meetings, and leave with uninformed absences.
/// Only [today] is required; a section whose read failed keeps its last
/// copy (or stays `null`), so one slow endpoint never blanks the screen.
@freezed
abstract class ParentHome with _$ParentHome {
  /// Creates the bundle.
  const factory ParentHome({
    required WardToday today,
    @Default(WardStatus()) WardStatus status,
    AttendanceStanding? standing,
    @Default(<WardStep>[]) List<WardStep> steps,
    @Default(<WardMeeting>[]) List<WardMeeting> meetings,
    StudentLeave? leave,
  }) = _ParentHome;

  /// From JSON (the cache).
  factory ParentHome.fromJson(Map<String, dynamic> json) =>
      _$ParentHomeFromJson(json);
}
