import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/quiz_options.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/marks_list_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/quiz_form_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_page.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';

import '../../../helpers/pump_page.dart';
import '../teacher_fixtures.dart';
import 'teacher_harness.dart';
import 'work_fakes.dart';

void main() {
  MySittings sittings() =>
      MySittings.fromServer(teacherJson('my_assessments')! as List);

  group('Marks list', () {
    testWidgets('returned first, then to enter, ready, and sent (captured)', (
      t,
    ) async {
      MySitting? opened;
      await pumpRead<MySittings>(
        t,
        MarksListPage(onOpen: (s) => opened = s, onDeclare: () {}),
        value: sittings(),
      );
      expect(find.text('Returned for correction'), findsOneWidget);
      expect(find.text('Marks to enter'), findsOneWidget);
      expect(find.text('Declare a quiz'), findsOneWidget);
      expect(find.text('Returned'), findsOneWidget);
      await t.tap(find.text('A2 Physics — November test'));
      expect(opened!.id, 35);
    });

    testWidgets('a failure offers a retry; no declaring without the right', (
      t,
    ) async {
      await pumpRead<MySittings>(
        t,
        MarksListPage(onOpen: (_) {}),
        failure: const Failure.server(),
      );
      expect(find.text("Couldn't load your assessments"), findsOneWidget);
      expect(find.text('Declare a quiz'), findsNothing);
    });

    testWidgets('200% text, dark: nothing overflows', (t) async {
      await pumpRead<MySittings>(
        t,
        MarksListPage(onOpen: (_) {}, onDeclare: () {}),
        value: sittings(),
        textScale: 2,
        dark: true,
      );
      expectNoOverflow(t);
    });
  });

  group('Marks sheet', () {
    Future<SittingBloc> pump(
      WidgetTester t,
      FakeMarksRepository repo, {
      double scale = 1,
      bool dark = false,
    }) async {
      final bloc = SittingBloc(repo, sitting: 35, userId: 1)
        ..add(const SittingEvent.started());
      await pumpPage(
        t,
        BlocProvider.value(value: bloc, child: const SittingPage()),
        textScale: scale,
        dark: dark,
      );
      await t.pumpAndSettle();
      return bloc;
    }

    testWidgets('tap a student, type on the pad, Next (captured sitting)', (
      t,
    ) async {
      final sitting = SittingDetail.fromJson(teacherMap('sitting'));
      final repo = FakeMarksRepository(sitting: sitting);
      await pump(t, repo);
      expect(find.text('0'), findsWidgets);
      expect(find.text('of 71 marked'), findsOneWidget);
      expect(find.text('Nothing new to send'), findsOneWidget);
      await t.tap(find.text('Ahmed Abbasi'));
      await t.pumpAndSettle();
      expect(find.text('Marks for Ahmed Abbasi'), findsOneWidget);
      await t.tap(find.bySemanticsLabel('4'));
      await t.tap(find.bySemanticsLabel('5'));
      await t.tap(find.bySemanticsLabel('5')); // 455: refused
      await t.pumpAndSettle();
      expect(find.text('45'), findsWidgets);
      expect(find.text('The most is 50.'), findsOneWidget);
      await t.tap(find.text('Next'));
      await t.pumpAndSettle();
      expect(find.text('Marks for Ahmed Memon'), findsOneWidget);
      await t.tap(find.text('Absent'));
      await t.pumpAndSettle();
      expect(find.text('counts as zero'), findsOneWidget);
      await t.tap(find.text('Done'));
      await t.pumpAndSettle();
      expect(find.text('Send 2 marks'), findsOneWidget);
      await t.tap(find.text('Send 2 marks'));
      await t.pumpAndSettle();
      expect(repo.sent.single.rows.length, 2);
      expect(find.text('Nothing new to send'), findsOneWidget);
    });

    testWidgets('a sheet with the HoA is read only and says so', (t) async {
      final base = SittingDetail.fromJson(teacherMap('sitting'));
      final shut = base.copyWith(
        sections: [
          for (final g in base.sections)
            g.copyWith(
              sheet: g.mine ? const MarkSheetRow(status: 'submitted') : null,
            ),
        ],
      );
      await pump(t, FakeMarksRepository(sitting: shut));
      expect(
        find.text(
          "A2 PHY's marks are with the Head of Academics. They can be changed if it is returned.",
        ),
        findsNothing,
      );
      expect(find.textContaining('with the Head of Academics'), findsOneWidget);
      expect(find.text('Nothing new to send'), findsNothing);
    });

    testWidgets('nothing cached and no connection: a retry', (t) async {
      await pump(t, FakeMarksRepository());
      expect(find.text("Couldn't load this assessment"), findsOneWidget);
    });

    testWidgets('200% text, dark, with the pad: nothing overflows', (t) async {
      final sitting = SittingDetail.fromJson(teacherMap('sitting'));
      final bloc = await pump(
        t,
        FakeMarksRepository(sitting: sitting),
        scale: 2,
        dark: true,
      );
      bloc.add(SittingEvent.picked(sitting.candidates.first.student));
      await t.pumpAndSettle();
      expect(find.text('Next'), findsOneWidget);
      expectNoOverflow(t);
    });
  });

  group('Declare a quiz', () {
    final options = QuizOptions.fromJson(teacherMap('assess_options'));

    Future<DraftFormCubit<QuizDraft, int>> pump(
      WidgetTester t, {
      double scale = 1,
      res.Result<int>? answer,
    }) async {
      final cubit = DraftFormCubit<QuizDraft, int>(
        initial: const QuizDraft(),
        isValid: (d) => d.problems(DateTime(2026, 12, 2)).isEmpty,
        send: (_) async => answer ?? res.ok(1),
      );
      await pumpPage(
        t,
        BlocProvider.value(
          value: cubit,
          child: QuizFormPage(
            options: options,
            clock: () => DateTime(2026, 12, 2),
          ),
        ),
        textScale: scale,
      );
      return cubit;
    }

    testWidgets('an empty form says what is missing', (t) async {
      await pump(t);
      await t.tap(find.text('Declare quiz'));
      await t.pumpAndSettle();
      expect(find.text('Choose the subject.'), findsOneWidget);
      expect(find.text('Choose the cycle.'), findsOneWidget);
      expect(find.text('Give the total marks.'), findsOneWidget);
    });

    testWidgets('a refusal is shown under the fields', (t) async {
      final c = await pump(
        t,
        answer: res.fail(
          const Failure.validation(
            code: 'too_late',
            message: 'A quiz has to be declared before the day it is held.',
          ),
        ),
      );
      c.edit(
        (d) => d.copyWith(
          course: 14,
          groups: {319},
          cycle: 4,
          date: DateTime(2026, 12, 3),
          maxMarks: '10',
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('A2 PHY – Abdul Ghani Noor'), findsOneWidget);
      await t.tap(find.text('Declare quiz'));
      await t.pumpAndSettle();
      expect(
        find.text('A quiz has to be declared before the day it is held.'),
        findsWidgets,
      );
      await t.pump(const Duration(seconds: 4)); // the toast
    });

    testWidgets('while the options load, it says so', (t) async {
      final cubit = DraftFormCubit<QuizDraft, int>(
        initial: const QuizDraft(),
        isValid: (_) => false,
        send: (_) async => res.ok(1),
      );
      await pumpPage(
        t,
        BlocProvider.value(
          value: cubit,
          child: const QuizFormPage(options: null),
        ),
      );
      expect(find.text('Loading…'), findsOneWidget);
      expect(
        find.text("Quizzes aren't set up for this college yet."),
        findsNothing,
      );
    });

    testWidgets('200% text: nothing overflows', (t) async {
      await pump(t, scale: 2);
      expectNoOverflow(t);
    });
  });
}
