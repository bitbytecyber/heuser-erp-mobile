import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/register_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/register_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../teacher_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;
  late JsonFileCache drafts;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('register_repo');
    cache = JsonFileCache('student', root: () async => dir);
    drafts = JsonFileCache('drafts', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  Dio dio(PathAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;

  group('RegisterRepositoryImpl', () {
    RegisterRepositoryImpl repo(PathAdapter a) =>
        RegisterRepositoryImpl(RegisterApi(dio(a)), cache, drafts);

    test('a register is cached per user', () async {
      final r = repo(
        PathAdapter({
          RegisterApi.register(7): StubReply(
            200,
            teacherJson('register_closed'),
          ),
        }),
      );
      final reg = (await r.fetchRegister(7, userId: 1)).valueOrNull!;
      expect(await r.cachedRegister(7, userId: 1), reg);
      expect(await r.cachedRegister(7, userId: 2), isNull);
    });

    test('the outbox keeps one submission per class until cleared', () async {
      final r = repo(PathAdapter({}));
      const a = PendingMarks(
        session: 1,
        marks: [PendingMark(student: 5, state: MarkState.present)],
      );
      const b = PendingMarks(
        session: 1,
        marks: [PendingMark(student: 5, state: MarkState.late)],
      );
      const c = PendingMarks(session: 2);
      await r.keepPending(a, userId: 1);
      await r.keepPending(c, userId: 1);
      await r.keepPending(b, userId: 1);
      expect(await r.pending(1, userId: 1), b);
      expect(await r.allPending(userId: 1), hasLength(2));
      expect(await r.allPending(userId: 2), isEmpty);
      await r.clearPending(1, userId: 1);
      await r.clearPending(2, userId: 1);
      expect(await r.allPending(userId: 1), isEmpty);
    });

    test('a row in another shape is skipped', () async {
      await drafts.write('register_outbox_1', {
        'pending': [
          {'nonsense': true},
          const PendingMarks(session: 3).toJson(),
        ],
      });
      final r = repo(PathAdapter({}));
      expect((await r.allPending(userId: 1)).single.session, 3);
    });

    test('send posts the marks', () async {
      final a = PathAdapter({
        RegisterApi.mark(4): const StubReply(200, {
          'changed': 1,
          'state': 'partial',
          'open_bunk_flags': 0,
        }),
      });
      final res = await repo(a).send(const PendingMarks(session: 4));
      expect(res.valueOrNull!.changed, 1);
      expect(a.requests.single.method, 'POST');
    });
  });
}
