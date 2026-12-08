import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/staff_self/staff_self.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../staff_fixtures.dart';
import 'staff_cubits_test.dart' show FakeOpener;
import 'staff_fakes.dart';

void main() {
  setUpAll(registerStaffFallbacks);

  group('StaffLeavePage', () {
    testWidgets('what is left, then a pending request withdrawn', (t) async {
      final repo = MockStaffLeaveRepository();
      when(() => repo.withdraw(any())).thenAnswer(
        (_) async => res.ok(fixtureLeave(withdrawn: true).requests.single),
      );
      var applied = 0;
      await pumpRead<MyLeave>(
        t,
        StaffLeavePage(onApply: () => applied++),
        value: fixtureLeave(),
        extra: [BlocProvider<LeaveActions>(create: (_) => LeaveActions(repo))],
      );
      expect(find.text('Annual Leave'), findsOneWidget);
      expect(find.text('left of 14'), findsOneWidget);
      expect(find.text('Casual Leave · 1 day'), findsOneWidget);
      await t.tap(find.text('Apply for leave'));
      expect(applied, 1);
      await t.tap(find.text('Withdraw'));
      await t.pumpAndSettle();
      await t.tap(find.text('Withdraw').last);
      await t.pumpAndSettle();
      verify(() => repo.withdraw('78ffbcbb-0306-4bb0-96b7-4526c0c7d889'))
          .called(1);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('off the roster; failure; 200% text', (t) async {
      final actions = [
        BlocProvider<LeaveActions>(
          create: (_) => LeaveActions(MockStaffLeaveRepository()),
        ),
      ];
      await pumpRead<MyLeave>(
        t,
        StaffLeavePage(onApply: () {}),
        value: const MyLeave(),
        extra: actions,
      );
      expect(
        find.text("Not on this campus's attendance roster"),
        findsOneWidget,
      );
      await pumpRead<MyLeave>(
        t,
        StaffLeavePage(onApply: () {}),
        failure: const Failure.moduleDisabled(code: 'module_disabled'),
        extra: actions,
      );
      expect(find.text("Couldn't load your leave"), findsOneWidget);
      await pumpRead<MyLeave>(
        t,
        StaffLeavePage(onApply: () {}),
        value: fixtureLeave(),
        textScale: 2,
        extra: actions,
      );
      expectNoOverflow(t);
    });
  });

  group('StaffLeaveFormPage', () {
    testWidgets('the balance of the type picked, a reason, sent', (t) async {
      final repo = MockStaffLeaveRepository();
      when(() => repo.apply(any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.ok(fixtureLeave().requests.single));
      final c =
          StaffLeaveFormCubit(repo, userId: 7, today: DateTime(2026, 12, 2))
            ..edit(
              (d) =>
                  d.copyWith(leaveType: '52518827-9b0a-4c5c-8d97-507ac9fb1fb0'),
            );
      await pumpPage(
        t,
        BlocProvider<StaffLeaveFormCubit>.value(
          value: c,
          child: StaffLeaveFormPage(leave: fixtureLeave()),
        ),
      );
      expect(find.text('10 of 10 days left'), findsOneWidget);
      expect(find.text('This request covers 1 day'), findsOneWidget);
      expect(find.text('Half day'), findsOneWidget);
      await t.tap(find.text('Send the request'));
      await t.pumpAndSettle();
      expect(find.text('Give a reason.'), findsOneWidget);
      await t.enterText(find.byType(EditableText).last, 'Family');
      await t.tap(find.text('Send the request'));
      await t.pumpAndSettle();
      verify(() => repo.apply(any(), userId: 7)).called(1);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('a refusal under the fields', (t) async {
      final repo = MockStaffLeaveRepository();
      when(() => repo.apply(any(), userId: any(named: 'userId'))).thenAnswer(
        (_) async => res.fail(
          const Failure.forbidden(
            message: 'You are not on the attendance roster for this campus.',
          ),
        ),
      );
      final c = StaffLeaveFormCubit(
        repo,
        userId: 7,
        today: DateTime(2026, 12, 2),
      )..edit((d) => d.copyWith(reason: 'r'));
      await pumpPage(
        t,
        BlocProvider<StaffLeaveFormCubit>.value(
          value: c,
          child: StaffLeaveFormPage(leave: fixtureLeave()),
        ),
      );
      await t.tap(find.text('Send the request'));
      await t.pumpAndSettle();
      expect(
        find.text('You are not on the attendance roster for this campus.'),
        findsWidgets,
      );
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('200% text', (t) async {
      final repo = MockStaffLeaveRepository();
      await pumpPage(
        t,
        BlocProvider<StaffLeaveFormCubit>(
          create: (_) => StaffLeaveFormCubit(
            repo,
            userId: 7,
            today: DateTime(2026, 12, 2),
          ),
          child: StaffLeaveFormPage(leave: fixtureLeave()),
        ),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('Payslips', () {
    testWidgets('the latest net pay large, every month with its net', (
      t,
    ) async {
      Payslip? opened;
      await pumpRead<Payslips>(
        t,
        PayslipsPage(onOpen: (p) => opened = p),
        value: fixturePayslips(),
      );
      expect(find.text('Rs 106,419'), findsNWidgets(2));
      expect(find.text('1 unpaid day'), findsOneWidget);
      expect(find.text('Full month'), findsOneWidget);
      await t.tap(find.text('October 2026'));
      expect(opened!.periodLabel, 'October 2026');
    });

    testWidgets('none released yet; failure; 200% text', (t) async {
      await pumpRead<Payslips>(
        t,
        PayslipsPage(onOpen: (_) {}),
        value: const Payslips(),
      );
      expect(find.text('No payslips yet'), findsOneWidget);
      await pumpRead<Payslips>(
        t,
        PayslipsPage(onOpen: (_) {}),
        failure: const Failure.moduleDisabled(code: 'module_disabled'),
      );
      expect(find.text("Couldn't load your payslips"), findsOneWidget);
      await pumpRead<Payslips>(
        t,
        PayslipsPage(onOpen: (_) {}),
        value: fixturePayslips(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });

    testWidgets('one payslip: the figures, the lines, the PDF', (t) async {
      final p = fixturePayslips().results.first;
      final opener = FakeOpener();
      await pumpRead<Payslip>(
        t,
        PayslipPage(summary: p),
        value: p,
        extra: [
          BlocProvider<PayslipPdfCubit>(
            create: (_) =>
                PayslipPdfCubit((_) async => res.ok(Uint8List(1)), opener),
          ),
        ],
      );
      expect(find.text('Total deductions'), findsOneWidget);
      expect(find.text('-Rs 10,456'), findsOneWidget);
      expect(find.text('Earnings'), findsOneWidget);
      await t.scrollUntilVisible(find.text('Open as PDF'), 200);
      await t.tap(find.text('Open as PDF'));
      await t.pumpAndSettle();
      expect(opener.opened, ['payslip-2026-11-01.pdf']);
    });

    testWidgets('the PDF failing is said; 200% text', (t) async {
      final p = fixturePayslips().results.first;
      await pumpRead<Payslip>(
        t,
        PayslipPage(summary: p),
        value: p,
        textScale: 2,
        extra: [
          BlocProvider<PayslipPdfCubit>(
            create: (_) => PayslipPdfCubit(
              (_) async => res.fail(const Failure.server(status: 503)),
              FakeOpener(),
            ),
          ),
        ],
      );
      expectNoOverflow(t);
      await t.scrollUntilVisible(find.text('Open as PDF'), 300);
      await t.tap(find.text('Open as PDF'));
      await t.pumpAndSettle();
      expect(find.textContaining('server had a problem'), findsOneWidget);
      await t.pump(const Duration(seconds: 4));
    });
  });
}
