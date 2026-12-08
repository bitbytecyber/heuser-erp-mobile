import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/peer_learning_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

void main() {
  (PeerLearningApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (PeerLearningApi(dio), adapter);
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));
  const base = 'api/v1/student-portal/peer-learning/';

  test('paths end with a slash', () {
    expect(PeerLearningApi.page, base);
    expect(PeerLearningApi.apply, '${base}apply/');
    expect(PeerLearningApi.classes, '${base}classes/');
    expect(
      PeerLearningApi.approval(3, ApprovalAction.accept),
      '${base}approvals/3/accept/',
    );
    expect(PeerLearningApi.classPath(7), '${base}classes/7/');
    expect(PeerLearningApi.classAction(7, 'check'), '${base}classes/7/check/');
    expect(PeerLearningApi.cancelSession(9), '${base}sessions/9/cancel/');
  });

  test('the captured page: approvals, classes, the form lists', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('peer_learning')));
    final p = value(await a.fetch());
    expect(adapter.requests.single.path, PeerLearningApi.page);
    expect(p.approvals.map((x) => x.status), [
      ApprovalStatus.approved,
      ApprovalStatus.offered,
    ]);
    expect(p.canApply.map((x) => x.name), ['Accounting', 'Media Studies']);
    expect(p.toJoin.map((c) => c.title), [
      'Equilibria drop-in',
      'Organic mechanisms practice',
    ]);
    final mine = p.teaching.single;
    expect(
      (mine.title, mine.roster!.length, mine.upcoming.length),
      ('Python loops clinic', 2, 2),
    );
    // The tutor's own class lists its cancelled sessions with the reason.
    expect(mine.cancelledSessions.map((s) => (s.cancelled, s.cancelNote)), [
      (true, 'Mock exams that week.'),
    ]);
    // Student-facing labels come from the server.
    expect(p.approvals.last.statusLabel, 'Offered to you');
    // A learner's row has no cancelled_sessions: an empty list.
    expect(p.toJoin.first.cancelledSessions, isEmpty);
    expect(p.periods, hasLength(7));
    expect(p.rooms.first.capacity, isNotNull);
    expect(peerFixture('peer_learning_blocked').blocks, [
      'Third HLA reached this year',
    ]);
  });

  test('apply and approval actions send their bodies', () async {
    final (a, adapter) = api(StubReply(201, fixtureJson('peer_applied')));
    final row = value(await a.applyToTutor(1, 'I like ledgers.'));
    expect(adapter.requests.single.data, {
      'course': 1,
      'note': 'I like ledgers.',
    });
    expect(row.status, ApprovalStatus.applied);
    final (b, acts) = api(StubReply(200, fixtureJson('peer_offer_accepted')));
    expect(
      value(await b.actOnApproval(18, ApprovalAction.accept)).status,
      ApprovalStatus.approved,
    );
    expect(acts.requests.single.path, '${base}approvals/18/accept/');
  });

  test('create, edit, join, leave, cancel: paths and bodies', () async {
    final (a, adapter) = api(StubReply(201, fixtureJson('peer_class_created')));
    final created = value(
      await a.createClass(
        approval: 19,
        title: 'Recursion made simple',
        period: 2,
        room: 28,
        startsOn: '2026-12-04',
        until: '2026-12-18',
        capacity: 6,
      ),
    );
    expect(adapter.requests.single.data, {
      'approval': 19,
      'title': 'Recursion made simple',
      'period': 2,
      'room': 28,
      'starts_on': '2026-12-04',
      'until': '2026-12-18',
      'capacity': 6,
    });
    expect(created.series, isTrue);
    final (b, edits) = api(StubReply(200, fixtureJson('peer_class_edited')));
    await b.editClass(7, title: 'New', capacity: 10);
    expect(edits.requests.single.method, 'PATCH');
    expect(edits.requests.single.data, {'title': 'New', 'capacity': 10});
    final (c, joins) = api(StubReply(200, fixtureJson('peer_class_joined')));
    expect(value(await c.actOnClass(8, ClassAction.join)).isJoined, isTrue);
    expect(joins.requests.single.data, <String, Object?>{});
    final (d, cancels) = api(StubReply(200, fixtureJson('peer_class_left')));
    await d.actOnClass(7, ClassAction.cancel, reason: 'Ill.');
    expect(cancels.requests.single.path, '${base}classes/7/cancel/');
    expect(cancels.requests.single.data, {'reason': 'Ill.'});
  });

  test('check and session cancel', () async {
    final (a, _) = api(StubReply(200, fixtureJson('peer_check_blocked')));
    expect(
      value(await a.checkClass(9)).blocks.single,
      startsWith('Clashes with'),
    );
    final (b, adapter) = api(
      StubReply(200, fixtureJson('peer_session_cancelled')),
    );
    final s = value(await b.cancelOneSession(18738, 'Mock exams.'));
    expect((s.cancelled, s.cancelNote), (true, 'Mock exams that week.'));
    expect(adapter.requests.single.data, {'reason': 'Mock exams.'});
  });

  test('refusals keep the server text', () async {
    for (final name in [
      'peer_apply_error_note',
      'peer_class_error',
      'peer_join_error',
      'peer_session_error_reason',
    ]) {
      final (a, _) = api(StubReply(400, fixtureJson(name)));
      final f = (await a.applyToTutor(1, '')).failureOrNull;
      expect(f, isA<Validation>(), reason: name);
      expect((f! as Validation).message, isNotEmpty, reason: name);
    }
  });
}
