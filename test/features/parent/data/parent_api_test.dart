import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/parent_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';

import '../../../helpers/stub_adapter.dart';
import '../parent_fixtures.dart';

void main() {
  (ParentApi, StubAdapter) api(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (ParentApi(dio), adapter);
  }

  test('every path is under parent-portal/ and ends with a slash', () {
    for (final p in [
      ParentApi.children,
      ParentApi.overview(1),
      ParentApi.status(1),
      ParentApi.standing(1),
      ParentApi.calendar(1),
      ParentApi.subject(1, 14),
      ParentApi.steps(1),
      ParentApi.today(1),
      ParentApi.timetable(1),
      ParentApi.results(1),
      ParentApi.meetings(1),
      ParentApi.leave(1),
      ParentApi.withdraw(1, 2),
      ParentApi.absenceDocuments(1, 3),
      ParentApi.reports(1),
      ParentApi.reportPdf(1, 4),
      ParentApi.appeals(1),
      ParentApi.subjectChanges(1),
    ]) {
      expect(p.startsWith('api/v1/parent-portal/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
    expect(
      ParentApi.withdraw(1427, 19),
      'api/v1/parent-portal/child/1427/leave/19/withdraw/',
    );
  });

  test(
    'GETs children/ and parses the Wards and their access (captured)',
    () async {
      final (a, adapter) = api([StubReply(200, parentJson('children'))]);
      final wards = (await a.fetchWards()).valueOrNull!.children;
      expect(adapter.requests.single.method, 'GET');
      expect(adapter.requests.single.path, 'api/v1/parent-portal/children/');
      expect(wards.map((w) => w.name), ['Minahil Rizvi', 'Zain Chaudhry']);
      expect(wards.every((w) => w.access == WardAccess.full), isTrue);
      expect(wards.last.program, 'AS Level');
    },
  );

  test('a read-only Ward parses as read-only (captured)', () async {
    final (a, _) = api([StubReply(200, parentJson('children_read_only'))]);
    final wards = (await a.fetchWards()).valueOrNull!.children;
    final left = wards.singleWhere((w) => w.id == 1427);
    expect(left.access, WardAccess.readOnly);
    expect(left.canAct, isFalse);
  });

  test('GETs status/ with the suspension wording (captured)', () async {
    final (a, adapter) = api([StubReply(200, parentJson('status_suspended'))]);
    final s = (await a.fetchStatus(1447)).valueOrNull!;
    expect(
      adapter.requests.single.path,
      'api/v1/parent-portal/child/1447/status/',
    );
    expect(s.suspension!.rule, 'Student Manual §9');
    expect(s.suspension!.liftCondition, contains('Head of Academics'));
    expect(s.probation, isNull);
    expect(s.isClear, isFalse);
  });

  test('parses a probation with its conditions (captured)', () async {
    final (a, _) = api([StubReply(200, parentJson('status_probation'))]);
    final p = (await a.fetchStatus(1439)).valueOrNull!.probation!;
    expect(p.endsOn, '2026-12-11');
    expect(p.conditions, hasLength(2));
    expect(p.exitConditions, startsWith('95%'));
  });

  test('GETs today/ with gate, classes and trips (captured)', () async {
    final (a, adapter) = api([StubReply(200, parentJson('today'))]);
    final t = (await a.fetchToday(1427)).valueOrNull!;
    expect(
      adapter.requests.single.path,
      'api/v1/parent-portal/child/1427/today/',
    );
    expect(t.date, '2026-12-01');
    expect(t.classes.map((c) => c.subject), contains('Physics'));
    expect(t.trips, isEmpty);
    expect(t.gate.entered, isNull);
  });

  test(
    'GETs calendar/?month= and reads "not attended" marks (captured)',
    () async {
      final (a, adapter) = api([
        StubReply(200, parentJson('calendar_2026_11')),
      ]);
      final m = (await a.fetchMonth(1427, DateTime(2026, 11, 20))).valueOrNull!;
      final r = adapter.requests.single;
      expect(r.path, 'api/v1/parent-portal/child/1427/attendance/calendar/');
      expect(r.queryParameters, {'month': '2026-11'});
      expect(m.counts['not_attended'], 2);
    },
  );

  test(
    'GETs standing, subject, steps, meetings and records (captured)',
    () async {
      final (a, adapter) = api([
        StubReply(200, parentJson('standing_suspended')),
        StubReply(200, parentJson('subject_physics')),
        StubReply(200, parentJson('steps')),
        StubReply(200, parentJson('meetings')),
        StubReply(200, parentJson('results')),
        StubReply(200, parentJson('reports')),
        StubReply(200, parentJson('appeals')),
        StubReply(200, parentJson('subject_changes')),
        StubReply(200, parentJson('timetable')),
        StubReply(200, parentJson('overview_suspended')),
      ]);
      final standing = (await a.fetchStanding(1445)).valueOrNull!;
      expect(standing.suspensions.single.inForce, isTrue);
      final subject = (await a.fetchSubject(1427, 14)).valueOrNull!;
      expect(subject.steps.single.level, 2);
      final steps = (await a.fetchSteps(1445)).valueOrNull!.steps;
      expect(steps.first.kindLabel, 'Below 95%');
      final meetings = (await a.fetchMeetings(1430)).valueOrNull!.meetings;
      expect(meetings.single.status, 'scheduled');
      expect(meetings.single.when, isNotNull);
      final results = (await a.fetchResults(1445)).valueOrNull!;
      expect(results.marks, isNotEmpty);
      final reports = (await a.fetchReports(1445)).valueOrNull!;
      expect(reports.reports, isNotEmpty);
      final appeals = (await a.fetchAppeals(1445)).valueOrNull!.appeals;
      expect(appeals.single.status, 'out_of_time');
      final changes = (await a.fetchSubjectChanges(2137)).valueOrNull!;
      expect(changes.requests.single.outcome, 'refused');
      final week = (await a.fetchWeek(
        1427,
        DateTime(2026, 12, 3),
      )).valueOrNull!;
      expect(week.classes, isNotEmpty);
      final overview = (await a.fetchOverview(1447)).valueOrNull!;
      expect(overview.banner.suspension, isNotNull);
      expect(adapter.requests.map((r) => r.path), [
        'api/v1/parent-portal/child/1445/attendance/standing/',
        'api/v1/parent-portal/child/1427/attendance/subject/14/',
        'api/v1/parent-portal/child/1445/steps/',
        'api/v1/parent-portal/child/1430/meetings/',
        'api/v1/parent-portal/child/1445/results/',
        'api/v1/parent-portal/child/1445/reports/',
        'api/v1/parent-portal/child/1445/appeals/',
        'api/v1/parent-portal/child/2137/subject-changes/',
        'api/v1/parent-portal/child/1427/timetable/',
        'api/v1/parent-portal/child/1447/overview/',
      ]);
      expect(adapter.requests[8].queryParameters, {'week': '2026-12-03'});
    },
  );

  test(
    'GETs leave/ with absences that still take documents (captured)',
    () async {
      final (a, _) = api([StubReply(200, parentJson('leave'))]);
      final l = (await a.fetchLeave(1446)).valueOrNull!;
      expect(l.access, 'full');
      expect(l.leave.single.askedBy, 'A parent');
      final absence = l.absences.single;
      expect((absence.id, absence.canSendDocuments), (1028, true));
      expect(absence.documentsDueBy, '2026-12-03');
      expect(absence.runningCount, 1);
    },
  );

  test('POSTs leave/ as multipart and parses the request (captured)', () async {
    final (a, adapter) = api([StubReply(201, parentJson('leave_created'))]);
    final row = (await a.submitLeave(
      1427,
      start: DateTime(2026, 12, 14),
      end: DateTime(2026, 12, 15),
      reason: 'Family wedding in Lahore.',
    )).valueOrNull!;
    final r = adapter.requests.single;
    expect(
      (r.method, r.path),
      ('POST', 'api/v1/parent-portal/child/1427/leave/'),
    );
    final form = r.data as FormData;
    expect(Map.fromEntries(form.fields), {
      'start_date': '2026-12-14',
      'end_date': '2026-12-15',
      'reason': 'Family wedding in Lahore.',
    });
    expect((row.id, row.status, row.days), (19, LeaveStatus.pending, 2));
  });

  test(
    'a refused leave is a validation failure with its field (captured)',
    () async {
      final (a, _) = api([StubReply(400, parentJson('leave_error_past'))]);
      final f = (await a.submitLeave(
        1427,
        start: DateTime(2026, 11, 20),
        end: DateTime(2026, 11, 20),
        reason: 'Test',
      )).failureOrNull;
      expect(f, isA<Validation>());
      expect((f! as Validation).code, 'past_date');
    },
  );

  test('POSTs withdraw/ and parses the withdrawn row (captured)', () async {
    final (a, adapter) = api([StubReply(200, parentJson('leave_withdrawn'))]);
    final row = (await a.withdrawLeave(1427, 19)).valueOrNull!;
    expect(adapter.requests.single.method, 'POST');
    expect(row.status, LeaveStatus.withdrawn);
    expect(row.canWithdraw, isFalse);
  });

  test('a second withdraw is a conflict (captured)', () async {
    final (a, _) = api([StubReply(409, parentJson('leave_error_decided'))]);
    expect((await a.withdrawLeave(1427, 19)).failureOrNull, isA<Conflict>());
  });

  test('a Ward that is not theirs (or closed) is a 404 (captured)', () async {
    final (a, _) = api([StubReply(404, parentJson('error_not_ward'))]);
    expect((await a.fetchOverview(99999)).failureOrNull, isA<NotFound>());
  });
}
