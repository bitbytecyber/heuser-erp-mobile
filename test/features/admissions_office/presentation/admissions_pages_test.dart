import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/admissions_office_page.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/applications_cubit.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/applications_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../admissions_fixtures.dart';

void main() {
  final sessions = [
    for (final e in admissionsJson('sessions')! as List)
      OfficeSession.fromJson(e as Map<String, dynamic>),
  ].where((s) => s.at?.startsWith('2026-12-03') ?? false).toList();
  final approvals = AdmissionsApprovals.fromJson(admissionsMap('approvals'));
  late MockAdmissionsRepository repo;
  setUp(() => repo = MockAdmissionsRepository());

  void tall(WidgetTester t) {
    t.view
      ..physicalSize = const Size(1206, 6000)
      ..devicePixelRatio = 3;
    addTearDown(t.view.reset);
  }

  group('the office', () {
    testWidgets('decisions waiting, then today in time order; rows open', (
      t,
    ) async {
      tall(t);
      final opened = <(int, String?)>[];
      await pumpRead<AdmissionsDay>(
        t,
        AdmissionsOfficePage(
          onApplication: (id, name, reason) async {
            opened.add((id, reason));
            return false;
          },
          onAll: () {},
        ),
        value: (sessions: sessions, approvals: approvals),
      );
      expect(find.text('Waiting for your decision'), findsOneWidget);
      expect(find.text('S4B-TEST-2 · Rejection proposed'), findsOneWidget);
      expect(find.text('Today · ${sessions.length} sessions'), findsOneWidget);
      expect(find.text('No interviewer'), findsWidgets);
      expect(find.text('With Asma Abbas'), findsOneWidget);
      await t.tap(find.text('Test Proposed'));
      await t.pumpAndSettle();
      expect(opened.single.$1, 110);
      expect(opened.single.$2, startsWith('Test only'));
    });

    testWidgets('a quiet day; a failure; 200% text', (t) async {
      await pumpRead<AdmissionsDay>(
        t,
        AdmissionsOfficePage(
          onApplication: (_, _, _) async => null,
          onAll: () {},
        ),
        value: (sessions: const <OfficeSession>[], approvals: null),
      );
      expect(find.text('No interviews or trials today.'), findsOneWidget);
      expect(find.text('Waiting for your decision'), findsNothing);
      await pumpRead<AdmissionsDay>(
        t,
        AdmissionsOfficePage(
          onApplication: (_, _, _) async => null,
          onAll: () {},
        ),
        failure: const Failure.moduleDisabled(
          code: 'module_disabled',
          module: 'admissions',
        ),
      );
      expect(find.text("Couldn't load the admissions office"), findsOneWidget);
      await pumpRead<AdmissionsDay>(
        t,
        AdmissionsOfficePage(
          onApplication: (_, _, _) async => null,
          onAll: () {},
        ),
        value: (
          sessions: sessions,
          approvals: approvals.copyWith(
            offers: const [
              WaitingOffer(
                id: 1,
                application: 9,
                candidate: 'Sara',
                reference: 'HEU-1',
                held: true,
              ),
            ],
          ),
        ),
        textScale: 2,
        dark: true,
      );
      expect(find.text('On hold'), findsOneWidget);
      expectNoOverflow(t);
    });
  });

  group('the applications', () {
    Future<void> pumpList(
      WidgetTester t, {
      double textScale = 1,
      bool dark = false,
      List<int>? opened,
    }) async {
      final c = ApplicationsCubit(repo);
      await pumpPage(
        t,
        BlocProvider.value(
          value: c,
          child: OfficeApplicationsPage(onOpen: (r) => opened?.add(r.id)),
        ),
        textScale: textScale,
        dark: dark,
      );
      await c.start();
      await t.pumpAndSettle();
    }

    testWidgets('search and status; a row opens', (t) async {
      when(() => repo.fetchApplications()).thenAnswer(
        (_) async => ok(ApplicationRowsPage.fromJson(admissionsMap('list'))),
      );
      when(() => repo.fetchApplications(query: 'S4B')).thenAnswer(
        (_) async => ok(ApplicationRowsPage.fromJson(admissionsMap('list_q'))),
      );
      final opened = <int>[];
      await pumpList(t, opened: opened);
      expect(find.text('46 applications'), findsOneWidget);
      await t.enterText(find.byType(EditableText), 'S4B');
      await t.pump(const Duration(milliseconds: 400));
      await t.pumpAndSettle();
      expect(find.text('2 applications'), findsOneWidget);
      await t.tap(find.text('Test Proposed'));
      expect(opened, [110]);
    });

    testWidgets('nothing found; a failure; 200% text', (t) async {
      when(() => repo.fetchApplications())
          .thenAnswer((_) async => ok(const ApplicationRowsPage()));
      await pumpList(t);
      expect(find.text('No applications found'), findsOneWidget);
      when(() => repo.fetchApplications())
          .thenAnswer((_) async => fail(const Failure.forbidden()));
      await pumpList(t);
      expect(find.text("Couldn't load applications"), findsOneWidget);
      when(() => repo.fetchApplications()).thenAnswer(
        (_) async => ok(ApplicationRowsPage.fromJson(admissionsMap('list'))),
      );
      await pumpList(t, textScale: 2, dark: true);
      expectNoOverflow(t);
    });
  });
}
