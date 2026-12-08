import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/attendance_api.dart';

import '../../../../features/student/attendance_fixtures.dart';
import '../../../../helpers/stub_adapter.dart';

void main() {
  (AttendanceApi, StubAdapter) api(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (AttendanceApi(dio), adapter);
  }

  test('paths end with a slash', () {
    for (final p in [
      AttendanceApi.counters,
      AttendanceApi.standing,
      AttendanceApi.calendar,
      AttendanceApi.subject(13),
    ]) {
      expect(p.startsWith('api/v1/student-portal/attendance/'), isTrue);
      expect(p.endsWith('/'), isTrue);
    }
  });

  test('GETs standing/ and parses the full standing (captured)', () async {
    final (a, adapter) = api([StubReply(200, attendanceJson('standing'))]);
    final s = (await a.fetchStanding()).valueOrNull!;
    expect(adapter.requests.single.method, 'GET');
    expect(
      adapter.requests.single.path,
      'api/v1/student-portal/attendance/standing/',
    );
    expect((s.requirement, s.activationClasses), (85, 15));
    expect(s.overall.percent, 94.3);
    final media = s.subjects.singleWhere((x) => x.course == 13);
    expect(media.belowRequirement, isTrue);
    expect((media.attended, media.delivered), (69, 82));
    expect(media.bestPossible, 94.2);
    expect(media.remaining, 142);
    expect(s.suspensions, isEmpty);
  });

  test('GETs attendance/ and parses lates and bunks (captured)', () async {
    final (a, adapter) = api([StubReply(200, attendanceJson('counters'))]);
    final c = (await a.fetchCounters()).valueOrNull!;
    expect(adapter.requests.single.path, 'api/v1/student-portal/attendance/');
    expect(c.latesTotal, 5);
    expect(c.subjects.singleWhere((s) => s.course == 13).bunks, 2);
    expect(c.absenceStep, isNull);
  });

  test('GETs calendar/?month=YYYY-MM and names Excused sources', () async {
    final (a, adapter) = api([
      StubReply(200, attendanceJson('calendar_2026_11')),
    ]);
    final m = (await a.fetchMonth(DateTime(2026, 11, 30))).valueOrNull!;
    final req = adapter.requests.single;
    expect(req.path, 'api/v1/student-portal/attendance/calendar/');
    expect(req.queryParameters, {'month': '2026-11'});
    expect(m.days, hasLength(30));
    expect(m.counts['excused'], 11);
    final leave = m.days
        .singleWhere((d) => d.date == '2026-11-17')
        .classes
        .first
        .excusedBy!;
    expect(
      (leave.kind, leave.startDate, leave.endDate),
      ('leave', '2026-11-17', '2026-11-18'),
    );
    final trip = m.days
        .singleWhere((d) => d.date == '2026-11-25')
        .classes
        .firstWhere((k) => k.excusedBy != null)
        .excusedBy!;
    expect(trip.kind, 'exemption');
    expect(trip.department, 'Student Affairs & Discipline');
    expect(trip.reason, 'Sports / Co-curricular');
    expect(trip.offCampus, isTrue);
    final crp = m.days
        .singleWhere((d) => d.date == '2026-11-19')
        .classes
        .singleWhere((k) => k.crp);
    expect((crp.course, crp.state), (null, 'absent'));
  });

  test('GETs subject/{id}/ and parses the year (captured)', () async {
    final (a, adapter) = api([StubReply(200, attendanceJson('subject_media'))]);
    final h = (await a.fetchSubject(13)).valueOrNull!;
    expect(
      adapter.requests.single.path,
      'api/v1/student-portal/attendance/subject/13/',
    );
    expect(h.course, 13);
    expect(h.classes, hasLength(86));
    expect(h.series.last.percent, 84.1);
    expect(h.classes.where((c) => c.excusedBy != null), hasLength(3));
  });

  test('a subject not theirs is a 404 failure', () async {
    final (a, _) = api([StubReply(404, attendanceJson('subject_not_yours'))]);
    expect((await a.fetchSubject(999)).failureOrNull, isA<NotFound>());
  });

  test('monthKey pads', () {
    expect(AttendanceApi.monthKey(DateTime(2026, 3, 9)), '2026-03');
  });
}
