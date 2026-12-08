import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/datasources/staff_portal_api.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/repositories/staff_portal_repository_impl.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../staff_portal_fixtures.dart';

void main() {
  late Directory dir;
  late CachedReads cached;
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('staff_portal_repos');
    cached = CachedReads(JsonFileCache('student', root: () async => dir));
  });
  tearDown(() => dir.delete(recursive: true));

  (StaffPortalApi, PathAdapter) api(Map<String, StubReply> replies) {
    final a = PathAdapter(replies);
    return (
      StaffPortalApi(
        Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a,
      ),
      a,
    );
  }

  test('today and the approvals are cached per user', () async {
    final (c, _) = api({
      StaffPortalApi.home: StubReply(200, staffPortalJson('home_hoa')),
      StaffPortalApi.approvals: StubReply(
        200,
        staffPortalJson('approvals_dean'),
      ),
      StaffPortalApi.board: StubReply(200, staffPortalJson('board_absent')),
      StaffPortalApi.tutorFacts('63'): StubReply(
        200,
        staffPortalJson('tutor_facts'),
      ),
      'POST ${StaffPortalApi.decideLeave('16')}': const StubReply(200),
    });
    final repo = StaffPortalRepositoryImpl(c, cached);
    expect(await repo.cachedHome(userId: 1), isNull);
    await repo.fetchHome(userId: 1);
    expect((await repo.cachedHome(userId: 1))!.board!.totals.strength, 1415);
    expect(await repo.cachedHome(userId: 2), isNull);
    await repo.fetchApprovals(userId: 1);
    final inbox = (await repo.cachedApprovals(userId: 1))!;
    expect(inbox.kinds, ['leave', 'tutor']);
    expect(
      inbox.items.where((i) => i.coversAssessment),
      isEmpty,
      reason: 'the Dean is never offered a missed-assessment request',
    );
    expect(
      (await repo.fetchBoard(campus: 1, bucket: 'absent')).valueOrNull,
      hasLength(5),
    );
    expect((await repo.fetchTutorFacts('63')).valueOrNull!.blocks, isEmpty);
    final ok = await repo.decide(
      const ApprovalItem(kind: ApprovalKind.leave, id: '16'),
      const ApprovalDecision(approve: false),
    );
    expect(ok.isRight(), isTrue);
  });

  test('a failed read keeps the cached copy', () async {
    final (c, _) = api({
      StaffPortalApi.home: StubReply(200, staffPortalJson('home_hoa')),
    });
    final repo = StaffPortalRepositoryImpl(c, cached);
    await repo.fetchHome(userId: 1);
    final (down, _) = api({StaffPortalApi.home: const StubReply(500)});
    final offline = StaffPortalRepositoryImpl(down, cached);
    expect((await offline.fetchHome(userId: 1)).failureOrNull, isA<Server>());
    expect(await offline.cachedHome(userId: 1), isNotNull);
  });

  test('a student: the record and the standing read together', () async {
    final (c, _) = api({
      StaffPortalApi.search: StubReply(200, staffPortalJson('search')),
      StaffPortalApi.profile(2823): StubReply(
        200,
        staffPortalJson('student_360'),
      ),
      StaffPortalApi.standing(2823): StubReply(
        200,
        staffPortalJson('standing'),
      ),
    });
    final repo = StudentFinderRepositoryImpl(c, cached);
    expect((await repo.search('rizvi')).valueOrNull, isNotEmpty);
    final s = (await repo.fetchStudent(2823, userId: 1)).valueOrNull!;
    expect(s.attendance, isNotNull);
    expect((await repo.cachedStudent(2823, userId: 1))!.attendance, isNotNull);
  });

  test('a standing the viewer may not read is left out', () async {
    final (c, _) = api({
      StaffPortalApi.profile(2823): StubReply(
        200,
        staffPortalJson('student_360'),
      ),
      StaffPortalApi.standing(2823): StubReply(
        403,
        staffPortalJson('standing_forbidden'),
      ),
    });
    final s = (await StudentFinderRepositoryImpl(
      c,
      cached,
    ).fetchStudent(2823, userId: 1)).valueOrNull!;
    expect((s.fullName, s.attendance), ('Ali Rizvi', null));
  });

  test('a refused record fails the read', () async {
    final (c, _) = api({
      StaffPortalApi.profile(9): const StubReply(404, {'detail': 'Not found.'}),
      StaffPortalApi.standing(9): const StubReply(404),
    });
    final r = await StudentFinderRepositoryImpl(
      c,
      cached,
    ).fetchStudent(9, userId: 1);
    expect(r.failureOrNull, isA<NotFound>());
  });
}
