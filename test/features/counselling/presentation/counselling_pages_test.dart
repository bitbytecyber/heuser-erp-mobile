import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/counselling_me_links.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/my_students_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_case_cubit.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_counselling_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_query_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../counselling_fixtures.dart';
import 'counselling_fakes.dart';

void main() {
  setUpAll(registerCounsellingFallbacks);

  MyStudentsPage home({void Function(CounselledStudent)? onOpen}) =>
      MyStudentsPage(
        onOpen: onOpen ?? (_) {},
        onSessions: () {},
        onFreezes: () {},
        onRecommendations: () {},
        onShared: () {},
      );

  group('MyStudentsPage', () {
    testWidgets('tally, filters and search over the captured list', (t) async {
      CounselledStudent? opened;
      await pumpRead<MyStudents>(
        t,
        home(onOpen: (s) => opened = s),
        value: fixtureStudents(),
        extra: [
          BlocProvider<StudentQueryCubit>(create: (_) => StudentQueryCubit()),
        ],
      );
      expect(find.text('need you'), findsOneWidget);
      expect(find.text('portal frozen'), findsOneWidget);
      expect(find.text('8 students'), findsOneWidget);
      await t.tap(find.text('Frozen · 1'));
      await t.pumpAndSettle();
      expect(find.text('1 student'), findsOneWidget);
      expect(find.text('Frozen'), findsWidgets);
      await t.tap(find.text('Dua Baig'));
      expect(opened!.freeze, isNotNull);
      await t.tap(find.text('All · 8'));
      await t.enterText(find.byType(EditableText), 'yahya');
      await t.pumpAndSettle();
      expect(find.text('Yahya Memon'), findsOneWidget);
      expect(find.text('Flagged'), findsWidgets);
    });

    testWidgets('a failed read; 200% text', (t) async {
      await pumpRead<MyStudents>(
        t,
        home(),
        failure: const Failure.forbidden(
          message: 'Missing required capability',
        ),
        extra: [
          BlocProvider<StudentQueryCubit>(create: (_) => StudentQueryCubit()),
        ],
      );
      expect(find.text("Couldn't load your students"), findsOneWidget);
      await pumpRead<MyStudents>(
        t,
        home(),
        value: fixtureStudents(),
        textScale: 2,
        extra: [
          BlocProvider<StudentQueryCubit>(create: (_) => StudentQueryCubit()),
        ],
      );
      expectNoOverflow(t);
    });
  });

  group('StudentCounsellingPage', () {
    StudentCounsellingPage page() => StudentCounsellingPage(
      onLog: () {},
      onPropose: () {},
      onFreeze: () async => null,
      onRecommend: () async => null,
      onOpenSession: (_) {},
    );
    CounselledStudent row(String n) =>
        fixtureStudents().students.firstWhere((s) => s.name == n);

    testWidgets('a flagged student: the flag, then clearing it', (t) async {
      final repo = MockCounsellingRepository();
      when(() => repo.clearFlag(any(), any()))
          .thenAnswer((_) async => res.ok(null));
      await pumpRead<SessionList>(
        t,
        page(),
        value: fixtureSessions('sessions_student'),
        extra: [
          BlocProvider<StudentCaseCubit>(
            create: (_) =>
                StudentCaseCubit(repo, student: row('Yahya Memon'), userId: 7),
          ),
        ],
      );
      expect(find.text('Counselling flag'), findsOneWidget);
      expect(find.text('Student ID 2026000079'), findsOneWidget);
      await t.tap(find.text('Clear the flag'));
      await t.pumpAndSettle();
      await t.enterText(find.byType(EditableText).last, 'Better now');
      await t.tap(find.text('Clear the flag').last);
      await t.pumpAndSettle();
      expect(find.text('Flag cleared'), findsOneWidget);
      verify(() => repo.clearFlag(2, 'Better now')).called(1);
      await t.pump(const Duration(seconds: 4)); // the toast
    });

    testWidgets('a frozen student; the history failing; 200% text', (t) async {
      final repo = MockCounsellingRepository();
      await pumpRead<SessionList>(
        t,
        page(),
        failure: const Failure.noConnection(),
        extra: [
          BlocProvider<StudentCaseCubit>(
            create: (_) =>
                StudentCaseCubit(repo, student: row('Dua Baig'), userId: 7),
          ),
        ],
      );
      expect(find.text('Portal frozen'), findsOneWidget);
      expect(find.text("Couldn't load the sessions"), findsOneWidget);
      await pumpRead<SessionList>(
        t,
        page(),
        value: fixtureSessions('sessions_student'),
        textScale: 2,
        extra: [
          BlocProvider<StudentCaseCubit>(
            create: (_) =>
                StudentCaseCubit(repo, student: row('Dua Baig'), userId: 7),
          ),
        ],
      );
      expectNoOverflow(t);
    });
  });

  group('SessionPage', () {
    SessionPage page(CounsellingSession s) => SessionPage(
      summary: s,
      onHold: (_) async => null,
      onCommit: (_) async => null,
      onShare: (_) async => null,
      clock: () => DateTime(2026, 12, 2, 12),
    );

    testWidgets('the two notes apart, a commitment, the share control', (
      t,
    ) async {
      final s = fixtureSession('session_57');
      await pumpRead<CounsellingSession>(
        t,
        page(s),
        value: s,
        extra: [
          BlocProvider<SessionActions>(
            create: (_) => SessionActions(MockCounsellingRepository()),
          ),
        ],
      );
      expect(find.text('Student note'), findsOneWidget);
      expect(find.text('Private note'), findsOneWidget);
      expect(find.text(s.privateNote!), findsOneWidget);
      expect(find.text(s.studentNote), findsOneWidget);
      await t.scrollUntilVisible(find.text('Waiting for the student'), 200);
      expect(find.text('Waiting for the student'), findsOneWidget);
      await t.scrollUntilVisible(find.text('Share the private note'), 200);
      expect(find.text('Share the private note'), findsOneWidget);
    });

    testWidgets('a note not shared with me says so; cancelling refused', (
      t,
    ) async {
      final repo = MockCounsellingRepository();
      when(() => repo.cancel(any(), any())).thenAnswer(
        (_) async => res.fail(
          const Failure.conflict(
            message: 'Only a proposed session can be cancelled.',
          ),
        ),
      );
      final s = fixtureSession('session_60')
          .copyWith(privateHidden: true, privateNote: null);
      await pumpRead<CounsellingSession>(
        t,
        page(s),
        value: s,
        extra: [
          BlocProvider<SessionActions>(create: (_) => SessionActions(repo)),
        ],
      );
      expect(
        find.text('There is a private note; it has not been shared with you.'),
        findsOneWidget,
      );
      await t.scrollUntilVisible(find.text('Cancel the session'), 200);
      await t.tap(find.text('Cancel the session'));
      await t.pumpAndSettle();
      await t.tap(find.text('Cancel the session').last);
      await t.pumpAndSettle();
      expect(
        find.text('Only a proposed session can be cancelled.'),
        findsWidgets,
      );
      await t.pump(const Duration(seconds: 4)); // the toast
    });

    testWidgets('a Wellness session keeps no notes; failure; 200% text', (
      t,
    ) async {
      final s = fixtureSession('session_59');
      await pumpRead<CounsellingSession>(
        t,
        page(s),
        value: s,
        extra: [
          BlocProvider<SessionActions>(
            create: (_) => SessionActions(MockCounsellingRepository()),
          ),
        ],
      );
      expect(find.textContaining('keeps no notes'), findsOneWidget);
      await pumpRead<CounsellingSession>(
        t,
        page(s),
        value: s,
        textScale: 2,
        extra: [
          BlocProvider<SessionActions>(
            create: (_) => SessionActions(MockCounsellingRepository()),
          ),
        ],
      );
      expectNoOverflow(t);
      await pumpRead<CounsellingSession>(
        t,
        page(s),
        failure: const Failure.notFound(),
        extra: [
          BlocProvider<SessionActions>(
            create: (_) => SessionActions(MockCounsellingRepository()),
          ),
        ],
      );
      expect(find.text("Couldn't load the session"), findsOneWidget);
    });
  });

  testWidgets('CounsellingMeLinks opens students and sessions', (t) async {
    var n = 0;
    await pumpPage(
      t,
      CounsellingMeLinks(onStudents: () => n++, onSessions: () => n += 10),
    );
    await t.tap(find.text('Counselling').last);
    await t.tap(find.text('My sessions'));
    expect(n, 11);
  });
}
