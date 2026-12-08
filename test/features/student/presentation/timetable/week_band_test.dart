import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/week_band.dart';

import '../../../../helpers/pump_page.dart';

void main() {
  testWidgets('day names stay whole at the largest text size', (tester) async {
    // An iPhone 17 Pro's width.
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpPage(
      tester,
      SingleChildScrollView(
        child: WeekBand(
          monday: DateTime(2026, 11, 30),
          day: DateTime(2026, 12, 4),
          busyDays: const {},
          onWeek: (_) {},
          onDay: (_) {},
        ),
      ),
      textScale: 3.1,
    );
    for (final d in ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']) {
      expect(find.text(d), findsOneWidget, reason: d);
      final box = tester.renderObject<RenderParagraph>(
        find.descendant(of: find.text(d), matching: find.byType(RichText)),
      );
      expect(box.didExceedMaxLines, isFalse, reason: d);
    }
    expect(tester.takeException(), isNull);
  });
}
