import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/subject_attendance_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/subject_attendance_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';

import '../../../helpers/pump_page.dart';
import 'attendance_harness.dart';
import 'today_harness.dart' show iPhone;

void main() {
  Future<void> pump(
    WidgetTester tester, {
    AttendanceRepository? att,
    int course = 13,
    void Function()? onLeave,
    double textScale = 1,
    bool dark = false,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => SubjectAttendanceBloc(
          att ?? FakeAttendance(),
          userId: 1,
          course: course,
        )..add(const SubjectAttendanceEvent.started()),
        child: SubjectAttendancePage(
          name: 'Media Studies',
          onLeave: onLeave ?? () {},
        ),
      ),
      textScale: textScale,
      dark: dark,
    );
  }

  testWidgets('band: the %, what to do next, best possible, classes left', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Media Studies'), findsOneWidget);
    expect(find.text('84'), findsOneWidget);
    expect(find.text('69 of 82 classes'), findsOneWidget);
    expect(
      find.text('Attend the next 5 classes to get back to 85%.'),
      findsOneWidget,
    );
    expect(find.text('Best still possible: 94%'), findsOneWidget);
    expect(find.text('142 classes left this year'), findsOneWidget);
    expect(find.text('Week by week'), findsOneWidget);
  });

  testWidgets('a subject at or above the line says what can be missed', (
    tester,
  ) async {
    await pump(tester, course: 4);
    expect(find.text('Chemistry'), findsOneWidget);
    expect(
      find.text('You can miss 1 more class and stay at 95%.'),
      findsOneWidget,
    );
  });

  testWidgets('filters: empty ones hide; Excused lists its sources', (
    tester,
  ) async {
    var leave = 0;
    await pump(tester, onLeave: () => leave++);
    await show(tester, find.text('Every class'));
    expect(find.text('All 86'), findsOneWidget);
    expect(find.text('Missed 13'), findsOneWidget);
    expect(find.text('Late 0'), findsNothing);
    await tester.tap(find.text('Excused 3'));
    await tester.pumpAndSettle();
    expect(find.text('Show all 86'), findsNothing);
    await show(tester, find.text('Leave · 17–18 Nov · See the request').first);
    expect(
      find.text(
        'Student Affairs & Discipline — Sports / Co-curricular · off campus',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Leave · 17–18 Nov · See the request').first);
    expect(leave, 1);
  });

  testWidgets('all marks show twenty, then all on request', (tester) async {
    await pump(tester);
    await show(tester, find.text('Show all 86'));
    await tester.tap(find.text('Show all 86'));
    await tester.pumpAndSettle();
    expect(find.text('Show all 86'), findsNothing);
  });

  testWidgets('a subject that fails to load offers a retry', (tester) async {
    await pump(tester, att: FakeAttendance(failure: const Failure.notFound()));
    expect(find.text("Couldn't load this subject"), findsOneWidget);
    expect(find.text('Media Studies'), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets('200% text, ${dark ? 'dark' : 'light'}: nothing overflows', (
      tester,
    ) async {
      await pump(tester, textScale: 2, dark: dark);
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(find.text('Show all 86'), 300);
      expect(tester.takeException(), isNull);
    });
  }
}
