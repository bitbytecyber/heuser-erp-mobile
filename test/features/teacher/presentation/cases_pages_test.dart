import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/change_detail_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/change_form_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/change_form_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/changes_list_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_detail_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_form_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_list_page.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../teacher_fixtures.dart';
import 'teacher_fakes.dart';
import 'teacher_harness.dart';
import 'work_fakes.dart';

void main() {
  setUpAll(() => registerFallbackValue(const DisciplineDraft()));
  DisciplineCases list() =>
      DisciplineCases.fromJson(teacherMap('discipline_list'));
  DisciplineCase created() =>
      DisciplineCase.fromJson(teacherMap('discipline_created'));

  group('Discipline', () {
    testWidgets('open first, severity on each row (captured)', (t) async {
      DisciplineCase? opened;
      await pumpRead<DisciplineCases>(
        t,
        DisciplineListPage(onOpen: (r) => opened = r, onNew: () {}),
        value: list(),
      );
      expect(find.text('Open'), findsOneWidget);
      expect(find.text('Resolved'), findsOneWidget);
      expect(find.text('New record'), findsOneWidget);
      await t.tap(find.text('Zainab Bukhari').first);
      expect(opened, isNotNull);
    });

    testWidgets('list failure; 200% text', (t) async {
      await pumpRead<DisciplineCases>(
        t,
        DisciplineListPage(onOpen: (_) {}),
        failure: const Failure.moduleDisabled(code: 'module_disabled'),
      );
      expect(find.text("Couldn't load discipline records"), findsOneWidget);
      await pumpRead<DisciplineCases>(
        t,
        DisciplineListPage(onOpen: (_) {}, onNew: () {}),
        value: list(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });

    testWidgets('a record resolves with what was done', (t) async {
      final repo = MockDisciplineRepository();
      when(() => repo.resolve(any(), any())).thenAnswer(
        (_) async => res.ok(
          created().copyWith(status: 'resolved', actionTaken: 'Spoke to him'),
        ),
      );
      await pumpRead<DisciplineCase>(
        t,
        DisciplineCasePage(summary: created(), canResolve: true),
        value: created(),
        extra: [
          BlocProvider<DisciplineActions>(
            create: (_) => DisciplineActions(repo),
          ),
        ],
      );
      expect(find.text('Staff only', findRichText: true), findsOneWidget);
      await t.tap(find.text('Resolve'));
      await t.pumpAndSettle();
      await t.enterText(find.byType(EditableText), 'Spoke to him');
      await t.tap(find.text('Resolve').last);
      await t.pumpAndSettle();
      verify(() => repo.resolve(created().id, 'Spoke to him')).called(1);
      expect(find.text('Record resolved'), findsOneWidget);
      expect(find.text('Resolve'), findsNothing);
      await t.pump(const Duration(seconds: 4)); // the toast
    });

    testWidgets('record failure; 200% text', (t) async {
      await pumpRead<DisciplineCase>(
        t,
        DisciplineCasePage(summary: created()),
        failure: const Failure.notFound(),
        extra: [
          BlocProvider<DisciplineActions>(
            create: (_) => DisciplineActions(MockDisciplineRepository()),
          ),
        ],
      );
      expect(find.text("Couldn't load discipline records"), findsOneWidget);
      await pumpRead<DisciplineCase>(
        t,
        DisciplineCasePage(summary: created(), canResolve: true),
        value: created(),
        textScale: 2,
        extra: [
          BlocProvider<DisciplineActions>(
            create: (_) => DisciplineActions(MockDisciplineRepository()),
          ),
        ],
      );
      expectNoOverflow(t);
    });

    testWidgets('the form: what is missing, then the server’s refusal', (
      t,
    ) async {
      final repo = MockDisciplineRepository();
      when(() => repo.create(any())).thenAnswer(
        (_) async =>
            res.fail(const Failure.forbidden(message: 'Not your student')),
      );
      final cubit = DisciplineFormCubit(
        repo,
        userId: 1,
        today: DateTime(2026, 12, 2),
      );
      await pumpPage(
        t,
        BlocProvider.value(
          value: cubit,
          child: DisciplineFormPage(clock: () => DateTime(2026, 12, 2)),
        ),
      );
      expect(find.text('Staff only'), findsOneWidget);
      await t.tap(find.text('Report'));
      await t.pumpAndSettle();
      expect(find.text('Choose the student.'), findsOneWidget);
      cubit.edit(
        (d) => d.copyWith(student: 1, studentLabel: 'Ali', description: 'x'),
      );
      await t.pumpAndSettle();
      await t.tap(find.text('Report'));
      await t.pumpAndSettle();
      verify(() => repo.create(any())).called(1);
      await t.pump(const Duration(seconds: 4)); // the toast
    });

    testWidgets('the form at 200% text', (t) async {
      final cubit = DisciplineFormCubit(MockDisciplineRepository(), userId: 1);
      await pumpPage(
        t,
        BlocProvider.value(value: cubit, child: const DisciplineFormPage()),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('Subject changes', () {
    const req = ChangeRequest(
      id: 1,
      student: 2266,
      studentName: 'Ahmed Abbasi',
      category: 'drop',
      categoryLabel: 'Withdraw from a subject',
      what: 'drop Physics',
      stage: 'dean_late',
      stageLabel: 'With the Dean (after the window)',
      late: true,
      submittedAt: '2026-12-02T03:00:00Z',
      reason: 'Struggling',
    );

    testWidgets('list, empty and failure (captured empty)', (t) async {
      ChangeRequest? opened;
      await pumpRead<ChangeList>(
        t,
        ChangesListPage(onOpen: (r) => opened = r, onNew: () {}),
        value: const ChangeList(requests: [req]),
      );
      expect(find.text('With the Dean (after the window)'), findsOneWidget);
      await t.tap(find.text('Ahmed Abbasi'));
      expect(opened!.id, 1);
      await pumpRead<ChangeList>(
        t,
        ChangesListPage(onOpen: (_) {}, onNew: () {}),
        value: ChangeList.fromJson(teacherMap('change_requests_empty')),
      );
      expect(find.text("You haven't raised a request yet."), findsOneWidget);
      await pumpRead<ChangeList>(
        t,
        ChangesListPage(onOpen: (_) {}, onNew: () {}),
        failure: const Failure.forbidden(),
      );
      expect(find.text("Couldn't load your requests"), findsOneWidget);
    });

    testWidgets('detail, read only; 200% text', (t) async {
      await pumpRead<ChangeRequest>(
        t,
        const ChangeDetailPage(summary: req),
        value: req,
      );
      expect(find.text('Struggling'), findsOneWidget);
      expect(find.text('Appeal'), findsNothing);
      await pumpRead<ChangeRequest>(
        t,
        const ChangeDetailPage(summary: req),
        value: req,
        textScale: 2,
      );
      expectNoOverflow(t);
      await pumpRead<ChangeRequest>(
        t,
        const ChangeDetailPage(summary: req),
        failure: const Failure.server(),
      );
      expect(find.text("Couldn't load your requests"), findsOneWidget);
    });

    testWidgets('the form: the options for the student picked (captured)', (
      t,
    ) async {
      final repo = MockChangesRepository();
      final cubit = RaiseChangeCubit(repo, MockStudentsRepository(), userId: 1);
      final options = LookupCubit<int, RaiseOptions>(
        (_) async =>
            res.ok(RaiseOptions.fromJson(teacherMap('change_options'))),
      );
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: cubit),
            BlocProvider.value(value: options),
          ],
          child: const RaiseChangePage(),
        ),
      );
      cubit.edit(
        (d) => d.copyWith(student: 2266, studentLabel: 'Ahmed Abbasi'),
      );
      await options.load(2266);
      await t.pumpAndSettle();
      expect(
        find.text(
          'The request window has closed, so the Dean decides this first.',
        ),
        findsOneWidget,
      );
      await t.tap(find.text('Change section'));
      await t.pumpAndSettle();
      cubit.edit((d) => d.copyWith(course: 14));
      await t.pumpAndSettle();
      expect(find.text('Move to'), findsOneWidget);
      await t.tap(find.text('Send to Counselling'));
      await t.pumpAndSettle();
      expect(find.text('Choose the section to move to.'), findsOneWidget);
    });

    testWidgets('the form: a failed check, and 200% text', (t) async {
      final cubit = RaiseChangeCubit(
        MockChangesRepository(),
        MockStudentsRepository(),
        userId: 1,
      );
      final options = LookupCubit<int, RaiseOptions>(
        (_) async => res.fail(const Failure.forbidden()),
      );
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: cubit),
            BlocProvider.value(value: options),
          ],
          child: const RaiseChangePage(),
        ),
        textScale: 2,
      );
      await options.load(1);
      await t.pumpAndSettle();
      expect(
        find.textContaining("Couldn't check this student"),
        findsOneWidget,
      );
      expectNoOverflow(t);
    });
  });
}
