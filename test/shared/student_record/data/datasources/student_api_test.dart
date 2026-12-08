import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../../../features/student/student_fixtures.dart';
import '../../../../helpers/stub_adapter.dart';

void main() {
  (StudentApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (StudentApi(dio), adapter);
  }

  test('GETs student-portal/home/ with the trailing slash', () async {
    final (a, adapter) = api(StubReply(200, homeJson('home')));
    await a.fetchHome();
    final req = adapter.requests.single;
    expect(req.method, 'GET');
    expect(req.path, 'api/v1/student-portal/home/');
    expect(StudentApi.home.endsWith('/'), isTrue);
  });

  test('parses a Sunday with no classes', () async {
    final (a, _) = api(StubReply(200, homeJson('home')));
    final h = (await a.fetchHome()).getOrElse((f) => throw StateError('$f'));
    expect(h.student.name, 'Rida Kazmi');
    expect(h.restriction, isNull);
    expect(h.standing!.requirement, 85);
    expect(h.standing!.thresholds, [95, 90, 85, 75, 70]);
    expect(h.standing!.overall.percent, 100);
    expect(h.standing!.subjects.map((s) => s.name), [
      'Biology',
      'English',
      'Islamic Studies',
      'Law',
    ]);
    expect(h.standing!.subjects.first.canMiss, 4);
    expect(h.gate!.entered, isNull);
    expect(h.classes, isEmpty);
  });

  test('parses a weekday timetable', () async {
    final (a, _) = api(StubReply(200, homeJson('home_weekday')));
    final h = (await a.fetchHome()).getOrElse((f) => throw StateError('$f'));
    expect(h.classes, hasLength(4));
    final first = h.classes!.first;
    expect(
      (first.subject, first.room, first.cancelled),
      ('Islamic Studies', 'R110', false),
    );
    expect(first.start, DateTime(2026, 11, 23, 10));
    expect(first.end, DateTime(2026, 11, 23, 11));
  });

  test('parses open threshold flags as rows with a level', () async {
    final (a, _) = api(StubReply(200, homeJson('home_flagged')));
    final h = (await a.fetchHome()).getOrElse((f) => throw StateError('$f'));
    final bus = h.standing!.subjects.first;
    expect(bus.name, 'Business Studies');
    expect(bus.belowRequirement, isFalse);
    expect(bus.openFlags, hasLength(2));
    expect((bus.openFlags.first! as Map)['level'], isA<int>());
  });

  test('next_class: parsed when sent, null in older payloads', () {
    final n = homeFixture('home_flagged').nextClass!;
    expect((n.subject, n.room), ('Computer Science', 'R103'));
    expect(n.start, DateTime(2026, 11, 30, 10));
    expect(homeFixture('home').nextClass, isNull);
    expect(homeFixture('home_weekday').nextClass, isNull);
  });

  test('standing.ladder: parsed when sent, null in older payloads', () {
    final ladder = homeFixture('home_flagged').standing!.ladder!;
    expect(ladder.map((x) => x.level), [95, 90, 85, 75, 70]);
    expect(ladder.last.action, 'Automatic suspension; referred to the Dean.');
    expect(homeFixture('home').standing!.ladder, isNull);
  });

  test('parses a restriction with everything else null', () async {
    final (a, _) = api(StubReply(200, homeJson('home_restricted')));
    final h = (await a.fetchHome()).getOrElse((f) => throw StateError('$f'));
    final r = h.restriction!;
    expect(r.code, RestrictionCode.calledToOffice);
    expect(r.office, "Head of Academics' office");
    expect(r.since, isNotNull);
    expect(r.detail, startsWith('Report to'));
    expect((h.standing, h.gate, h.classes), (null, null, null));
  });

  test('an unknown restriction code is kept as unknown with its detail', () {
    final json = homeJson('home_restricted');
    (json['restriction'] as Map<String, dynamic>)['code'] = 'something_new';
    final h = StudentHome.fromJson(json);
    expect(h.restriction!.code, RestrictionCode.unknown);
    expect(h.restriction!.office, isNull);
    expect(h.restriction!.detail, isNotEmpty);
  });

  test('a 403 is a Failure, not a throw', () async {
    final (a, _) = api(const StubReply(403, {'detail': 'Missing capability'}));
    final r = await a.fetchHome();
    expect(r.failureOrNull, isA<Forbidden>());
  });

  test('survives a JSON round trip (the cache)', () {
    final h = homeFixture('home_weekday');
    expect(StudentHome.fromJson(h.toJson()), h);
    final r = homeFixture('home_restricted');
    expect(StudentHome.fromJson(r.toJson()), r);
  });
}
