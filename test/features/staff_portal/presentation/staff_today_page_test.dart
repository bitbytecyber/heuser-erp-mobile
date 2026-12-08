import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/today/staff_today_page.dart';

import '../../teacher/presentation/teacher_harness.dart';
import '../staff_portal_fixtures.dart';

void main() {
  final hoa = StaffHome.fromJson(staffPortalMap('home_hoa'));
  final admissions = StaffHome.fromJson(staffPortalMap('home_admissions'));
  // The same day with students through the gate, as the board reads mid-morning.
  final morning = hoa.copyWith(
    board: hoa.board!.copyWith(
      totals: const BoardTally(
        strength: 1415,
        inNow: 1204,
        out: 173,
        late: 12,
        absent: 35,
        leave: 3,
      ),
    ),
  );

  testWidgets('the board, what waits, the registers; a figure opens who', (
    t,
  ) async {
    final opened = <(BoardBucket, String?)>[];
    var approvals = 0;
    await pumpRead<StaffHome>(
      t,
      StaffTodayPage(
        onBoard: (b, g) async => opened.add((b, g?.label)),
        onApprovals: () => approvals++,
        onFind: () {},
      ),
      value: morning,
    );
    expect(find.text('1,204'), findsOneWidget);
    expect(find.text('in college now of 1,415 students'), findsOneWidget);
    expect(find.text('2 leave requests'), findsOneWidget);
    expect(find.text('2 Peer Learning tutors'), findsOneWidget);
    expect(find.text('1 CRP appeal'), findsOneWidget);
    expect(find.text('0 of 99 classes marked'), findsOneWidget);
    await t.tap(find.text('Left'));
    await t.tap(find.text('2 leave requests'));
    await t.ensureVisible(find.text('AS Level'));
    await t.pumpAndSettle();
    await t.tap(find.text('AS Level'));
    await t.pumpAndSettle();
    expect(opened, [(BoardBucket.out, null), (BoardBucket.absent, 'AS Level')]);
    expect(approvals, 1);
  });

  testWidgets('admissions only: what waits is the big figure', (t) async {
    await pumpRead<StaffHome>(
      t,
      StaffTodayPage(onBoard: (_, _) async {}, onApprovals: () {}),
      value: admissions,
    );
    expect(find.text('Nothing is waiting on you'), findsOneWidget);
    expect(find.text('Admissions today'), findsOneWidget);
    expect(find.text('44'), findsOneWidget);
    expect(find.text('Registers so far'), findsNothing);
    expect(find.text('By programme'), findsNothing);
    expect(find.text('Open'), findsNothing); // no office link given
  });

  testWidgets('the admissions card opens the office (4B)', (t) async {
    final home = StaffHome.fromJson(staffPortalMap('home_admin_group'));
    expect(home.helpdesk!.queue, isTrue);
    var opened = 0;
    await pumpRead<StaffHome>(
      t,
      StaffTodayPage(
        onBoard: (_, _) async {},
        onApprovals: () {},
        onAdmissions: () => opened++,
      ),
      value: home,
    );
    await t.tap(find.text('Open'));
    expect(opened, 1);
    expect(admissions.helpdesk, isNull);
  });

  testWidgets('a failure with nothing cached; 200% text; dark', (t) async {
    await pumpRead<StaffHome>(
      t,
      StaffTodayPage(onBoard: (_, _) async {}, onApprovals: () {}),
      failure: const Failure.noConnection(),
    );
    expect(find.text("Couldn't load today"), findsOneWidget);
    await pumpRead<StaffHome>(
      t,
      StaffTodayPage(onBoard: (_, _) async {}, onApprovals: () {}),
      value: morning,
      textScale: 2,
      dark: true,
    );
    expectNoOverflow(t);
  });

  testWidgets('admissions approvals are counted with the rest', (t) async {
    var approvals = 0;
    await pumpRead<StaffHome>(
      t,
      StaffTodayPage(
        onBoard: (_, _) async {},
        onApprovals: () => approvals++,
        onFind: () {},
      ),
      value: StaffHome.fromJson(staffPortalMap('home_hoa_admissions')),
    );
    expect(find.text('2 offers to approve'), findsOneWidget);
    expect(find.text('1 instalment plan'), findsOneWidget);
    expect(find.text('1 proposed rejection'), findsOneWidget);
    expect(find.text('1 interviewer request'), findsOneWidget);
    await t.tap(find.text('1 interviewer request'));
    expect(approvals, 1);
  });
}
