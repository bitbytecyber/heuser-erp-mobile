import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/class_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';

import '../../../../helpers/pump_page.dart';

void main() {
  const k = TodayClass(
    date: '2026-12-04',
    startsAt: '08:00:00',
    endsAt: '09:00:00',
    subject: 'Chemistry',
    room: 'R111',
    teacher: 'Farhan Khan',
  );

  Future<(Rect, Rect)> boxes(WidgetTester tester, double scale) async {
    // iPhone 17 Pro: 402 pt wide.
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpPage(
      tester,
      SingleChildScrollView(
        child: DayClasses(
          classes: const [k],
          day: DateTime(2026, 12, 4),
          week: const [k],
        ),
      ),
      textScale: scale,
    );
    return (
      tester.getRect(find.text('8:00')),
      tester.getRect(find.text('Chemistry')),
    );
  }

  testWidgets('time beside the class at the default size', (tester) async {
    final (time, subject) = await boxes(tester, 1);
    expect(subject.left, greaterThan(time.right));
  });

  testWidgets('time above the class at the largest size, subject whole', (
    tester,
  ) async {
    final (time, subject) = await boxes(tester, 3.1);
    expect(subject.top, greaterThanOrEqualTo(time.bottom - 1));
    final p = tester.renderObject<RenderParagraph>(
      find.descendant(
        of: find.text('Chemistry'),
        matching: find.byType(RichText),
      ),
    );
    // One line: "Chemistry" is not broken into "Chemistr / y".
    expect(p.size.height, lessThan(p.text.style!.fontSize! * 3.1 * 2));
  });
}
