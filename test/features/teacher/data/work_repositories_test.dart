import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/discipline_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/exemptions_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/peer_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/ptm_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/discipline_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/exemptions_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/meetings_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/peer_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/subject_change_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../teacher_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('work_repos');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  Dio dio(PathAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;

  Map<String, StubReply> withCampus(Map<String, StubReply> more) => {
    TeachingApi.campuses: StubReply(200, teacherJson('campuses')),
    ...more,
  };

  TeachingContextStore context(Dio d) =>
      TeachingContextStore(TeachingApi(d), CachedReads(cache));

  test('DisciplineCasesRepositoryImpl caches the list and a record', () async {
    final a = PathAdapter(
      withCampus({
        DisciplineApi.records: StubReply(200, teacherJson('discipline_list')),
        DisciplineApi.record('x'): StubReply(
          200,
          teacherJson('discipline_created'),
        ),
        DisciplineApi.students: StubReply(200, teacherJson('students_summary')),
        'POST ${DisciplineApi.resolve('x')}': StubReply(
          200,
          teacherJson('discipline_created'),
        ),
      }),
    );
    final d = dio(a);
    final r = DisciplineCasesRepositoryImpl(
      DisciplineApi(d),
      context(d),
      CachedReads(cache),
    );
    final list = (await r.fetchRecords(userId: 1)).valueOrNull!;
    expect(await r.cachedRecords(userId: 1), list);
    final one = (await r.fetchRecord('x', userId: 1)).valueOrNull!;
    expect(await r.cachedRecord('x', userId: 1), one);
    expect((await r.searchStudents('a', userId: 1)).valueOrNull, isNotEmpty);
    expect((await r.resolve('x', 'done')).isOk, isTrue);
  });

  test(
    'MeetingsRepositoryImpl invites as the teacher on the campus and year',
    () async {
      final a = PathAdapter(
        withCampus({
          PtmApi.requests: StubReply(200, teacherJson('ptm_list')),
          PtmApi.self: StubReply(200, teacherJson('ptm_my_teacher')),
          'POST ${PtmApi.requests}': StubReply(201, teacherJson('ptm_request')),
          PtmApi.guardians: StubReply(200, teacherJson('ptm_guardians')),
        }),
      );
      final d = dio(a);
      final r = MeetingsRepositoryImpl(
        PtmApi(d),
        DisciplineApi(d),
        context(d),
        CachedReads(cache),
      );
      final list = (await r.fetchRequests(userId: 1)).valueOrNull!;
      expect(await r.cachedRequests(userId: 1), list);
      expect((await r.guardians(2266)).valueOrNull!.single.guardianId, 2265);
      final made = await r.invite(
        const MeetingDraft(
          student: 2266,
          guardians: {2265},
          subject: 's',
          message: 'm',
        ),
        userId: 1,
      );
      expect(made.isOk, isTrue);
      final body = a.requests.last.data as Map;
      expect(body['teacher'], 70);
      expect(body['campus'], 1);
      expect(body['academic_year'], 2);
      expect(body['given_email'], 'abdul.ghani.noor@heuser.test');
    },
  );

  test('MeetingsRepositoryImpl: not a teacher, nothing is sent', () async {
    final a = PathAdapter(
      withCampus({
        PtmApi.self: const StubReply(200, {'teacher': null}),
      }),
    );
    final d = dio(a);
    final r = MeetingsRepositoryImpl(
      PtmApi(d),
      DisciplineApi(d),
      context(d),
      CachedReads(cache),
    );
    expect((await r.invite(const MeetingDraft(), userId: 1)).isOk, isFalse);
    expect(a.requests.where((q) => q.method == 'POST'), isEmpty);
  });

  test(
    'ChangeRequestsRepositoryImpl options and raise on the campus',
    () async {
      final a = PathAdapter(
        withCampus({
          SubjectChangeApi.requests: StubReply(
            200,
            teacherJson('change_requests_empty'),
          ),
          SubjectChangeApi.options: StubReply(
            200,
            teacherJson('change_options'),
          ),
          'POST ${SubjectChangeApi.requests}': const StubReply(201, {
            'id': 1,
            'student': 2266,
          }),
        }),
      );
      final d = dio(a);
      final r = ChangeRequestsRepositoryImpl(
        SubjectChangeApi(d),
        context(d),
        CachedReads(cache),
      );
      expect((await r.fetchRequests(userId: 1)).isOk, isTrue);
      expect(await r.cachedRequests(userId: 1), isNotNull);
      expect((await r.options(2266, userId: 1)).valueOrNull!.held, isNotEmpty);
      expect(
        (await r.raise(
          const ChangeDraft(student: 2266, course: 14),
          userId: 1,
        )).isOk,
        isTrue,
      );
      expect((a.requests.last.data as Map)['campus'], 1);
    },
  );

  test(
    'PeerDecisionsRepositoryImpl actions name their path and body',
    () async {
      final a = PathAdapter(
        withCampus({
          PeerApi.overview: StubReply(200, teacherJson('peer_overview')),
          'POST ${PeerApi.approval(1, 'decide')}': const StubReply(200, {}),
          'POST ${PeerApi.approval(1, 'withdraw')}': const StubReply(200, {}),
          'POST ${PeerApi.approval(1, 'revoke')}': const StubReply(200, {}),
          'POST ${PeerApi.cancelClass(2)}': const StubReply(200, {}),
          'POST ${PeerApi.noShow(3)}': const StubReply(200, {}),
        }),
      );
      final d = dio(a);
      final r = PeerDecisionsRepositoryImpl(
        PeerApi(d),
        context(d),
        CachedReads(cache),
      );
      expect((await r.fetchOverview(userId: 1)).isOk, isTrue);
      expect(await r.cachedOverview(userId: 1), isNotNull);
      await r.decide(1, approve: false, note: ' not now ');
      expect(a.requests.last.data, {'approve': false, 'note': 'not now'});
      await r.withdrawOffer(1);
      await r.revoke(1, 'r');
      expect(a.requests.last.data, {'reason': 'r'});
      await r.cancelClass(2, 'c');
      await r.noShow(3);
      expect(a.requests.last.path, PeerApi.noShow(3));
    },
  );

  test('ExemptionsRepositoryImpl reads and writes on the campus', () async {
    final row = (teacherMap('exemption_list')['exemptions']! as List).first;
    final a = PathAdapter(
      withCampus({
        ExemptionsApi.list: StubReply(200, teacherJson('exemption_list')),
        ExemptionsApi.options: StubReply(200, teacherJson('exemption_options')),
        ExemptionsApi.students: StubReply(
          200,
          teacherJson('exemption_students'),
        ),
        ExemptionsApi.groups: StubReply(200, teacherJson('exemption_groups')),
        ExemptionsApi.groupStudents(275): const StubReply(200, {
          'students': [
            {'id': 1, 'name': 'A', 'std_id': '1'},
          ],
        }),
        ExemptionsApi.one(5): StubReply(200, row),
        'POST ${ExemptionsApi.preview}': const StubReply(200, {
          'students': <Object>[],
        }),
        'POST ${ExemptionsApi.list}': StubReply(201, row),
        'POST ${ExemptionsApi.release(5)}': StubReply(200, row),
        'POST ${ExemptionsApi.cancel(5)}': StubReply(200, row),
      }),
    );
    final d = dio(a);
    final r = ExemptionsRepositoryImpl(
      ExemptionsApi(d),
      context(d),
      CachedReads(cache),
    );
    final l = (await r.fetchList('all', userId: 1)).valueOrNull!;
    expect(await r.cachedList('all', userId: 1), l);
    expect((await r.options(userId: 1)).valueOrNull!.canIssue, isTrue);
    expect((await r.searchStudents('ah', userId: 1)).valueOrNull, isNotEmpty);
    expect((await r.searchGroups('bio', userId: 1)).valueOrNull, isNotEmpty);
    expect(
      (await r.groupStudents(
        275,
        DateTime(2026, 12, 2),
      )).valueOrNull!.single.student,
      1,
    );
    expect(a.requests.last.queryParameters, {'date': '2026-12-02'});
    expect((await r.fetchOne(5)).isOk, isTrue);
    const draft = ExemptionDraft(students: [ExemptStudent(student: 1)]);
    expect((await r.preview(draft, userId: 1)).valueOrNull!.classes, 0);
    expect((await r.create(draft, userId: 1)).isOk, isTrue);
    expect((await r.release(5, students: [1])).isOk, isTrue);
    expect((await r.cancel(5)).isOk, isTrue);
  });
}
