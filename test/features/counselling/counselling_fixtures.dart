import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';

/// Raw JSON captured from the test API on 2 Dec 2026 as the counsellor
/// `counsellor1@heuser.test` (Sadia Rehman, 473 students): `students` (trimmed
/// to seven rows: the first three, then ones with a freeze, a Counselling
/// flag, a recommendation and threshold flags), `sessions_mine`,
/// `sessions_student` (Hira Ansari), `session_57` (held, both notes, an
/// awaiting commitment), `session_60` (proposed), `session_59` (Wellness),
/// `check` (3 Dec, 09:00), `recs_open`, `recs_closed`, `freezes`,
/// `freezes_lifted`, `shared`, `share_options` (staff trimmed to six) and
/// `session_logged` (the session the app logged for Ahmed Abbasi).
Object? counsellingJson(String name) =>
    jsonDecode(File('test/fixtures/counselling/$name.json').readAsStringSync());

/// [counsellingJson] as a map.
Map<String, dynamic> counsellingMap(String name) =>
    unwrapEnvelope(counsellingJson(name));

/// My students.
MyStudents fixtureStudents() => MyStudents.fromJson(counsellingMap('students'));

/// One session by fixture name.
CounsellingSession fixtureSession(String name) =>
    CounsellingSession.fromJson(counsellingMap(name));

/// A session list by fixture name.
SessionList fixtureSessions(String name) =>
    SessionList.fromJson(counsellingMap(name));

/// Freezes in force.
FreezeList fixtureFreezes() => FreezeList.fromJson(counsellingMap('freezes'));

/// Open recommendations.
RecommendationList fixtureRecs() =>
    RecommendationList.fromJson(counsellingMap('recs_open'));

/// The open recommendation as raw JSON (a server answer to a write).
Map<String, dynamic> openRecJson() =>
    ((counsellingMap('recs_open')['recommendations']! as List).first as Map)
        .cast<String, dynamic>();
