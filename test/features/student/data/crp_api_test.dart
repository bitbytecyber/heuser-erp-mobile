import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/crp_api.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

void main() {
  (CrpApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (CrpApi(dio), adapter);
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(CrpApi.page, 'api/v1/student-portal/crp/');
    expect(CrpApi.check(3), 'api/v1/student-portal/crp/groups/3/check/');
    expect(CrpApi.join(3), 'api/v1/student-portal/crp/groups/3/join/');
    expect(CrpApi.leave(4), 'api/v1/student-portal/crp/memberships/4/leave/');
    expect(CrpApi.appeal(5), 'api/v1/student-portal/crp/withdrawals/5/appeal/');
  });

  test('the captured page: open CRPs and places', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('crp')));
    final c = value(await a.fetch());
    expect(adapter.requests.single.path, CrpApi.page);
    final eng = c.open.firstWhere((x) => x.name == 'Engineering pathways');
    expect((eng.suitsYou, eng.openNow, eng.fee), (true, true, '4000.00'));
    expect(eng.groups.first.slots.single.roomName, 'Lab-Computing');
    expect(eng.groups.first.seatsLeft, 12);
    final media = c.mine.firstWhere((p) => p.status == 'active');
    expect(media.figure!.activatesIn, 4);
    final gone = c.mine.firstWhere((p) => p.status == 'withdrawn');
    expect(gone.withdrawal!.appealBy, '2026-12-02');
    expect(gone.withdrawal!.appeal, isNull);
    expect(crpFixture('crp_none_mine').mine, isEmpty);
  });

  test('checks: allowed with the fee; refusals with the server text', () async {
    for (final (name, allowed, code) in [
      ('crp_check_ok', true, null),
      ('crp_check_clash', false, 'clash'),
      ('crp_check_full', false, 'full'),
      ('crp_check_withdrawn', false, 'withdrawn'),
    ]) {
      final (a, adapter) = api(StubReply(200, fixtureJson(name)));
      final c = value(await a.checkGroup(19));
      expect(adapter.requests.single.path, CrpApi.check(19));
      expect((c.allowed, c.code), (allowed, code), reason: name);
    }
    expect(crpCheckFixture('crp_check_clash').detail, contains('clashes with'));
  });

  test('join and leave POST and return the place', () async {
    final (a, adapter) = api(StubReply(201, fixtureJson('crp_joined')));
    final joined = value(await a.joinGroup(19));
    expect(
      (adapter.requests.single.method, adapter.requests.single.path),
      ('POST', CrpApi.join(19)),
    );
    expect(joined.status, 'held');
    final (b, left) = api(StubReply(200, fixtureJson('crp_left')));
    expect(value(await b.leavePlace(19)).status, 'left');
    expect(left.requests.single.path, CrpApi.leave(19));
  });

  test('a clash on join is a validation failure with the detail', () async {
    final (a, _) = api(StubReply(400, fixtureJson('crp_join_error_clash')));
    final f = (await a.joinGroup(20)).failureOrNull! as Validation;
    expect(f.code, 'clash');
    expect(f.message, contains('Pick another group'));
  });

  test('appeal sends the grounds; empty grounds are refused', () async {
    final (a, adapter) = api(StubReply(201, fixtureJson('crp_appealed')));
    expect(value(await a.appealWithdrawal(5, 'In hospital.')), 2);
    expect(adapter.requests.single.data, {'grounds': 'In hospital.'});
    final (b, _) = api(StubReply(400, fixtureJson('crp_appeal_error_grounds')));
    expect(
      ((await b.appealWithdrawal(5, '')).failureOrNull! as Validation).code,
      'needs_grounds',
    );
  });
}
