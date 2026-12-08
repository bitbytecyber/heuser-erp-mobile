import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/parent_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/ward_extras_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/repositories/wards_repository_impl.dart';
import 'package:heuser_erp_mobile/features/parent/domain/printed_challans.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../parent_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('parent_repo');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  WardsRepositoryImpl repo(PathAdapter a) {
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = a;
    return WardsRepositoryImpl(ParentApi(dio), WardExtrasApi(dio), cache);
  }

  const zainBase = 'api/v1/parent-portal/child/1427/';

  test('Wards are cached per Guardian; the choice is remembered', () async {
    final r = repo(
      PathAdapter({ParentApi.children: StubReply(200, parentJson('children'))}),
    );
    expect(await r.cachedWards(userId: 9), isNull);
    final list = (await r.fetchWards(userId: 9)).valueOrNull!;
    expect(await r.cachedWards(userId: 9), list);
    expect(await r.cachedWards(userId: 10), isNull);
    expect(await r.rememberedWard(userId: 9), isNull);
    await r.rememberWard(userId: 9, ward: 1427);
    expect(await r.rememberedWard(userId: 9), 1427);
    expect(identical(r.ward(1427), r.ward(1427)), isTrue);
  });

  test('Today reads six sections at once and caches the bundle', () async {
    final a = PathAdapter({
      '${zainBase}today/': StubReply(200, parentJson('today')),
      '${zainBase}status/': StubReply(200, parentJson('status_clear')),
      '${zainBase}attendance/standing/': StubReply(200, parentJson('standing')),
      '${zainBase}steps/': StubReply(200, parentJson('steps_ladder')),
      '${zainBase}meetings/': StubReply(200, parentJson('meetings_empty')),
      '${zainBase}leave/': StubReply(200, parentJson('leave_empty')),
    });
    final w = repo(a).ward(1427);
    final home = (await w.fetchHome(userId: 9)).valueOrNull!;
    expect(a.requests, hasLength(6));
    expect(home.steps.single.kindLabel, 'Bunk');
    expect(home.standing!.overall.percent, isNotNull);
    expect(await w.cachedHome(userId: 9), home);
  });

  test(
    'Today keeps a failing section from the cache, fails only on today/',
    () async {
      final ok = PathAdapter({
        '${zainBase}today/': StubReply(200, parentJson('today')),
        '${zainBase}status/': StubReply(200, parentJson('status_clear')),
        '${zainBase}attendance/standing/': StubReply(
          200,
          parentJson('standing'),
        ),
        '${zainBase}steps/': StubReply(200, parentJson('steps_ladder')),
        '${zainBase}meetings/': StubReply(200, parentJson('meetings')),
        '${zainBase}leave/': StubReply(200, parentJson('leave')),
      });
      final first = (await repo(ok).ward(1427).fetchHome(userId: 9))
          .valueOrNull!;
      final flaky = PathAdapter({
        '${zainBase}today/': StubReply(200, parentJson('today')),
        '${zainBase}status/': StubReply(200, parentJson('status_clear')),
        '${zainBase}attendance/standing/': const StubReply(500),
        '${zainBase}steps/': const StubReply(500),
        '${zainBase}meetings/': const StubReply(500),
        '${zainBase}leave/': const StubReply(500),
      });
      final second = (await repo(flaky).ward(1427).fetchHome(userId: 9))
          .valueOrNull!;
      expect(second.standing, first.standing);
      expect(second.meetings, first.meetings);
      expect(second.leave, first.leave);

      final down = PathAdapter({
        '${zainBase}today/': const StubReply(404, {
          'detail': 'Not one of your children.',
        }),
        '${zainBase}status/': const StubReply(404),
        '${zainBase}attendance/standing/': const StubReply(404),
        '${zainBase}steps/': const StubReply(404),
        '${zainBase}meetings/': const StubReply(404),
        '${zainBase}leave/': const StubReply(404),
      });
      final f = (await repo(down).ward(1427).fetchHome(userId: 9))
          .failureOrNull;
      expect(f, isA<NotFound>());
    },
  );

  test(
    'records: results and reports together, with the finance lock',
    () async {
      final a = PathAdapter({
        'api/v1/parent-portal/child/1445/results/': StubReply(
          200,
          parentJson('results'),
        ),
        'api/v1/parent-portal/child/1445/reports/': StubReply(
          200,
          parentJson('reports'),
        ),
      });
      final rec = (await repo(a).ward(1445).fetchRecords(userId: 9))
          .valueOrNull!;
      expect(rec.reports, isNotEmpty);
      expect(rec.downloads.downloads, parentJson('reports')['downloads']);
    },
  );

  test('attendance overview is the standing alone, cached per Ward', () async {
    final a = PathAdapter({
      '${zainBase}attendance/standing/': StubReply(200, parentJson('standing')),
    });
    final w = repo(a).ward(1427);
    final o = (await w.fetchOverview(userId: 9)).valueOrNull!;
    expect(o.counters.subjects, isEmpty);
    expect(await w.cachedOverview(userId: 9), o);
    expect(await repo(a).ward(1447).cachedOverview(userId: 9), isNull);
  });

  test('the transcript and letters are never served to a Guardian', () async {
    final r = repo(PathAdapter({}));
    expect((await r.ward(1427).transcriptPdf()).failureOrNull, isA<NotFound>());
    expect(
      (await r.ward(1427).probationLetterPdf(1)).failureOrNull,
      isA<NotFound>(),
    );
    expect((await r.reportPdf(1)).failureOrNull, isA<NotFound>());
    final printed = PrintedChallans(r.ward(1427));
    expect((await printed.transcriptPdf()).failureOrNull, isA<NotFound>());
    expect(
      (await printed.probationLetterPdf(1)).failureOrNull,
      isA<NotFound>(),
    );
  });

  test('household fees are cached per Guardian', () async {
    final a = PathAdapter({
      WardExtrasApi.fees: StubReply(200, parentJson('fees_household')),
    });
    final r = repo(a);
    final fees = (await r.fetchFees(userId: 9)).valueOrNull!;
    expect(await r.cachedFees(userId: 9), fees);
  });

  test("ward reads go through the Ward's own endpoints and cache", () async {
    final a = PathAdapter({
      '${zainBase}overview/': StubReply(200, parentJson('overview')),
      '${zainBase}meetings/': StubReply(200, parentJson('meetings')),
      '${zainBase}steps/': StubReply(200, parentJson('steps_ladder')),
      '${zainBase}appeals/': StubReply(200, parentJson('appeals')),
      '${zainBase}subject-changes/': StubReply(
        200,
        parentJson('subject_changes'),
      ),
      '${zainBase}leave/': StubReply(200, parentJson('leave')),
      '${zainBase}attendance/calendar/': StubReply(
        200,
        parentJson('calendar_2026_11'),
      ),
      '${zainBase}attendance/subject/14/': StubReply(
        200,
        parentJson('subject_physics'),
      ),
      '${zainBase}timetable/': StubReply(200, parentJson('timetable')),
      WardExtrasApi.homework: StubReply(200, parentJson('homework')),
      WardExtrasApi.exams: StubReply(200, parentJson('exams_empty')),
      WardExtrasApi.challans: StubReply(200, parentJson('challans_empty')),
      WardExtrasApi.crp: StubReply(200, parentJson('crp_held')),
    });
    final w = repo(a).ward(1427);
    final profile = (await w.fetchProfile(userId: 9)).valueOrNull!;
    expect(await w.cachedProfile(userId: 9), profile);
    final meetings = (await w.fetchMeetings(userId: 9)).valueOrNull!;
    expect(await w.cachedMeetings(userId: 9), meetings);
    expect(await w.cachedSteps(userId: 9), isNull);
    await w.fetchSteps(userId: 9);
    expect(await w.cachedSteps(userId: 9), isNotNull);
    await w.fetchAppeals(userId: 9);
    expect(await w.cachedAppeals(userId: 9), isNotNull);
    await w.fetchChanges(userId: 9);
    expect(await w.cachedChanges(userId: 9), isNotNull);
    await w.fetchLeave(userId: 9);
    expect(await w.cachedLeave(userId: 9), isNotNull);
    final month = DateTime(2026, 11);
    await w.fetchMonth(userId: 9, month: month);
    expect(await w.cachedMonth(userId: 9, month: month), isNotNull);
    await w.fetchSubject(userId: 9, course: 14);
    expect(await w.cachedSubject(userId: 9, course: 14), isNotNull);
    final monday = DateTime(2026, 11, 30);
    await w.fetchWeek(userId: 9, monday: monday);
    expect(await w.cachedWeek(userId: 9, monday: monday), isNotNull);
    await w.fetchHomework(userId: 9);
    expect(await w.cachedHomework(userId: 9), isNotNull);
    await w.fetchExams(userId: 9);
    expect(await w.cachedExams(userId: 9), isNotNull);
    await w.fetchChallans(userId: 9);
    expect(await w.cachedChallans(userId: 9), isNotNull);
    await w.fetchCrp(userId: 9);
    expect((await w.cachedCrp(userId: 9))!.places.single.status, 'held');
  });
}
