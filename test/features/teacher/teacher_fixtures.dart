import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ops_session.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teaching_context.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

/// Raw JSON captured from the test API on 1 Dec 2026 as the teacher
/// `abdul.ghani.noor@heuser.test` (`my_week`, `campuses`, `homework_board`,
/// `homework_detail` — "Physics: worksheet 3", AS PHY, 61 students,
/// `student_search` (q=ali), `student_360` (Ali Hashmi), `questions_empty`,
/// `questions_summary`, `sessions_forbidden` — a teacher off the rota) and
/// as the marker `marker@heuser.test` (`sessions_open` for 3 Dec,
/// `register_exemption` — 3 Dec, open, a student pulled out by Student
/// Affairs, the rest with no gate entry yet; `register_hold` — 1 Dec,
/// closed, one called to an office, one suspended; `register_closed` —
/// Abdul's A2 PHY on 1 Dec). Captured during the app's own round trips:
/// `homework_detail_marked` (a hand-in marked 17/20 with a photo set),
/// `questions_open`, `questions_summary_open`, `question_answered` (1 Dec)
/// and `register_marked` (2 Dec, A2 PHY · G1 after a Send, Abdul on the
/// rota for the test). Captured on 2 Dec 2026 as Abdul once teachers were
/// put on their groups' marker rota (`grant_teacher_markers`): `home`
/// (`my-teaching/home/`: two classes, both his to mark, 66 hand-ins
/// waiting), `sessions_your_role` (the campus's day with `your_role`) and
/// `standing_taught` (Ali Hashmi's attendance standing, a student he
/// teaches).
Object? teacherJson(String name) =>
    jsonDecode(File('test/fixtures/teacher/$name.json').readAsStringSync());

/// [teacherJson] as a map, unwrapped from the `{ok, data}` envelope.
Map<String, dynamic> teacherMap(String name) =>
    unwrapEnvelope(teacherJson(name));

/// The week.
MyWeek fixtureWeek() => MyWeek.fromJson(teacherMap('my_week'));

/// The campus.
TeachingContext fixtureContext() =>
    TeachingContext.fromCampuses(teacherMap('campuses'))!;

/// The homework board.
HomeworkBoard fixtureBoard() =>
    HomeworkBoard.fromJson(teacherMap('homework_board'));

/// One homework's hand-ins.
HomeworkDetail fixtureDetail() =>
    HomeworkDetail.fromServer(teacherMap('homework_detail'));

/// A register by fixture name.
SessionRegister fixtureRegister(String name) =>
    SessionRegister.fromJson(teacherMap(name));

/// The marker's day.
SessionsDay fixtureSessions() =>
    SessionsDay.fromJson(teacherMap('sessions_open'));

/// Search hits.
List<StudentHit> fixtureHits() => [
  for (final h in teacherJson('student_search')! as List<dynamic>)
    StudentHit.fromJson(h as Map<String, dynamic>),
];

/// A student's record.
StudentBrief fixtureStudent() =>
    StudentBrief.fromServer(teacherMap('student_360'));

/// Today, as `my-teaching/home/` answers it.
TeacherHome fixtureHome() =>
    TeacherHome.fromServer(teacherMap('home'), fixtureContext());

/// The campus's day as Abdul reads it, with `your_role` on each class.
SessionsDay fixtureSessionsYourRole() =>
    SessionsDay.fromJson(teacherMap('sessions_your_role'));

/// A taught student's attendance standing.
AttendanceStanding fixtureStanding() =>
    AttendanceStanding.fromJson(teacherMap('standing_taught'));
