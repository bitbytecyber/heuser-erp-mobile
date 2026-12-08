import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';

import '../student_fixtures.dart';
import 'attendance_harness.dart';

void main() {
  testWidgets('the band: overall %, the requirement and recovery lines', (
    tester,
  ) async {
    await pumpAttendance(tester);
    expect(find.text('94'), findsOneWidget);
    expect(find.text('312 of 331 classes'), findsOneWidget);
    expect(find.text('85% needed in every subject'), findsOneWidget);
    expect(
      find.text('You can miss 15 classes in a row and stay at 90% overall.'),
      findsOneWidget,
    );
    expect(
      find.text('Media Studies: attend the next 5 classes to get back to 85%.'),
      findsOneWidget,
    );
    expect(find.text('At the gate today'), findsOneWidget);
    expect(find.text('In'), findsOneWidget);
    expect(find.text('Out'), findsOneWidget);
  });

  testWidgets('subjects open their page; Media Studies says what to do', (
    tester,
  ) async {
    final opened = <int>[];
    await pumpAttendance(tester, onSubject: opened.add);
    await show(tester, find.text('Below 85%'));
    expect(find.text('69 of 82 · attend the next 5'), findsOneWidget);
    await tester.tap(find.text('Media Studies').last);
    expect(opened, [13]);
  });

  testWidgets('CRP is kept apart with its own counting rule', (tester) async {
    await pumpAttendance(tester);
    await show(tester, find.text('Career Readiness'));
    expect(find.text('Debating & public speaking'), findsOneWidget);
    expect(find.text('2 of 3 · Counts after 1 more class'), findsOneWidget);
  });

  testWidgets('calendar: a leave day names the request once and links it', (
    tester,
  ) async {
    var leave = 0;
    await pumpAttendance(tester, onLeave: () => leave++);
    await show(tester, find.text('17'));
    expect(find.text('64 Present'), findsOneWidget);
    expect(find.text('11 Excused'), findsOneWidget);
    await tester.tap(find.text('17'));
    await tester.pumpAndSettle();
    await show(tester, find.text('Tuesday 17 November'));
    final line = find.text('Leave · 17–18 Nov · See the request');
    expect(line, findsOneWidget);
    expect(find.text('Excused'), findsNWidgets(4));
    await tester.tap(line);
    expect(leave, 1);
  });

  testWidgets('calendar: an Exemption names its department and reason', (
    tester,
  ) async {
    await pumpAttendance(tester);
    await show(tester, find.text('25'));
    await tester.tap(find.text('25'));
    await tester.pumpAndSettle();
    await show(
      tester,
      find.text(
        'Student Affairs & Discipline — Sports / Co-curricular · off campus',
      ),
    );
  });

  testWidgets('calendar: the previous month loads; next is off this month', (
    tester,
  ) async {
    await pumpAttendance(tester);
    await show(tester, find.text('November 2026'));
    await tester.tap(find.bySemanticsLabel('Previous month'));
    await tester.pumpAndSettle();
    expect(find.text('October 2026'), findsOneWidget);
    expect(find.text('Friday 30 October'), findsOneWidget);
  });

  testWidgets('lates and bunks', (tester) async {
    await pumpAttendance(tester);
    await show(tester, find.text('Bunks in Media Studies'));
    expect(find.text('Lates, all subjects'), findsOneWidget);
    expect(
      find.text('No step reached for uninformed absences.'),
      findsOneWidget,
    );
  });

  testWidgets('a first load that fails offers a retry', (tester) async {
    await pumpAttendance(
      tester,
      att: FakeAttendance(failure: const Failure.noConnection()),
    );
    expect(find.text("Couldn't load your attendance"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('a Restriction replaces the page', (tester) async {
    await pumpAttendance(
      tester,
      att: FakeAttendance(failure: const Failure.forbidden()),
      student: FakeStudent(home: homeFixture('home_restricted')),
    );
    expect(find.text("You've been called to an office"), findsOneWidget);
    expect(find.text('94'), findsNothing);
  });

  for (final dark in [false, true]) {
    testWidgets('200% text, ${dark ? 'dark' : 'light'}: nothing overflows', (
      tester,
    ) async {
      await pumpAttendance(tester, textScale: 2, dark: dark);
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(find.text('Leave requests'), 300);
      expect(tester.takeException(), isNull);
    });
  }
}
