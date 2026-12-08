import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/me/teacher_me_links.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';

import '../../features/teacher/teacher_fixtures.dart';
import '../../helpers/path_adapter.dart';
import '../../helpers/pump_page.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  group('FormSheet.confirm', () {
    late int sent;
    DraftFormCubit<String, String> cubit() => DraftFormCubit<String, String>(
      initial: 'x',
      isValid: (d) => d.isNotEmpty,
      send: (d) async {
        sent++;
        return ok(d);
      },
    );
    setUp(() => sent = 0);

    Widget sheet(DraftFormCubit<String, String> c, {required bool answer}) =>
        FormSheet<String, String>(
          cubit: c,
          title: 'Freeze',
          submitLabel: 'Go',
          doneMessage: 'Done',
          lead: const Text('What happens'),
          confirm: (_, _) async => answer,
          fields: (_, _) => const [],
        );

    testWidgets('a "no" keeps the sheet open and sends nothing', (t) async {
      await pumpPage(t, sheet(cubit(), answer: false));
      expect(find.text('What happens'), findsOneWidget);
      await t.tap(find.text('Go'));
      await t.pumpAndSettle();
      expect(sent, 0);
    });

    testWidgets('a "yes" sends once', (t) async {
      final c = cubit();
      await pumpPage(t, sheet(c, answer: true));
      await t.tap(find.text('Go'));
      await t.pumpAndSettle();
      expect((sent, c.state.done), (1, 'x'));
      await t.pump(const Duration(seconds: 4));
    });
  });

  testWidgets(
    'TeacherMeLinks draws the sections the portal adds after Teaching work',
    (t) async {
      await pumpPage(
        t,
        TeacherMeLinks(
          onStudents: () {},
          onNotices: () {},
          onNotifications: () {},
          onSecurity: () {},
          onMarks: () {},
          more: const [
            HListSection(
              header: 'Counselling',
              children: [HListTile(title: 'Added row')],
            ),
          ],
        ),
      );
      final work = t.getTopLeft(find.text('Marks & quizzes')).dy;
      final added = t.getTopLeft(find.text('Added row')).dy;
      final teaching = t.getTopLeft(find.text('Find a student')).dy;
      expect(work < added && added < teaching, isTrue);
    },
  );

  test("the teacher's context is the portal's campus", () async {
    final dir = await Directory.systemTemp.createTemp('campus_source');
    addTearDown(() => dir.delete(recursive: true));
    final a = PathAdapter({
      TeachingApi.campuses: StubReply(200, teacherJson('campuses')),
    });
    final store = TeachingContextStore(
      TeachingApi(
        Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a,
      ),
      CachedReads(JsonFileCache('student', root: () async => dir)),
    );
    expect(
      (await store.campus(userId: 7)).valueOrNull,
      fixtureContext().campusId,
    );
  });
}
