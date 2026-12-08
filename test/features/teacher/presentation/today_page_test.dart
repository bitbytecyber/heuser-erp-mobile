import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/sync/outbox_sync_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/today/teacher_today_page.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

import '../teacher_fixtures.dart';
import 'teacher_fakes.dart';
import 'teacher_harness.dart';
import 'work_fakes.dart';

void main() {
  TeacherHome home() => fixtureHome().copyWith(registers: null);

  Future<void> pump(
    WidgetTester t, {
    TeacherHome? value,
    Failure? failure,
    double scale = 1,
    bool dark = false,
    List<PendingMarks> pending = const [],
    List<PendingScores> pendingMarks = const [],
    MySittings sittings = const MySittings(),
    PtmPage meetings = const PtmPage(),
    void Function(int)? onRegister,
    void Function(int)? onSitting,
    DateTime? now,
  }) async {
    final repo = FakeRegisterRepository();
    for (final p in pending) {
      repo.outbox[p.session] = p;
    }
    final marks = FakeMarksRepository();
    for (final p in pendingMarks) {
      marks.outbox[p.assessment] = p;
    }
    final cubit = OutboxSyncCubit(repo, marks, userId: 1);
    await cubit.recount();
    final mine = ReadCubit<MySittings>(
      cached: () async => null,
      fetch: () async => ok(sittings),
    );
    await mine.start();
    final ptm = ReadCubit<PtmPage>(
      cached: () async => null,
      fetch: () async => ok(meetings),
    );
    await ptm.start();
    await pumpRead<TeacherHome>(
      t,
      TeacherTodayPage(
        onRegister: (id) async => onRegister?.call(id),
        onHomework: () {},
        onQuestions: () {},
        onFindStudent: () {},
        onMarks: () async {},
        onMeetings: () async {},
        onSitting: (id) async => onSitting?.call(id),
        clock: () => now ?? DateTime(2026, 12, 2, 8, 30),
      ),
      value: value,
      failure: failure,
      textScale: scale,
      dark: dark,
      extra: [
        BlocProvider<OutboxSyncCubit>.value(value: cubit),
        BlocProvider<ReadCubit<MySittings>>.value(value: mine),
        BlocProvider<ReadCubit<PtmPage>>.value(value: ptm),
      ],
    );
  }

  testWidgets('classes left, now, and what needs the teacher (captured)', (
    t,
  ) async {
    await pump(t, value: home());
    expect(find.text('2'), findsOneWidget);
    expect(find.text('of 2 classes left'), findsOneWidget);
    expect(find.text('Homework to mark'), findsOneWidget);
    expect(find.text('66 hand-ins waiting'), findsOneWidget);
    expect(find.text("Today's classes"), findsOneWidget);
    expect(find.text('A2 PHY · G1'), findsWidgets);
    expect(find.text('71 students'), findsNothing); // "R106 · 71 students"
    expect(find.textContaining('71 students'), findsOneWidget);
  });

  testWidgets('after the last class the figure counts classes done', (t) async {
    await pump(t, value: home(), now: DateTime(2026, 12, 2, 15));
    expect(find.text('2'), findsOneWidget);
    expect(find.text('classes done today'), findsOneWidget);
    expect(find.textContaining('classes left'), findsNothing);
    expect(find.bySemanticsLabel('2 classes done today'), findsOneWidget);
  });

  testWidgets('a marker sees registers to take; unsent marks come first', (
    t,
  ) async {
    int? opened;
    await pump(
      t,
      value: fixtureHome(),
      pending: const [PendingMarks(session: 9, label: 'AS MED · G1')],
      onRegister: (id) => opened = id,
      now: DateTime(2026, 12, 2, 9),
    );
    expect(find.text('Marks not sent yet'), findsOneWidget);
    expect(find.text('Registers to take'), findsOneWidget);
    await t.tap(find.text('Marks not sent yet'));
    await t.pumpAndSettle();
    expect(opened, 9);
  });

  testWidgets('a failure offers a retry', (t) async {
    await pump(t, failure: const Failure.noConnection());
    expect(find.text("Couldn't load today"), findsOneWidget);
  });

  testWidgets('200% text, dark: nothing overflows', (t) async {
    await pump(t, value: fixtureHome(), scale: 2, dark: true);
    expectNoOverflow(t);
  });

  testWidgets('marks to enter, a returned section, unsent marks and meetings', (
    t,
  ) async {
    int? sheet;
    await pump(
      t,
      value: home(),
      sittings: MySittings.fromServer(teacherJson('my_assessments')! as List),
      pendingMarks: const [PendingScores(assessment: 35, label: 'A2 test')],
      meetings: const PtmPage(
        results: [
          PtmRequest(id: 'a', student: 1, guardianName: 'Faris Abbasi'),
        ],
      ),
      onSitting: (id) => sheet = id,
    );
    expect(find.text('Marks to enter'), findsOneWidget);
    expect(find.text('1 assessment still needs marks'), findsOneWidget);
    expect(find.text('Marks returned'), findsOneWidget);
    expect(find.text('1 section came back for correction'), findsOneWidget);
    expect(find.text('Meeting requests'), findsOneWidget);
    expect(find.text('1 waiting for your answer'), findsOneWidget);
    await t.tap(find.text('Marks not sent yet'));
    await t.pumpAndSettle();
    expect(sheet, 35);
  });
}
