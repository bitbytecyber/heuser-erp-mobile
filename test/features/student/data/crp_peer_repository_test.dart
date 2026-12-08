import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/crp_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/peer_learning_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/crp_repository_impl.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/peer_repository_impl.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_crp_peer');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  Dio dio(StubAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;

  test('CRP: cached per user, kept on failure; writes pass through', () async {
    final adapter = StubAdapter([
      StubReply(200, fixtureJson('crp')),
      const StubReply(500),
      StubReply(200, fixtureJson('crp_check_ok')),
      StubReply(201, fixtureJson('crp_joined')),
      StubReply(200, fixtureJson('crp_left')),
      StubReply(201, fixtureJson('crp_appealed')),
    ]);
    final r = CrpRepositoryImpl(CrpApi(dio(adapter)), cache);
    expect(await r.cached(userId: 1), isNull);
    final c = (await r.fetch(userId: 1)).valueOrNull;
    expect(await r.cached(userId: 1), c);
    expect(await r.cached(userId: 2), isNull);
    expect((await r.fetch(userId: 1)).failureOrNull, isA<Server>());
    expect(await r.cached(userId: 1), c);
    expect((await r.check(19)).valueOrNull!.allowed, isTrue);
    expect((await r.join(19)).isOk, isTrue);
    expect((await r.leave(19)).isOk, isTrue);
    expect((await r.appeal(5, 'x')).valueOrNull, 2);
  });

  test('Peer: cached per user; every write reaches its path', () async {
    final adapter = StubAdapter([
      StubReply(200, fixtureJson('peer_learning')),
      StubReply(201, fixtureJson('peer_applied')),
      StubReply(200, fixtureJson('peer_offer_accepted')),
      StubReply(201, fixtureJson('peer_class_created')),
      StubReply(200, fixtureJson('peer_class_edited')),
      StubReply(200, fixtureJson('peer_check_ok')),
      StubReply(200, fixtureJson('peer_class_joined')),
      StubReply(200, fixtureJson('peer_session_cancelled')),
    ]);
    final r = PeerRepositoryImpl(PeerLearningApi(dio(adapter)), cache);
    final p = (await r.fetch(userId: 1)).valueOrNull;
    expect(await r.cached(userId: 1), p);
    await r.apply(1, 'note');
    await r.actOnApproval(18, ApprovalAction.accept);
    await r.createClass((
      approval: 19,
      title: 'T',
      period: 2,
      room: 28,
      startsOn: DateTime(2026, 12, 4),
      until: null,
      capacity: 6,
    ));
    await r.editClass(7, room: 28);
    await r.check(8);
    await r.actOnClass(8, ClassAction.join);
    await r.cancelSession(18738, 'r');
    expect(adapter.requests.map((q) => q.path).skip(1), [
      PeerLearningApi.apply,
      PeerLearningApi.approval(18, ApprovalAction.accept),
      PeerLearningApi.classes,
      PeerLearningApi.classPath(7),
      PeerLearningApi.classAction(8, 'check'),
      PeerLearningApi.classAction(8, 'join'),
      PeerLearningApi.cancelSession(18738),
    ]);
    expect((adapter.requests[3].data as Map)['starts_on'], '2026-12-04');
    expect((adapter.requests[3].data as Map).containsKey('until'), isFalse);
  });
}
