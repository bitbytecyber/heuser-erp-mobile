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

  group('discarding', () {
    Future<DraftFormCubit<String, String>> open(WidgetTester t) async {
      final c = DraftFormCubit<String, String>(
        initial: '',
        isValid: (d) => d.isNotEmpty,
        send: (d) async => ok(d),
      );
      await pumpPage(
        t,
        Builder(
          builder: (context) => HButton.filled(
            label: 'Open',
            onPressed: () => Navigator.of(context).push(
              PageRouteBuilder<void>(
                pageBuilder: (_, _, _) => FormSheet<String, String>(
                  cubit: c,
                  title: 'Leave',
                  submitLabel: 'Send',
                  doneMessage: 'Sent',
                  fields: (_, _) => const [],
                ),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('Open'));
      await t.pumpAndSettle();
      return c;
    }

    final close = find.byWidgetPredicate(
      (w) => w is HIconButton && w.semanticsLabel == 'Close',
    );

    testWidgets('an untouched form closes at once', (t) async {
      await open(t);
      await t.tap(close);
      await t.pumpAndSettle();
      expect(find.text('Leave'), findsNothing);
    });

    testWidgets('a typed one asks, and keeps or discards', (t) async {
      final c = await open(t);
      c.edit((_) => 'wedding');
      await t.pumpAndSettle();
      await t.tap(close);
      await t.pumpAndSettle();
      expect(find.text('Discard what you typed?'), findsOneWidget);
      await t.tap(find.text('Keep editing'));
      await t.pumpAndSettle();
      expect(find.text('Leave'), findsWidgets);
      await t.tap(close);
      await t.pumpAndSettle();
      await t.tap(find.text('Discard'));
      await t.pumpAndSettle();
      expect(find.text('Leave'), findsNothing);
    });
  });

  testWidgets('a typed sheet cannot be swiped away', (t) async {
    final c = DraftFormCubit<String, String>(
      initial: '',
      isValid: (d) => d.isNotEmpty,
      send: (d) async => ok(d),
    );
    await pumpPage(
      t,
      Builder(
        builder: (context) => HButton.filled(
          label: 'Open',
          onPressed: () => Navigator.of(context).push(
            HSheetPage<void>(
              child: FormSheet<String, String>(
                cubit: c,
                title: 'Leave',
                submitLabel: 'Send',
                doneMessage: 'Sent',
                fields: (_, _) => const [],
              ),
            ).createRoute(context),
          ),
        ),
      ),
    );
    await t.tap(find.text('Open'));
    await t.pumpAndSettle();
    // Untouched, it swipes away as any sheet does.
    await t.fling(find.text('Send'), const Offset(0, 500), 1500);
    await t.pumpAndSettle();
    expect(find.text('Send'), findsNothing);
    await t.tap(find.text('Open'));
    await t.pumpAndSettle();
    c.edit((_) => 'wedding');
    await t.pumpAndSettle();
    // By the content, which scrolls, and by the button bar, which does not.
    for (final handle in [find.text('Leave').first, find.text('Send')]) {
      await t.fling(handle, const Offset(0, 500), 1500);
      await t.pumpAndSettle();
      expect(find.text('Send'), findsOneWidget);
    }
  });

  testWidgets('typing in a sheet keeps the field focused', (t) async {
    final c = DraftFormCubit<String, String>(
      initial: '',
      isValid: (d) => d.isNotEmpty,
      send: (d) async => ok(d),
    );
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await pumpPage(
      t,
      Builder(
        builder: (context) => HButton.filled(
          label: 'Open',
          onPressed: () => Navigator.of(context).push(
            HSheetPage<void>(
              child: FormSheet<String, String>(
                cubit: c,
                title: 'Leave',
                submitLabel: 'Send',
                doneMessage: 'Sent',
                fields: (_, _) => [
                  HTextField(
                    label: 'Reason',
                    focusNode: focus,
                    onChanged: (v) => c.edit((_) => v),
                  ),
                ],
              ),
            ).createRoute(context),
          ),
        ),
      ),
    );
    await t.tap(find.text('Open'));
    await t.pumpAndSettle();
    await t.tap(find.byType(HTextField));
    await t.pump();
    final field = t.state(find.byType(EditableText));
    // The first letter makes the sheet refuse to pop.
    t.testTextInput.enterText('w');
    await t.pumpAndSettle();
    expect(focus.hasFocus, isTrue);
    expect(t.state(find.byType(EditableText)), same(field));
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
