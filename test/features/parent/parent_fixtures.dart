import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_overview.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_records.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_status.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_today.dart';
import 'package:heuser_erp_mobile/features/parent/domain/parent_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';

/// Raw JSON captured from the test API (`/api/v1/parent-portal/…` and the
/// older module endpoints) on 1 Dec 2026, as `parent.suspended@heuser.test`
/// (two Wards: Minahil Rizvi 1447, suspended; Zain Chaudhry 1427, one
/// parent-level bunk step) unless named otherwise: `standing_suspended`,
/// `steps`, `reports`, `appeals` (Ibrahim Baig 1445), `status_probation`
/// (Faris Naqvi 1439), `leave`, `calendar_absence` (Zain Malik 1446, an open
/// uninformed absence and a pending request), `meetings` (Laiba Mirza
/// 1430), `subject_changes` (2137), `crp_withdrawn` / `crp_held` (2148 /
/// 2151), `children_read_only` (Zain read-only). Records for other wards
/// were read through the same views with the ward check stubbed, read-only.
Map<String, dynamic> parentJson(String name) =>
    jsonDecode(File('test/fixtures/parent/$name.json').readAsStringSync())
        as Map<String, dynamic>;

/// The two captured Wards (Minahil first, by name).
List<Ward> wardsFixture() => WardList.fromJson(parentJson('children')).children;

/// Zain Chaudhry, full access.
Ward zain() => wardsFixture().singleWhere((w) => w.id == 1427);

/// Minahil Rizvi, full access (suspended).
Ward minahil() => wardsFixture().singleWhere((w) => w.id == 1447);

/// Zain once he has left: read-only.
Ward zainLeft() =>
    WardList.fromJson(parentJson('children_read_only')).children
        .singleWhere((w) => w.id == 1427);

/// Today's bundle as the repository builds it for Zain.
ParentHome zainHome() => ParentHome(
  today: WardToday.fromJson(parentJson('today')),
  status: WardStatus.fromJson(parentJson('status_clear')),
  standing: AttendanceStanding.fromJson(parentJson('standing')),
  steps: WardSteps.fromJson(parentJson('steps_ladder')).steps,
  meetings: WardMeetings.fromJson(parentJson('meetings')).meetings,
  leave: StudentLeave.fromJson(parentJson('leave')),
);

/// Today's bundle for Minahil (suspended, nothing waiting).
ParentHome minahilHome() => ParentHome(
  today: WardToday.fromJson(parentJson('today')),
  status: WardStatus.fromJson(parentJson('status_suspended')),
  standing: AttendanceStanding.fromJson(parentJson('standing')),
  leave: StudentLeave.fromJson(parentJson('leave_empty')),
);

/// Captured records.
WardMeetings meetingsFixture() => WardMeetings.fromJson(parentJson('meetings'));

/// Captured appeals.
WardAppeals appealsFixture() => WardAppeals.fromJson(parentJson('appeals'));

/// Captured subject changes.
WardSubjectChanges changesFixture() =>
    WardSubjectChanges.fromJson(parentJson('subject_changes'));

/// Captured homework.
WardHomework homeworkFixture() => WardHomework.fromJson(parentJson('homework'));

/// Captured overview.
WardOverview overviewFixture() => WardOverview.fromJson(parentJson('overview'));

/// Captured CRP (a withdrawal with an open appeal).
WardCrp crpFixture() => WardCrp.fromJson(parentJson('crp_withdrawn'));
