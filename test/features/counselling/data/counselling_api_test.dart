import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/counselling/data/datasources/counselling_api.dart';

import '../../../helpers/stub_adapter.dart';
import '../counselling_fixtures.dart';

void main() {
  (CounsellingApi, StubAdapter) api(List<StubReply> replies) {
    final a = StubAdapter(replies);
    final d = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = a;
    return (CounsellingApi(d), a);
  }

  test('paths end with a slash', () {
    for (final p in [
      CounsellingApi.sessions,
      CounsellingApi.students,
      CounsellingApi.check,
      CounsellingApi.freezes,
      CounsellingApi.recommendations,
      CounsellingApi.shared,
      CounsellingApi.shareOptionsPath,
      CounsellingApi.session(1),
      CounsellingApi.action(1, 'held'),
      CounsellingApi.commitment(1, 'kept'),
      CounsellingApi.clearFlagPath(1),
      CounsellingApi.liftPath(1),
      CounsellingApi.declinePath(1),
    ]) {
      expect(p.startsWith('api/v1/subject-change/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  test('reads parse the captured bodies', () async {
    final (c, a) = api([
      StubReply(200, counsellingJson('students')),
      StubReply(200, counsellingJson('sessions_mine')),
      StubReply(200, counsellingJson('sessions_student')),
      StubReply(200, counsellingJson('session_57')),
      StubReply(200, counsellingJson('check')),
      StubReply(200, counsellingJson('freezes')),
      StubReply(200, counsellingJson('recs_closed')),
      StubReply(200, counsellingJson('shared')),
      StubReply(200, counsellingJson('share_options')),
    ]);
    final students = (await c.fetchStudents(1)).valueOrNull!;
    expect(students.canFlag, isTrue);
    expect(
      students.students.where((s) => s.freeze != null).single.name,
      'Dua Baig',
    );
    expect(a.requests[0].queryParameters, {'campus': 1});
    final mine = (await c.fetchSessions(1)).valueOrNull!;
    expect(mine.canLog, isTrue);
    expect(a.requests[1].queryParameters['mine'], 1);
    await c.fetchSessions(1, student: 1486);
    expect(a.requests[2].queryParameters['student'], 1486);
    expect(a.requests[2].queryParameters.containsKey('mine'), isFalse);
    final s = (await c.fetchSession(57)).valueOrNull!;
    expect(s.privateNote, isNotEmpty);
    expect(s.commitments.single.status, 'awaiting');
    expect(s.can.share, isTrue);
    final check = (await c.fetchCheck(
      1,
      1495,
      DateTime.utc(2026, 12, 3, 4),
      30,
    )).valueOrNull!;
    expect(check.counsellingFlag, isNotNull);
    expect(
      a.requests[4].queryParameters['scheduled_at'],
      '2026-12-03T04:00:00.000Z',
    );
    expect(
      (await c.fetchFreezes(1)).valueOrNull!.freezes.single.inForce,
      isTrue,
    );
    expect(a.requests[5].queryParameters['status'], 'in_force');
    expect(
      (await c.fetchRecommendations(
        1,
        decided: true,
      )).valueOrNull!.recommendations,
      isEmpty,
    );
    expect(a.requests[6].queryParameters['status'], 'closed');
    expect((await c.fetchShared(1)).valueOrNull!.sessions, isEmpty);
    expect((await c.fetchShareOptions(1)).valueOrNull!.departments, isNotEmpty);
  });

  test('writes post the right bodies', () async {
    final (c, a) = api([
      StubReply(201, counsellingJson('session_logged')),
      StubReply(200, counsellingJson('session_logged')),
      StubReply(200, counsellingJson('session_logged')),
      const StubReply(201, {
        'id': 3,
        'note': 'Late',
        'since': '2026-12-02T11:07:26Z',
      }),
      const StubReply(200, {'id': 3, 'cleared_at': '2026-12-02T11:07:53Z'}),
      const StubReply(201, {'id': 3}),
      const StubReply(200, {'id': 3, 'lifted_at': '2026-12-02T11:08:58Z'}),
      StubReply(201, openRecJson()),
      StubReply(200, openRecJson()),
    ]);
    final made = (await c.create({'campus': 1, 'student': 2266})).valueOrNull!;
    expect(made.studentNote, contains('reading plan'));
    expect(a.requests[0].path, CounsellingApi.sessions);
    await c.act(65, 'cancel', {'reason': 'Ill'});
    expect(a.requests[1].path, 'api/v1/subject-change/counselling/65/cancel/');
    await c.closeCommitment(11, 'dropped', 'n');
    expect(a.requests[2].path, 'api/v1/subject-change/commitments/11/dropped/');
    expect(a.requests[2].data, {'note': 'n'});
    expect((await c.raiseFlag(1, 2266, 'Late')).valueOrNull!.id, 3);
    expect(a.requests[3].data, {'campus': 1, 'student': 2266, 'note': 'Late'});
    expect((await c.clearFlag(3, 'ok')).isRight(), isTrue);
    expect(a.requests[4].path, CounsellingApi.clearFlagPath(3));
    expect(
      (await c.freeze({'campus': 1, 'student': 2266, 'reason': 'r'}))
          .valueOrNull,
      3,
    );
    expect((await c.lift(3, '')).isRight(), isTrue);
    expect(a.requests[6].path, CounsellingApi.liftPath(3));
    expect(
      (await c.recommend({'wants': 'probation'})).valueOrNull!.wants,
      'probation',
    );
    expect((await c.decline(2, 'no')).isRight(), isTrue);
    expect(a.requests[8].path, CounsellingApi.declinePath(2));
  });

  test('a refusal arrives as a failure', () async {
    final (c, _) = api([
      const StubReply(403, {
        'code': 'forbidden',
        'detail': 'Only the student’s counsellor…',
      }),
    ]);
    expect((await c.freeze({'student': 1})).failureOrNull, isA<Forbidden>());
  });
}
