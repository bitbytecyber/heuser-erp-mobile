import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/grade_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/homework_form_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/homework_form_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/homework_list_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/teacher_homework_detail_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../teacher_fixtures.dart';
import 'teacher_fakes.dart';
import 'teacher_harness.dart';

class _Files extends Mock implements FilePickService;

void main() {
  setUpAll(registerTeacherFallbacks);

  group('Homework list', () {
    testWidgets('waiting to be marked first (captured)', (t) async {
      TeacherHomework? opened;
      await pumpRead<HomeworkBoard>(
        t,
        HomeworkListPage(
          onOpen: (h) => opened = h,
          onSet: () {},
          onQuestions: () {},
        ),
        value: fixtureBoard(),
      );
      expect(find.text('Waiting to be marked'), findsOneWidget);
      expect(find.text('38 to mark'), findsWidgets);
      await t.tap(find.text('38 to mark').first);
      expect(opened!.toMark, 38);
    });

    testWidgets('a failure offers a retry', (t) async {
      await pumpRead<HomeworkBoard>(
        t,
        HomeworkListPage(onOpen: (_) {}, onSet: () {}, onQuestions: () {}),
        failure: const Failure.server(),
      );
      expect(find.text("Couldn't load your homework"), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('200% text: actions stack, nothing overflows', (t) async {
      await pumpRead<HomeworkBoard>(
        t,
        HomeworkListPage(onOpen: (_) {}, onSet: () {}, onQuestions: () {}),
        value: fixtureBoard(),
        textScale: 2,
      );
      expect(find.text('Set homework'), findsOneWidget);
      expectNoOverflow(t);
    });
  });

  group('Homework detail', () {
    late MockHomeworkRepository repo;
    setUp(() => repo = MockHomeworkRepository());

    testWidgets('hand-ins grouped; marking one updates it (captured)', (
      t,
    ) async {
      when(
        () => repo.grade(
          any(),
          marks: any(named: 'marks'),
          feedback: any(named: 'feedback'),
        ),
      ).thenAnswer(
        (_) async => res.ok(
          const GradeResult(id: 'x', marksObtained: 18, feedback: 'Neat'),
        ),
      );
      final d = fixtureDetail();
      final first = d.submissions.firstWhere((s) => s.handedIn && !s.isGraded);
      final detail = d.copyWith(
        submissions: [
          for (final s in d.submissions)
            if (s.id == first.id) s.copyWith(id: 'x') else s,
        ],
      );
      await pumpRead<HomeworkDetail>(
        t,
        TeacherHomeworkDetailPage(newGrade: () => GradeCubit(repo)),
        value: detail,
      );
      expect(find.text('To mark · 28'), findsOneWidget);
      await t.tap(find.text(first.name).first);
      await t.pumpAndSettle();
      expect(find.text("Mark ${first.name}'s work"), findsOneWidget);
      await t.tap(find.text('Save mark'));
      await t.pumpAndSettle();
      expect(find.text('Enter the marks'), findsOneWidget);
      await t.enterText(find.byType(EditableText).first, '18');
      await t.tap(find.text('Save mark'));
      await t.pumpAndSettle();
      verify(() => repo.grade('x', marks: 18, feedback: '')).called(1);
      // The sheet closed with the mark, toasted.
      expect(find.text('Marked'), findsOneWidget);
      expect(find.text("Mark ${first.name}'s work"), findsNothing);
      await t.pump(const Duration(seconds: 5));
    });

    testWidgets('a failure', (t) async {
      await pumpRead<HomeworkDetail>(
        t,
        TeacherHomeworkDetailPage(newGrade: () => GradeCubit(repo)),
        failure: const Failure.notFound(),
      );
      expect(find.text("Couldn't load this homework"), findsOneWidget);
    });

    testWidgets('200% text', (t) async {
      await pumpRead<HomeworkDetail>(
        t,
        TeacherHomeworkDetailPage(newGrade: () => GradeCubit(repo)),
        value: fixtureDetail(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('Set homework', () {
    late MockHomeworkRepository repo;
    setUp(() => repo = MockHomeworkRepository());

    Future<HomeworkFormCubit> pump(WidgetTester t, {double scale = 1}) async {
      final cubit = HomeworkFormCubit(repo, _Files(), group: 398);
      final board = fixtureBoard();
      await pumpPage(
        t,
        BlocProvider.value(
          value: cubit,
          child: HomeworkFormPage(
            groups: board.groups,
            types: board.types,
            clock: () => DateTime(2026, 12, 2),
          ),
        ),
        textScale: scale,
      );
      return cubit;
    }

    testWidgets('checks the title, then sets it', (t) async {
      when(() => repo.create(any()))
          .thenAnswer((_) async => res.ok(fixtureBoard().homework.first));
      final cubit = await pump(t);
      await t.tap(find.text('Set homework').last);
      await t.pumpAndSettle();
      expect(find.text('Give the homework a title'), findsOneWidget);
      cubit.edit((s) => s.copyWith(title: 'Worksheet 4'));
      await t.tap(find.text('Set homework').last);
      await t.pumpAndSettle();
      verify(() => repo.create(any())).called(1);
      await t.pump(const Duration(seconds: 5));
    });

    testWidgets('a failure shows the reason', (t) async {
      when(() => repo.create(any())).thenAnswer(
        (_) async => res.fail(
          const Failure.validation(
            code: 'TITLE_REQUIRED',
            message: 'Give it a title.',
          ),
        ),
      );
      final cubit = await pump(t);
      cubit.edit((s) => s.copyWith(title: 'x'));
      await t.tap(find.text('Set homework').last);
      await t.pumpAndSettle();
      expect(find.text('Give it a title.'), findsWidgets);
      await t.pump(const Duration(seconds: 5));
    });

    testWidgets('200% text', (t) async {
      await pump(t, scale: 2);
      expectNoOverflow(t);
    });
  });
}
