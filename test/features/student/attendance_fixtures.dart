import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';

/// Raw JSON of a response captured from the test API for the demo student
/// (Zainab Bukhari, 30 Nov 2026): `standing`, `counters`,
/// `calendar_2026_11`, `calendar_2026_10`, `subject_media` (course 13),
/// `subject_chemistry` (course 4), `subject_not_yours` (404), `home_gate`
/// (gate in 07:52, out 14:08), `crp`.
Map<String, dynamic> attendanceJson(String name) =>
    jsonDecode(File('test/fixtures/attendance/$name.json').readAsStringSync())
        as Map<String, dynamic>;

/// The captured full standing.
AttendanceStanding standingFixture() =>
    AttendanceStanding.fromJson(attendanceJson('standing'));

/// The captured counters.
AttendanceCounters countersFixture() =>
    AttendanceCounters.fromJson(attendanceJson('counters'));

/// Standing and counters together.
AttendanceOverview overviewFixture() => AttendanceOverview(
  standing: standingFixture(),
  counters: countersFixture(),
);

/// A captured month: `calendar_2026_11` or `calendar_2026_10`.
AttendanceMonth monthFixture(String name) =>
    AttendanceMonth.fromJson(attendanceJson(name));

/// A captured subject year: `subject_media` or `subject_chemistry`.
SubjectHistory subjectFixture(String name) =>
    SubjectHistory.fromJson(attendanceJson(name));

/// The captured `home/` of the same day.
StudentHome homeGateFixture() =>
    StudentHome.fromJson(attendanceJson('home_gate'));

/// The captured CRP page of the same student.
StudentCrp attendanceCrpFixture() => StudentCrp.fromJson(attendanceJson('crp'));
