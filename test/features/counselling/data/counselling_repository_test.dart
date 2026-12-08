import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/core/network/result.dart'
    show Result, ResultX;
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/counselling/data/datasources/counselling_api.dart';
import 'package:heuser_erp_mobile/features/counselling/data/repositories/counselling_repository_impl.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';

import '../../../helpers/fixed_campus.dart';
import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../counselling_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('counselling_repo');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  (CounsellingRepositoryImpl, PathAdapter) repo(
    Map<String, StubReply> replies, {
    Result<int>? campus,
  }) {
    final a = PathAdapter(replies);
    final d = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = a;
    return (
      CounsellingRepositoryImpl(
        CounsellingApi(d),
        FixedCampus(campus ?? res.ok(1)),
        CachedReads(cache),
      ),
      a,
    );
  }

  test('reads are cached per user and read back', () async {
    final (r, a) = repo({
      CounsellingApi.students: StubReply(200, counsellingJson('students')),
      CounsellingApi.sessions: StubReply(200, counsellingJson('sessions_mine')),
      CounsellingApi.session(57): StubReply(200, counsellingJson('session_57')),
      CounsellingApi.freezes: StubReply(200, counsellingJson('freezes')),
      CounsellingApi.recommendations: StubReply(
        200,
        counsellingJson('recs_open'),
      ),
      CounsellingApi.shared: StubReply(200, counsellingJson('shared')),
    });
    expect(await r.cachedStudents(userId: 7), isNull);
    await r.fetchStudents(userId: 7);
    expect((await r.cachedStudents(userId: 7))!.students, hasLength(8));
    await r.fetchMine(userId: 7);
    expect((await r.cachedMine(userId: 7))!.sessions, isNotEmpty);
    await r.fetchHistory(1486, userId: 7);
    expect(await r.cachedHistory(1486, userId: 7), isNotNull);
    await r.fetchSession(57, userId: 7);
    expect((await r.cachedSession(57, userId: 7))!.id, 57);
    await r.fetchFreezes(userId: 7);
    await r.fetchFreezes(userId: 7, lifted: true);
    expect(await r.cachedFreezes(userId: 7), isNotNull);
    expect(await r.cachedFreezes(userId: 7, lifted: true), isNotNull);
    await r.fetchRecommendations(userId: 7);
    await r.fetchRecommendations(userId: 7, decided: true);
    expect(await r.cachedRecommendations(userId: 7), isNotNull);
    expect(await r.cachedRecommendations(userId: 7, decided: true), isNotNull);
    await r.fetchShared(userId: 7);
    expect(await r.cachedShared(userId: 7), isNotNull);
    expect(await r.cachedStudents(userId: 8), isNull);
    expect(a.requests.first.queryParameters['campus'], 1);
  });

  test('writes go through once, with the campus where needed', () async {
    final logged = StubReply(200, counsellingJson('session_logged'));
    final (r, a) = repo({
      'POST ${CounsellingApi.sessions}': logged,
      'POST ${CounsellingApi.action(60, 'held')}': logged,
      'POST ${CounsellingApi.action(60, 'missed')}': logged,
      'POST ${CounsellingApi.action(60, 'cancel')}': logged,
      'POST ${CounsellingApi.action(65, 'commit')}': logged,
      'POST ${CounsellingApi.action(65, 'share')}': logged,
      'POST ${CounsellingApi.action(65, 'unshare')}': logged,
      'POST ${CounsellingApi.commitment(11, 'kept')}': logged,
      'POST ${CounsellingApi.students}': const StubReply(201, {
        'id': 3,
        'note': 'n',
      }),
      'POST ${CounsellingApi.clearFlagPath(3)}': const StubReply(200, {
        'id': 3,
      }),
      'POST ${CounsellingApi.freezes}': const StubReply(201, {'id': 4}),
      'POST ${CounsellingApi.liftPath(4)}': const StubReply(200, {'id': 4}),
      'POST ${CounsellingApi.recommendations}': StubReply(201, openRecJson()),
      'POST ${CounsellingApi.declinePath(2)}': StubReply(200, openRecJson()),
      CounsellingApi.check: StubReply(200, counsellingJson('check')),
      CounsellingApi.shareOptionsPath: StubReply(
        200,
        counsellingJson('share_options'),
      ),
    });
    final draft = SessionDraft(
      mode: SessionMode.log,
      student: 2266,
      heldOn: DateTime(2026, 12, 2),
    );
    await r.create(draft, userId: 7);
    expect((a.requests.last.data as Map)['campus'], 1);
    await r.hold(60, draft.copyWith(mode: SessionMode.hold));
    await r.miss(60);
    await r.cancel(60, 'Ill');
    await r.commit(
      65,
      CommitmentDraft(
        what: 'w',
        consequence: 'c',
        dueOn: DateTime(2026, 12, 9),
      ),
    );
    await r.share(65, users: [5]);
    expect(a.requests.last.data, {
      'departments': <int>[],
      'users': [5],
    });
    await r.unshare(65, 2);
    await r.closeCommitment(11, 'kept', '');
    expect((await r.raiseFlag(2266, 'n', userId: 7)).valueOrNull!.id, 3);
    expect((await r.clearFlag(3, 'ok')).isRight(), isTrue);
    expect(
      (await r.freeze(
        2266,
        const FreezeDraft(reason: 'r'),
        userId: 7,
      )).valueOrNull,
      4,
    );
    expect((await r.lift(4, '')).isRight(), isTrue);
    expect(
      (await r.recommend(
        2266,
        const RecommendDraft(reason: 'r'),
        userId: 7,
      )).isRight(),
      isTrue,
    );
    expect((await r.decline(2, 'no')).isRight(), isTrue);
    expect(
      (await r.check(1495, DateTime(2026, 12, 3, 9), 30, userId: 7)).isRight(),
      isTrue,
    );
    expect((await r.shareOptions(userId: 7)).isRight(), isTrue);
  });

  test(
    'no campus: the reads fail as the campus did, nothing is sent',
    () async {
      final (r, a) = repo({}, campus: res.fail(const Failure.noConnection()));
      expect(
        (await r.fetchStudents(userId: 7)).failureOrNull,
        isA<NoConnection>(),
      );
      expect(
        (await r.freeze(
          1,
          const FreezeDraft(reason: 'r'),
          userId: 7,
        )).failureOrNull,
        isA<NoConnection>(),
      );
      expect(a.requests, isEmpty);
    },
  );
}
