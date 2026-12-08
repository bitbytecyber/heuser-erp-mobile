import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/day_strip.dart';

import '../../../../helpers/pump_page.dart';

void main() {
  const k = TodayClass(
    date: '2026-12-04',
    startsAt: '08:00:00',
    endsAt: '09:00:00',
    subject: 'A2 LAW · G1',
    room: 'R104',
  );
  DateTime clock() => DateTime(2026, 12, 4, 7);

  Future<(Rect, Rect)> boxes(WidgetTester tester, double scale) async {
    await pumpPage(
      tester,
      DayStrip(classes: const [k], clock: clock),
      textScale: scale,
    );
    return (
      tester.getRect(find.text('A2 LAW · G1 · R104')),
      tester.getRect(find.text('8:00')),
    );
  }

  testWidgets('class and time share a row at the default size', (tester) async {
    final (title, time) = await boxes(tester, 1);
    expect(time.left, greaterThan(title.left));
    expect((time.center.dy - title.center.dy).abs(), lessThan(title.height));
  });

  testWidgets('at the accessibility sizes the time goes under the class', (
    tester,
  ) async {
    final (title, time) = await boxes(tester, 2);
    expect(time.top, greaterThanOrEqualTo(title.bottom - 1));
    expect(tester.takeException(), isNull);
  });
}
