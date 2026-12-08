import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/datasources/admissions_api.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/repositories/admissions_repository_impl.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../admissions_fixtures.dart';

void main() {
  late Directory dir;
  late CachedReads cached;
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('admissions_repo');
    cached = CachedReads(JsonFileCache('student', root: () async => dir));
  });
  tearDown(() => dir.delete(recursive: true));

  (AdmissionsApi, PathAdapter) api(Map<String, StubReply> replies) {
    final a = PathAdapter(replies);
    return (
      AdmissionsApi(
        Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a,
      ),
      a,
    );
  }

  test('paths end with a slash', () {
    for (final p in [
      AdmissionsApi.sessions,
      AdmissionsApi.approvals,
      AdmissionsApi.applications,
      AdmissionsApi.application(1),
      AdmissionsApi.decideRejectionPath(1),
      AdmissionsApi.interviewState(1),
    ]) {
      expect(p.startsWith('api/v1/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  test('reads parse the captured bodies', () async {
    final (c, a) = api({
      AdmissionsApi.sessions: StubReply(200, admissionsJson('sessions')),
      AdmissionsApi.approvals: StubReply(200, admissionsJson('approvals')),
      AdmissionsApi.applications: StubReply(200, admissionsJson('list_q')),
      AdmissionsApi.application(109): StubReply(
        200,
        admissionsJson('detail_109'),
      ),
    });
    final s = (await c.fetchSessions('2026-12-03')).valueOrNull!;
    expect(s.first.name, 'Test Interviewee');
    expect(s.first.who!.name, 'Asma Abbas');
    expect(a.requests.last.queryParameters, {'day': '2026-12-03'});
    final q = (await c.fetchApprovals()).valueOrNull!;
    expect(q.rejections.single.reason, startsWith('Test only'));
    final page = (await c.fetchApplications(
      query: 'S4B',
      status: 'under_review',
      offset: 25,
    )).valueOrNull!;
    expect(page.count, 2);
    expect(page.results.first.reference, 'S4B-TEST-1');
    expect(a.requests.last.queryParameters, {
      'q': 'S4B',
      'status': 'under_review',
      'limit': 25,
      'offset': 25,
    });
    final app = (await c.fetchApplication(109)).valueOrNull!;
    expect(app.interview!.state, 'upcoming');
    expect(app.interview!.interviewerName, 'Asma Abbas');
    expect(app.guardians.single.mobile, '03000000000');
    expect(app.documents, isEmpty);
  });

  test('actions post what the web posts', () async {
    final (c, a) = api({
      'POST ${AdmissionsApi.interviewState(13)}': const StubReply(200, {
        'id': 13,
        'state': 'no_show',
      }),
      'POST ${AdmissionsApi.decideRejectionPath(110)}': StubReply(
        200,
        admissionsJson('detail_110'),
      ),
    });
    expect((await c.setInterviewState(13, 'no_show')).isOk, isTrue);
    expect(a.requests.last.data, {'state': 'no_show', 'note': ''});
    final app = (await c.decideRejection(
      110,
      confirm: false,
      note: 'Fine',
    )).valueOrNull!;
    expect(app.reference, 'S4B-TEST-2');
    expect(a.requests.last.data, {'confirm': false, 'note': 'Fine'});
  });

  test('a refused action is a validation failure', () async {
    final (c, _) = api({
      AdmissionsApi.interviewState(13): const StubReply(400, {
        'code': 'locked',
        'detail': 'This interview is completed.',
        'details': <String, Object?>{},
      }),
    });
    expect(
      (await c.setInterviewState(13, 'held')).failureOrNull,
      isA<Validation>(),
    );
  });

  test('the repository caches the day and each application; with or without the approver queue', () async {
    final (c, a) = api({
      AdmissionsApi.sessions: StubReply(200, admissionsJson('sessions')),
      AdmissionsApi.approvals: StubReply(200, admissionsJson('approvals')),
      AdmissionsApi.applications: StubReply(200, admissionsJson('list')),
      AdmissionsApi.application(110): StubReply(
        200,
        admissionsJson('detail_110'),
      ),
      'POST ${AdmissionsApi.interviewState(13)}': const StubReply(200, {
        'id': 13,
        'state': 'held',
      }),
      'POST ${AdmissionsApi.decideRejectionPath(110)}': StubReply(
        200,
        admissionsJson('detail_110'),
      ),
    });
    final repo = AdmissionsRepositoryImpl(c, cached);
    expect(await repo.cachedDay(userId: 1), isNull);
    final day = (await repo.fetchDay(
      userId: 1,
      day: '2026-12-03',
      withApprovals: true,
    )).valueOrNull!;
    expect(day.approvals!.rejections, hasLength(1));
    final cachedDay = await repo.cachedDay(userId: 1);
    expect(cachedDay!.sessions, hasLength(day.sessions.length));
    final plain = (await repo.fetchDay(
      userId: 2,
      day: '2026-12-03',
      withApprovals: false,
    )).valueOrNull!;
    expect(plain.approvals, isNull);
    expect(
      a.requests.where((r) => r.path == AdmissionsApi.approvals),
      hasLength(1),
    );
    expect((await repo.fetchApplications(query: ' S4B ')).isOk, isTrue);
    expect(a.requests.last.queryParameters['q'], 'S4B');
    expect((await repo.fetchApplication(110, userId: 1)).isOk, isTrue);
    expect(
      (await repo.cachedApplication(110, userId: 1))!.rejectionPending,
      isTrue,
    );
    expect((await repo.setInterviewState(13, 'held')).isOk, isTrue);
    expect(
      (await repo.decideRejection(110, confirm: true, note: '')).isOk,
      isTrue,
    );
  });

  test('a failed sessions read fails the day', () async {
    final (c, _) = api({
      AdmissionsApi.sessions: const StubReply(503, {
        'code': 'module_disabled',
        'module': 'admissions',
      }),
      AdmissionsApi.approvals: StubReply(200, admissionsJson('approvals')),
    });
    final r = await AdmissionsRepositoryImpl(
      c,
      cached,
    ).fetchDay(userId: 1, day: 'd', withApprovals: true);
    expect(r.failureOrNull, isA<ModuleDisabled>());
    expect(fail<int>(const Failure.timeout()).isOk, isFalse);
  });
}
