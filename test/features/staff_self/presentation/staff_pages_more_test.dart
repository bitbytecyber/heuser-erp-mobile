import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/staff_self/staff_self.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../staff_fixtures.dart';
import 'staff_fakes.dart';

void main() {
  setUpAll(registerStaffFallbacks);

  group('MyAttendancePage', () {
    Future<void> pump(
      WidgetTester t,
      MockStaffHrRepository repo, {
      double scale = 1,
    }) async {
      final c = GateMonthCubit(repo, userId: 7, today: DateTime(2026, 12, 2));
      await pumpPage(
        t,
        BlocProvider<GateMonthCubit>.value(
          value: c,
          child: const MyAttendancePage(),
        ),
        textScale: scale,
      );
      await c.start();
      await t.pumpAndSettle();
    }

    testWidgets('this month, then November day by day', (t) async {
      final repo = MockStaffHrRepository();
      when(() => repo.cachedHr(userId: 7, month: any(named: 'month')))
          .thenAnswer((_) async => null);
      when(() => repo.fetchHr(userId: 7))
          .thenAnswer((_) async => res.ok(fixtureHr()));
      when(() => repo.fetchHr(userId: 7, month: '2026-11'))
          .thenAnswer((_) async => res.ok(fixtureHr(november: true)));
      await pump(t, repo);
      expect(find.text('December 2026'), findsOneWidget);
      expect(find.text('No check-out'), findsOneWidget);
      expect(find.textContaining('Scan out at the gate'), findsOneWidget);
      await t.tap(find.bySemanticsLabel('Earlier month'));
      await t.pumpAndSettle();
      expect(find.text('November 2026'), findsOneWidget);
      expect(find.text('19'), findsOneWidget);
      expect(find.text('On leave'), findsOneWidget);
    });

    testWidgets('failure with a retry; 200% text', (t) async {
      final repo = MockStaffHrRepository();
      when(() => repo.cachedHr(userId: 7, month: any(named: 'month')))
          .thenAnswer((_) async => null);
      when(() => repo.fetchHr(userId: 7))
          .thenAnswer((_) async => res.fail(const Failure.noConnection()));
      await pump(t, repo);
      expect(find.text("Couldn't load your attendance"), findsOneWidget);
      when(() => repo.fetchHr(userId: 7))
          .thenAnswer((_) async => res.ok(fixtureHr(november: true)));
      await pump(t, repo, scale: 2);
      expectNoOverflow(t);
    });
  });

  group('StaffCardPage', () {
    StaffCardBundle bundle() => StaffCardBundle(
      card: StaffCard.fromJson(staffMap('id_card')),
      barcodeSvg: '<svg/>',
    );

    testWidgets('the card face with the designation and department', (t) async {
      await pumpRead<StaffCardBundle>(
        t,
        const StaffCardPage(campus: 'Heuser College'),
        value: bundle().copyWith(barcodeSvg: null),
      );
      expect(find.text('Sadia Rehman'), findsOneWidget);
      expect(find.text('Counsellor'), findsOneWidget);
      expect(find.text('Student Affairs & Discipline'), findsOneWidget);
      expect(find.textContaining('No barcode yet'), findsOneWidget);
    });

    testWidgets('failure; 200% text', (t) async {
      await pumpRead<StaffCardBundle>(
        t,
        const StaffCardPage(campus: 'Heuser College'),
        failure: const Failure.notFound(),
      );
      expect(find.text("Couldn't load your card"), findsOneWidget);
      await pumpRead<StaffCardBundle>(
        t,
        const StaffCardPage(campus: 'Heuser College'),
        value: bundle().copyWith(barcodeSvg: null),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('HrNoticesPage', () {
    testWidgets('the meeting coming up and a notice opened (captured)', (
      t,
    ) async {
      await pumpRead<MyHr>(t, const HrNoticesPage(), value: fixtureHr());
      expect(find.text('Annual appraisal'), findsOneWidget);
      expect(
        find.text('Bring your goals sheet for this term.'),
        findsOneWidget,
      );
      await t.tap(find.text('Missing checkouts in November'));
      await t.pumpAndSettle();
      expect(
        find.textContaining('did not scan out on 26 November'),
        findsOneWidget,
      );
    });

    testWidgets('failure; 200% text', (t) async {
      await pumpRead<MyHr>(
        t,
        const HrNoticesPage(),
        failure: const Failure.noConnection(),
      );
      expect(find.text("Couldn't load your HR notices"), findsOneWidget);
      await pumpRead<MyHr>(
        t,
        const HrNoticesPage(),
        value: fixtureHr(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('Complaints', () {
    ComplaintList list() => ComplaintList.fromJson(staffMap('complaints'));

    testWidgets('open ones first; filing for HR; the record', (t) async {
      var filed = 0;
      StaffComplaint? opened;
      await pumpRead<ComplaintList>(
        t,
        ComplaintsPage(onOpen: (c) => opened = c, onFile: () => filed++),
        value: list(),
      );
      expect(find.text('Academics Officer'), findsOneWidget);
      expect(find.text('From Academic Manager · Other'), findsOneWidget);
      await t.tap(find.text('File a complaint'));
      await t.tap(find.text('Academics Officer'));
      expect((filed, opened!.id), (1, 1));
      await pumpRead<StaffComplaint>(
        t,
        ComplaintPage(summary: fixtureComplaint()),
        value: fixtureComplaint(),
      );
      expect(find.text('Filed.'), findsOneWidget);
      expect(find.textContaining('done on the HR portal'), findsOneWidget);
    });

    testWidgets('failures; 200% text', (t) async {
      await pumpRead<ComplaintList>(
        t,
        ComplaintsPage(onOpen: (_) {}, onFile: () {}),
        failure: const Failure.forbidden(),
      );
      expect(find.text("Couldn't load the complaints"), findsOneWidget);
      await pumpRead<StaffComplaint>(
        t,
        ComplaintPage(summary: fixtureComplaint()),
        failure: const Failure.notFound(),
      );
      expect(find.text("Couldn't load the complaints"), findsOneWidget);
      await pumpRead<ComplaintList>(
        t,
        ComplaintsPage(onOpen: (_) {}, onFile: () {}),
        value: list(),
        textScale: 2,
      );
      expectNoOverflow(t);
      await pumpRead<StaffComplaint>(
        t,
        ComplaintPage(summary: fixtureComplaint()),
        value: fixtureComplaint(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });

    Future<ReadCubit<ComplaintOptions>> options() async {
      final o = ReadCubit<ComplaintOptions>(
        cached: () async => null,
        fetch: () async =>
            res.ok(ComplaintOptions.fromJson(staffMap('hr_options'))),
      );
      await o.start();
      return o;
    }

    testWidgets('filing: who made it, who it is about, what happened', (
      t,
    ) async {
      final repo = MockComplaintsRepository();
      when(() => repo.file(any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.ok(fixtureComplaint()));
      final o = await options();
      final c = ComplaintFormCubit(
        repo,
        userId: 7,
        clock: () => DateTime(2026, 12, 2),
      );
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: o),
            BlocProvider<ComplaintFormCubit>.value(value: c),
          ],
          child: ComplaintFormPage(clock: () => DateTime(2026, 12, 2)),
        ),
      );
      await t.tap(find.text('File a complaint').last);
      await t.pumpAndSettle();
      expect(find.text('Pick who is making the complaint.'), findsOneWidget);
      c.edit(
        (d) => d.copyWith(
          complainant: 132,
          complainantName: 'Academic Manager',
          subjects: {141: 'Academics Officer'},
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('Academics Officer'), findsOneWidget);
      await t.enterText(
        find.byType(EditableText).last,
        'Shouted in the staff room',
      );
      await t.tap(find.text('File a complaint').last);
      await t.pumpAndSettle();
      verify(() => repo.file(any(), userId: 7)).called(1);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('filing form at 200% text', (t) async {
      final o = await options();
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: o),
            BlocProvider<ComplaintFormCubit>(
              create: (_) =>
                  ComplaintFormCubit(MockComplaintsRepository(), userId: 7),
            ),
          ],
          child: const ComplaintFormPage(),
        ),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  testWidgets('StaffMeLinks: only the rows given; none, no section', (t) async {
    var n = 0;
    await pumpPage(t, StaffMeLinks(onLeave: () => n++, onCard: () => n += 10));
    expect(find.text('MY WORK'), findsOneWidget);
    expect(find.text('My payslips'), findsNothing);
    await t.tap(find.text('My leave'));
    await t.tap(find.text('My staff card'));
    expect(n, 11);
    await pumpPage(t, const StaffMeLinks());
    expect(find.text('My leave'), findsNothing);
  });
}
