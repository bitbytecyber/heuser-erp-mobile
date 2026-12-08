import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/domain/parent_home.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/attendance/parent_attendance_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/today/parent_today_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_bloc.dart';

import '../parent_fixtures.dart';
import 'parent_harness.dart';

class _Ward extends Fake implements WardRepository {
  @override
  Future<AttendanceMonth?> cachedMonth({
    required int userId,
    required DateTime month,
  }) async => null;

  @override
  Future<Result<AttendanceMonth>> fetchMonth({
    required int userId,
    required DateTime month,
  }) async => ok(AttendanceMonth.fromJson(parentJson('calendar_2026_11')));
}

void main() {
  DateTime clock() => DateTime(2026, 12, 1, 9, 30);

  ParentTodayPage today({bool left = false}) => ParentTodayPage(
    ward: left ? zainLeft() : zain(),
    clock: clock,
    onAttendance: () {},
    onLeave: () {},
    onMeetings: () {},
    onWeek: () {},
    onSteps: () {},
  );

  group('Today', () {
    testWidgets('band with the switcher, needs-you, the day, subjects, steps', (
      t,
    ) async {
      await pumpWardPage<ParentHome>(t, today(), read: ok(zainHome()));
      expect(find.text('Zain Chaudhry'), findsOneWidget);
      expect(find.text('Overall attendance'), findsOneWidget);
      expect(find.text('Needs you'), findsOneWidget);
      expect(find.textContaining('Absent on'), findsOneWidget);
      expect(
        find.text('Parent meeting with the Head of Academics'),
        findsOneWidget,
      );
      expect(find.textContaining('Leave for'), findsOneWidget);
      expect(find.text('The day'), findsOneWidget);
      expect(find.text('By subject'), findsOneWidget);
      // The class on now, from the captured day.
      expect(find.text('Physics'), findsWidgets);
    });

    testWidgets('a suspension shows its ground, rule and lift condition', (
      t,
    ) async {
      await pumpWardPage<ParentHome>(t, today(), read: ok(minahilHome()));
      expect(find.text('Suspended'), findsOneWidget);
      expect(find.text('Suspended by the Head of Academics.'), findsOneWidget);
      expect(find.text('Student Manual §9'), findsOneWidget);
      expect(
        find.text('It is lifted by the Head of Academics.'),
        findsOneWidget,
      );
      expect(find.text('Needs you'), findsNothing);
    });

    testWidgets('a Ward who left: read-only notice, no documents asked', (
      t,
    ) async {
      await pumpWardPage<ParentHome>(
        t,
        today(left: true),
        read: ok(zainHome()),
        wards: wardCubit(selected: zainLeft(), wards: [zainLeft()]),
      );
      expect(find.text('Zain has left the college'), findsOneWidget);
      expect(find.textContaining('Absent on'), findsNothing);
    });

    testWidgets('a first failure keeps the band and offers a retry', (t) async {
      await pumpWardPage<ParentHome>(t, today(), read: fail(offline));
      expect(find.text("Couldn't load today"), findsOneWidget);
      expect(find.text('Zain Chaudhry'), findsOneWidget);
    });

    testWidgets('200% text and dark', (t) async {
      await pumpWardPage<ParentHome>(
        t,
        today(),
        read: ok(zainHome()),
        textScale: 2,
        dark: true,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Attendance', () {
    Future<void> pump(
      WidgetTester t,
      Result<AttendanceOverview> read, {
      double textScale = 1,
    }) => pumpWardPage<AttendanceOverview>(
      t,
      ParentAttendancePage(
        ward: zain(),
        today: DateTime(2026, 11, 30),
        onSubject: (_) {},
        onLeave: () {},
        onAppeals: () {},
      ),
      read: read,
      textScale: textScale,
      extra: [
        BlocProvider<CalendarBloc>(
          create: (_) =>
              CalendarBloc(_Ward(), userId: 9, today: DateTime(2026, 11, 30))
                ..add(const CalendarEvent.started()),
        ),
      ],
    );

    AttendanceOverview overview(String name) => AttendanceOverview(
      standing: AttendanceStanding.fromJson(parentJson(name)),
      counters: const AttendanceCounters(),
    );

    testWidgets('standing about the Ward, subjects, calendar, leave', (
      t,
    ) async {
      await pump(t, ok(overview('standing')));
      expect(find.text('Overall attendance'), findsOneWidget);
      expect(find.textContaining('Zain can miss'), findsOneWidget);
      expect(find.text('Subjects'), findsOneWidget);
      expect(find.text('Physics'), findsOneWidget);
      // November: the Ward's two classes missed in college, as parents read it.
      expect(find.textContaining('Not in class'), findsOneWidget);
      expect(find.text('Leave & absences'), findsOneWidget);
      // No student-only cards.
      expect(find.text('Lates and bunks'), findsNothing);
    });

    testWidgets('a suspension in force shows on the conduct card', (t) async {
      await pump(t, ok(overview('standing_suspended')));
      expect(find.textContaining('Computer Science'), findsWidgets);
      expect(find.text('Letter'), findsNothing);
    });

    testWidgets('failure, then 200% text', (t) async {
      await pump(t, fail(offline));
      expect(find.text("Couldn't load attendance"), findsOneWidget);
      await pump(t, ok(overview('standing')), textScale: 2);
      expect(t.takeException(), isNull);
    });
  });
}
