import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../presentation/today_harness.dart';
import '../records_fixtures.dart';
import '../student_fixtures.dart';

void main() {
  StudentHome home(String name) =>
      StudentHome.fromJson(recordsJson(name)! as Map<String, dynamic>);

  testWidgets('suspended: the reason, the day, Appeals and the overview', (
    tester,
  ) async {
    var appeals = 0;
    var overview = 0;
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(home('home_suspended')))),
      onAppeals: () => appeals++,
      onOverview: () => overview++,
    );
    expect(find.text('You are suspended'), findsOneWidget);
    expect(
      find.text(
        'Left the campus at lunch without a gate pass; parent informed.',
      ),
      findsOneWidget,
    );
    expect(find.text('30 Nov 2026'), findsOneWidget);
    await tester.tap(find.text('Appeals'));
    await tester.tap(find.text('Your overview'));
    expect((appeals, overview), (1, 1));
  });

  testWidgets('called to an office: the overview, but no Appeals', (
    tester,
  ) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_restricted')))),
      onAppeals: () {},
      onOverview: () {},
    );
    expect(find.text('Your overview'), findsOneWidget);
    expect(find.text('Appeals'), findsNothing);
  });

  testWidgets('suspended at 200% text lays out', (tester) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(home('home_suspended')))),
      onAppeals: () {},
      onOverview: () {},
      textScale: 2,
      dark: true,
    );
    expect(tester.takeException(), isNull);
  });
}
