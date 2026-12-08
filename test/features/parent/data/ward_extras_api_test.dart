import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/ward_extras_api.dart';

import '../../../helpers/stub_adapter.dart';
import '../parent_fixtures.dart';

void main() {
  (WardExtrasApi, StubAdapter) api(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (WardExtrasApi(dio), adapter);
  }

  test('paths end with a slash', () {
    for (final p in [
      WardExtrasApi.fees,
      WardExtrasApi.feeChallan(3),
      WardExtrasApi.challans,
      WardExtrasApi.challanDownload(4),
      WardExtrasApi.homework,
      WardExtrasApi.exams,
      WardExtrasApi.crp,
      WardExtrasApi.crpAppeal(15),
    ]) {
      expect(p.startsWith('api/v1/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  test('GETs me/fees/ (household) (captured)', () async {
    final (a, adapter) = api([StubReply(200, parentJson('fees_household'))]);
    final f = (await a.fetchFees()).valueOrNull!;
    expect(adapter.requests.single.path, 'api/v1/me/fees/');
    expect(f.enabled, isTrue);
    expect(f.children, isEmpty);
  });

  test('GETs homework, exams and challans for one Ward (captured)', () async {
    final (a, adapter) = api([
      StubReply(200, parentJson('homework')),
      StubReply(200, parentJson('exams_empty')),
      StubReply(200, parentJson('challans_empty')),
    ]);
    final hw = (await a.fetchHomework(1427)).valueOrNull!;
    expect(hw.items, isNotEmpty);
    expect(hw.items.first.title, isNotEmpty);
    expect((await a.fetchExams(1427)).valueOrNull!.items, isEmpty);
    expect((await a.fetchChallans(1427)).valueOrNull!.results, isEmpty);
    expect(
      [for (final r in adapter.requests) r.queryParameters],
      [
        {'student_id': 1427},
        {'student_id': 1427},
        {'student_id': 1427},
      ],
    );
  });

  test(
    'GETs crp/parent/?ward= with a withdrawal and its appeal (captured)',
    () async {
      final (a, adapter) = api([StubReply(200, parentJson('crp_withdrawn'))]);
      final crp = (await a.fetchCrp(2148)).valueOrNull!;
      expect(adapter.requests.single.queryParameters, {'ward': 2148});
      final w = crp.places.single.withdrawal!;
      expect((w.id, w.appealBy), (15, '2026-12-04'));
      expect(w.appeal!.status, 'open');
      expect(crp.blocked, isFalse);
    },
  );

  test('POSTs a CRP appeal with the Ward and the grounds', () async {
    final (a, adapter) = api([
      const StubReply(201, {'id': 6}),
    ]);
    final id = (await a.appealCrp(2148, 15, 'Tuition has moved.')).valueOrNull;
    final r = adapter.requests.single;
    expect(
      (r.method, r.path),
      ('POST', 'api/v1/crp/parent/withdrawals/15/appeal/'),
    );
    expect(r.data, {'ward': 2148, 'grounds': 'Tuition has moved.'});
    expect(id, 6);
  });

  test('a switched-off module is moduleDisabled (captured)', () async {
    final (a, _) = api([StubReply(503, parentJson('module_disabled'))]);
    expect((await a.fetchChallans(1427)).failureOrNull, isA<ModuleDisabled>());
  });
}
