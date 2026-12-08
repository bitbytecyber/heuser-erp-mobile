import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/appeals_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/overview_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/records_repositories_impl.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../records_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_records');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  Dio dio(HttpClientAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;

  test('overview: fetched with the profile, cached per user', () async {
    final adapter = PathAdapter({
      OverviewApi.overview: StubReply(200, recordsJson('overview')),
      OverviewApi.profile: StubReply(200, recordsJson('me_profile')),
    });
    final r = OverviewRepositoryImpl(OverviewApi(dio(adapter)), cache);
    expect(await r.cached(userId: 1), isNull);
    final b = (await r.fetch(userId: 1)).valueOrNull!;
    expect(b.overview.student.name, 'Zainab Bukhari');
    expect(b.contact!.phone, '+923214567890');
    final cached = await r.cached(userId: 1);
    expect(cached, b);
    expect(await r.cached(userId: 2), isNull);
  });

  test(
    'a failed profile keeps the last contact; a failed overview fails',
    () async {
      final first = OverviewRepositoryImpl(
        OverviewApi(
          dio(
            PathAdapter({
              OverviewApi.overview: StubReply(200, recordsJson('overview')),
              OverviewApi.profile: StubReply(200, recordsJson('me_profile')),
            }),
          ),
        ),
        cache,
      );
      await first.fetch(userId: 1);
      final noProfile = OverviewRepositoryImpl(
        OverviewApi(
          dio(
            PathAdapter({
              OverviewApi.overview: StubReply(
                200,
                recordsJson('overview_suspended'),
              ),
              OverviewApi.profile: const StubReply(500),
            }),
          ),
        ),
        cache,
      );
      final b = (await noProfile.fetch(userId: 1)).valueOrNull!;
      expect(b.overview.suspended, isTrue);
      expect(b.contact!.email, 'student.2026000010@heuser.test');
      final down = OverviewRepositoryImpl(
        OverviewApi(dio(StubAdapter([const StubReply(500)]))),
        cache,
      );
      expect((await down.fetch(userId: 1)).failureOrNull, isA<Server>());
      expect((await down.cached(userId: 1))!.overview.suspended, isTrue);
    },
  );

  test('appeals and changes: cached; writes pass through', () async {
    final adapter = StubAdapter([
      StubReply(200, recordsJson('appeals')),
      StubReply(201, recordsJson('appeal_filed')),
      StubReply(200, recordsJson('changes')),
      StubReply(201, recordsJson('change_created')),
      StubReply(200, recordsJson('change_withdrawn')),
      StubReply(400, recordsJson('change_error_appeal')),
    ]);
    final appeals = AppealsRepositoryImpl(AppealsApi(dio(adapter)), cache);
    final a = (await appeals.fetch(userId: 1)).valueOrNull!;
    expect(await appeals.cached(userId: 1), a);
    final filed = await appeals.file(kind: 'flag', id: 827, grounds: 'x');
    expect(filed.valueOrNull!.kind, 'flag');

    final changes = SubjectChangeRepositoryImpl(
      SubjectChangeApi(dio(adapter)),
      cache,
    );
    final c = (await changes.fetch(userId: 1)).valueOrNull!;
    expect(await changes.cached(userId: 1), c);
    const draft = ChangeDraft(addCourse: 15, reason: 'r');
    expect((await changes.submit(draft)).isRight(), isTrue);
    expect((await changes.withdraw(31)).valueOrNull!.stage, 'withdrawn');
    expect((await changes.appeal(31, 'x')).failureOrNull, isA<Validation>());
  });
}
