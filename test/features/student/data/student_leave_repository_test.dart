import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/student_repository_impl.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_leave');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  (StudentRepositoryImpl, StubAdapter) repo(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    return (
      StudentRepositoryImpl(
        StudentApi(
          Dio(BaseOptions(baseUrl: 'https://api.test/'))
            ..httpClientAdapter = adapter,
        ),
        cache,
      ),
      adapter,
    );
  }

  test('leave is cached per user; a failure keeps it', () async {
    final (r, _) = repo([
      StubReply(200, fixtureJson('leave')),
      const StubReply(500),
    ]);
    expect(await r.cachedLeave(userId: 1), isNull);
    final l = (await r.fetchLeave(userId: 1)).valueOrNull;
    expect(await r.cachedLeave(userId: 1), l);
    expect(await r.cachedLeave(userId: 2), isNull);
    expect((await r.fetchLeave(userId: 1)).failureOrNull, isA<Server>());
    expect(await r.cachedLeave(userId: 1), l);
  });

  test('counselling is cached per user; a failure keeps it', () async {
    final (r, _) = repo([
      StubReply(200, fixtureJson('counselling')),
      const StubReply(500),
    ]);
    final c = (await r.fetchCounselling(userId: 1)).valueOrNull;
    expect(await r.cachedCounselling(userId: 1), c);
    expect((await r.fetchCounselling(userId: 1)).isOk, isFalse);
    expect(await r.cachedCounselling(userId: 1), c);
  });

  test('writes pass through to the api', () async {
    final answered =
        ((fixtureJson('counselling')! as Map)['commitments'] as List).first;
    final (r, adapter) = repo([
      StubReply(201, fixtureJson('leave_created')),
      StubReply(200, fixtureJson('leave_withdrawn')),
      StubReply(200, answered),
    ]);
    expect(
      (await r.submitLeave(
        start: DateTime(2026, 12, 21),
        end: DateTime(2026, 12, 21),
        reason: 'x',
      )).isOk,
      isTrue,
    );
    expect((await r.withdrawLeave(10)).isOk, isTrue);
    expect((await r.answerCommitment(6, accept: true)).isOk, isTrue);
    expect(adapter.requests.map((q) => q.path), [
      StudentApi.leave,
      StudentApi.withdrawLeave(10),
      StudentApi.answerCommitment(6, accept: true),
    ]);
  });
}
