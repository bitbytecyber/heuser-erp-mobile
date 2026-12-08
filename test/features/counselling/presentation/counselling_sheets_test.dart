import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/share_sheet_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/freeze_form_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/recommend_form_page.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../counselling_fixtures.dart';
import 'counselling_fakes.dart';

void main() {
  setUpAll(registerCounsellingFallbacks);
  late MockCounsellingRepository repo;
  setUp(() => repo = MockCounsellingRepository());
  DateTime clock() => DateTime(2026, 12, 2, 10);
  final logged = fixtureSession('session_logged');

  Future<void> form(
    WidgetTester t,
    Widget page,
    BlocProvider<dynamic> p, {
    double scale = 1,
  }) => pumpPage(
    t,
    MultiBlocProvider(providers: [p], child: page),
    textScale: scale,
  );

  group('FreezeFormPage', () {
    testWidgets('says what the student sees, asks once more, then freezes', (
      t,
    ) async {
      when(() => repo.freeze(any(), any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.ok(3));
      await form(
        t,
        FreezeFormPage(name: 'Ahmed Abbasi', clock: clock),
        BlocProvider<FreezeFormCubit>(
          create: (_) =>
              FreezeFormCubit(repo, student: 2266, userId: 7, clock: clock),
        ),
      );
      expect(find.text('What Ahmed Abbasi will see'), findsOneWidget);
      expect(find.textContaining('Please see your counsellor'), findsOneWidget);
      await t.enterText(find.byType(EditableText).first, 'Calls ignored');
      await t.tap(find.text('Freeze the portal').last);
      await t.pumpAndSettle();
      expect(find.text("Freeze Ahmed Abbasi's portal?"), findsOneWidget);
      verifyNever(
        () => repo.freeze(any(), any(), userId: any(named: 'userId')),
      );
      await t.tap(find.text('Freeze the portal').last);
      await t.pumpAndSettle();
      verify(() => repo.freeze(2266, any(), userId: 7)).called(1);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('cancelled at the question: nothing sent; refused; 200% text', (
      t,
    ) async {
      when(() => repo.freeze(any(), any(), userId: any(named: 'userId')))
          .thenAnswer(
            (_) async => res.fail(
              const Failure.conflict(
                message: "This student's portal is already frozen.",
              ),
            ),
          );
      await form(
        t,
        FreezeFormPage(name: 'Dua Baig', clock: clock),
        BlocProvider<FreezeFormCubit>(
          create: (_) =>
              FreezeFormCubit(repo, student: 1498, userId: 7, clock: clock),
        ),
      );
      await t.enterText(find.byType(EditableText).first, 'Again');
      await t.tap(find.text('Freeze the portal').last);
      await t.pumpAndSettle();
      await t.tap(find.text('Cancel'));
      await t.pumpAndSettle();
      verifyNever(
        () => repo.freeze(any(), any(), userId: any(named: 'userId')),
      );
      await t.tap(find.text('Freeze the portal').last);
      await t.pumpAndSettle();
      await t.tap(find.text('Freeze the portal').last);
      await t.pumpAndSettle();
      expect(
        find.text("This student's portal is already frozen."),
        findsWidgets,
      );
      await t.pump(const Duration(seconds: 4));
      await form(
        t,
        FreezeFormPage(name: 'Dua Baig', clock: clock),
        BlocProvider<FreezeFormCubit>(
          create: (_) => FreezeFormCubit(repo, student: 1, userId: 7),
        ),
        scale: 2,
      );
      expectNoOverflow(t);
    });
  });

  testWidgets('RecommendFormPage: suspension with a reason; 200% text', (
    t,
  ) async {
    when(() => repo.recommend(any(), any(), userId: any(named: 'userId')))
        .thenAnswer((_) async => res.ok(fixtureRecs().recommendations.single));
    await form(
      t,
      const RecommendFormPage(name: 'Anaya Kazmi'),
      BlocProvider<RecommendFormCubit>(
        create: (_) => RecommendFormCubit(repo, student: 1496, userId: 7),
      ),
    );
    await t.tap(find.text('Send the recommendation'));
    await t.pumpAndSettle();
    expect(
      find.text('Write the reason for the recommendation.'),
      findsOneWidget,
    );
    await t.tap(find.text('Suspension'));
    await t.enterText(find.byType(EditableText).first, 'No change');
    await t.tap(find.text('Send the recommendation'));
    await t.pumpAndSettle();
    verify(
      () => repo.recommend(
        1496,
        any(that: predicate((d) => d.toString().contains('suspension'))),
        userId: 7,
      ),
    ).called(1);
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('RecommendFormPage at 200% text', (t) async {
    await form(
      t,
      const RecommendFormPage(name: 'Anaya Kazmi'),
      BlocProvider<RecommendFormCubit>(
        create: (_) => RecommendFormCubit(repo, student: 1, userId: 7),
      ),
      scale: 2,
    );
    expectNoOverflow(t);
  });

  testWidgets('ShareSheetPage: pick a department and send', (t) async {
    when(
      () => repo.share(
        any(),
        departments: any(named: 'departments'),
        users: any(named: 'users'),
      ),
    ).thenAnswer((_) async => res.ok(logged));
    final options = ShareOptions.fromJson(counsellingMap('share_options'));
    ShareFormCubit cubit() => ShareFormCubit(
      initial: (departments: const <int>{}, users: const <int>{}, query: ''),
      isValid: (d) => d.departments.isNotEmpty || d.users.isNotEmpty,
      send: (d) => repo.share(
        65,
        departments: d.departments.toList(),
        users: d.users.toList(),
      ),
    );
    Widget page(ReadCubit<ShareOptions> o) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: o),
        BlocProvider<ShareFormCubit>(create: (_) => cubit()),
      ],
      child: const ShareSheetPage(),
    );
    final ok = ReadCubit<ShareOptions>(
      cached: () async => null,
      fetch: () async => res.ok(options),
    );
    await ok.start();
    await pumpPage(t, page(ok));
    await t.tap(find.text('Share the private note').last);
    await t.pumpAndSettle();
    expect(
      find.text('Pick a department or a member of staff.'),
      findsOneWidget,
    );
    await t.tap(find.text(options.departments.first.name));
    await t.tap(find.text('Share the private note').last);
    await t.pumpAndSettle();
    verify(
      () => repo.share(
        65,
        departments: [options.departments.first.id],
        users: [],
      ),
    ).called(1);
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('ShareSheetPage: the options failing; 200% text', (t) async {
    ShareFormCubit cubit() => ShareFormCubit(
      initial: (departments: const <int>{}, users: const <int>{}, query: ''),
      isValid: (d) => true,
      send: (d) => repo.share(65),
    );
    Widget page(ReadCubit<ShareOptions> o) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: o),
        BlocProvider<ShareFormCubit>(create: (_) => cubit()),
      ],
      child: const ShareSheetPage(),
    );
    final bad = ReadCubit<ShareOptions>(
      cached: () async => null,
      fetch: () async => res.fail(const Failure.noConnection()),
    );
    await bad.start();
    await pumpPage(t, page(bad), textScale: 2);
    expect(find.textContaining('connection'), findsWidgets);
    expectNoOverflow(t);
  });
}
