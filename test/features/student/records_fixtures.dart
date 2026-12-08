import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';

/// Raw JSON captured from the test API for the demo student (Zainab
/// Bukhari, 30 Nov 2026): `overview`, `me_profile`, `appeals`,
/// `appeal_filed`, `appeal_error_*`, `changes` (a teacher change with
/// Academics, an add withdrawn), `change_created`, `change_withdrawn`,
/// `change_error_*`, `changes_after`; under a suspension
/// `overview_suspended`, `appeals_suspended`, `changes_restricted`,
/// `letter_restricted`. `changes_refused` / `changes_appealed` /
/// `changes_approved` are other students' issued requests rendered by the
/// backend's own `row()` / `options_for()`.
Object? recordsJson(String name) =>
    jsonDecode(File('test/fixtures/records/$name.json').readAsStringSync());

Map<String, dynamic> _map(String name) =>
    recordsJson(name)! as Map<String, dynamic>;

/// A captured overview.
StudentOverview overviewFixture([String name = 'overview']) =>
    StudentOverview.fromJson(_map(name));

/// The captured profile's contact details.
ProfileContact contactFixture() =>
    ProfileContact.fromProfile(_map('me_profile'));

/// Overview and contact together.
OverviewBundle bundleFixture([String name = 'overview']) =>
    OverviewBundle(overview: overviewFixture(name), contact: contactFixture());

/// A captured appeals page.
StudentAppeals appealsFixture([String name = 'appeals']) =>
    StudentAppeals.fromJson(_map(name));

/// A captured appeal row.
AppealRow appealFixture([String name = 'appeal_filed']) =>
    AppealRow.fromJson(_map(name));

/// A captured subject-changes page.
SubjectChanges changesFixture([String name = 'changes']) =>
    SubjectChanges.fromJson(_map(name));

/// A captured request row.
ChangeRequestRow changeFixture(String name) =>
    ChangeRequestRow.fromJson(_map(name));
