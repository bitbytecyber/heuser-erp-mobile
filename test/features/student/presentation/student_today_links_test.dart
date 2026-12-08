import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;

import '../student_fixtures.dart';
import 'today_harness.dart';

void main() {
  for (final (what, finder) in <(String, Finder Function())>[
    ('the caption', () => find.text('Overall attendance')),
    ('the figure', () => find.text('100').first),
    ('"By subject"', () => find.text('By subject')),
  ]) {
    testWidgets('$what opens Attendance', (tester) async {
      var opened = 0;
      final home = homeFixture('home_weekday');
      await pumpToday(
        tester,
        TodayRepo(cached: home, fetch: Future.value(res.ok(home))),
        onAttendance: () => opened++,
      );
      await tester.tap(finder());
      expect(opened, 1);
    });
  }

  testWidgets('without a handler nothing is a link', (tester) async {
    final home = homeFixture('home_weekday');
    await pumpToday(
      tester,
      TodayRepo(cached: home, fetch: Future.value(res.ok(home))),
    );
    expect(find.bySemanticsLabel('Open attendance'), findsNothing);
  });
}
