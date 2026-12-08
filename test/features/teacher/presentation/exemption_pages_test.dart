import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_detail_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_form_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemptions_list_page.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../teacher_fixtures.dart';
import 'teacher_harness.dart';
import 'work_fakes.dart';

void main() {
  ExemptionList exemptions() =>
      ExemptionList.fromJson(teacherMap('exemption_list'));

  group('Exemptions', () {
    testWidgets('today and coming (captured); opens one', (t) async {
      Exemption? opened;
      await pumpRead<ExemptionList>(
        t,
        ExemptionsListPage(onOpen: (e) => opened = e, onNew: () {}),
        value: exemptions(),
      );
      expect(find.text('Mobile 2A test: debate trials'), findsOneWidget);
      expect(find.text('Pull students out'), findsOneWidget);
      await t.tap(find.text('Mobile 2A test: debate trials'));
      expect(opened!.id, 5);
    });

    testWidgets('no issuing without the right; a failure; 200% text', (
      t,
    ) async {
      await pumpRead<ExemptionList>(
        t,
        ExemptionsListPage(onOpen: (_) {}),
        value: const ExemptionList(),
      );
      expect(find.text('Pull students out'), findsNothing);
      expect(find.text('No exemptions yet.'), findsOneWidget);
      await pumpRead<ExemptionList>(
        t,
        ExemptionsListPage(onOpen: (_) {}),
        failure: const Failure.forbidden(),
      );
      expect(find.text("Couldn't load exemptions"), findsOneWidget);
      await pumpRead<ExemptionList>(
        t,
        ExemptionsListPage(onOpen: (_) {}, onNew: () {}),
        value: exemptions(),
        textScale: 2,
        dark: true,
      );
      expectNoOverflow(t);
    });

    testWidgets('a student came back (captured row)', (t) async {
      final repo = MockExemptionsRepository();
      final e = exemptions().exemptions.single;
      final out = e.students.first;
      when(() => repo.release(e.id, students: [out.student])).thenAnswer(
        (_) async => res.ok(
          e.copyWith(
            students: [
              for (final s in e.students) s.copyWith(releasedAt: '10:00:00'),
            ],
          ),
        ),
      );
      await pumpRead<Exemption>(
        t,
        ExemptionDetailPage(summary: e),
        value: e,
        extra: [
          BlocProvider<ExemptionActions>(create: (_) => ExemptionActions(repo)),
        ],
      );
      expect(find.text('Came back'), findsNWidgets(e.students.length));
      await t.tap(find.text('Came back').first);
      await t.pumpAndSettle();
      verify(() => repo.release(e.id, students: [out.student])).called(1);
      expect(find.text('Came back'), findsNothing);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('a detail failure; 200% text dark', (t) async {
      final e = exemptions().exemptions.single;
      await pumpRead<Exemption>(
        t,
        ExemptionDetailPage(summary: e),
        failure: const Failure.notFound(),
        extra: [
          BlocProvider<ExemptionActions>(
            create: (_) => ExemptionActions(MockExemptionsRepository()),
          ),
        ],
      );
      expect(find.text("Couldn't load exemptions"), findsOneWidget);
      await pumpRead<Exemption>(
        t,
        ExemptionDetailPage(summary: e),
        value: e,
        textScale: 2,
        dark: true,
        extra: [
          BlocProvider<ExemptionActions>(
            create: (_) => ExemptionActions(MockExemptionsRepository()),
          ),
        ],
      );
      expectNoOverflow(t);
    });

    Future<ExemptionFormCubit> pumpForm(
      WidgetTester t,
      ExemptionOptions? o, {
      double scale = 1,
      bool failed = false,
    }) async {
      final repo = MockExemptionsRepository();
      final form = ExemptionFormCubit(
        repo,
        userId: 1,
        now: DateTime(2026, 12, 2, 9),
      );
      final preview = LookupCubit<ExemptionDraft, ExemptPreview>(
        (_) async => res.ok(
          const ExemptPreview(
            classes: 2,
            clashes: [ExemptClash(student: 1, name: 'Ahmed Baig')],
          ),
        ),
      );
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: form),
            BlocProvider.value(value: preview),
          ],
          child: ExemptionFormPage(
            options: o,
            optionsFailed: failed,
            clock: () => DateTime(2026, 12, 2, 9),
          ),
        ),
        textScale: scale,
        dark: scale > 1,
      );
      return form;
    }

    testWidgets(
      'the form: what is missing; the check needs acknowledging (captured options)',
      (t) async {
        final o = ExemptionOptions.fromJson(teacherMap('exemption_options'));
        final form = await pumpForm(t, o);
        await t.tap(find.text('Pull out'));
        await t.pumpAndSettle();
        expect(find.text("Choose what it's for."), findsOneWidget);
        form
          ..edit((d) => d.copyWith(department: 3, category: 19, note: 'Debate'))
          ..addStudent(const ExemptStudent(student: 1, name: 'Ahmed Baig'));
        await t.pumpAndSettle();
        await t.scrollUntilVisible(
          find.text('Check'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('1 student'), findsOneWidget);
        expect(find.text('Ahmed Baig'), findsOneWidget);
        await t.tap(find.text('Check'));
        await t.pumpAndSettle();
        expect(find.text('They miss 2 classes.'), findsOneWidget);
        expect(find.text('Pull them out anyway'), findsOneWidget);
      },
    );

    testWidgets(
      'the form while options load, when they fail, with none; 200% text',
      (t) async {
        await pumpForm(t, null);
        expect(find.text('Loading…'), findsOneWidget);
        await pumpForm(t, null, failed: true);
        expect(find.text("Couldn't load what you can issue"), findsOneWidget);
        await pumpForm(t, const ExemptionOptions());
        expect(
          find.text("You aren't in a department that issues exemptions."),
          findsOneWidget,
        );
        await pumpForm(
          t,
          ExemptionOptions.fromJson(teacherMap('exemption_options')),
          scale: 2,
        );
        expectNoOverflow(t);
      },
    );
  });
}
