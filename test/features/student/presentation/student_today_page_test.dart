import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/presentation/bloc/student_home_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/pages/student_today_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/today_skeleton.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';
import 'today_harness.dart';

void main() {
  testWidgets('weekday: scoreboard, now/next, subjects and a recovery line', (
    tester,
  ) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_weekday')))),
    );
    expect(find.text('Monday 23 Nov · AS Level'), findsOneWidget);
    expect(find.text('100'), findsNWidgets(5)); // overall + four subjects
    expect(find.text('340 of 340 classes'), findsOneWidget);
    expect(find.text('75'), findsWidgets);
    expect(find.text('Islamic Studies · R110'), findsOneWidget);
    expect(find.text('until 11:00'), findsOneWidget);
    expect(find.text('Biology · R104'), findsOneWidget);
    expect(find.text('11:00'), findsOneWidget);
    expect(find.textContaining('NOW'), findsNothing);
    expect(find.text('By subject'), findsOneWidget);
    expect(find.text('Law'), findsOneWidget);
    expect(
      find.text(
        'You can miss 4 more Biology classes and stay at 95% or above.',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('before the first class names it', (tester) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_weekday')))),
      now: DateTime(2026, 11, 23, 7, 48),
    );
    expect(find.text('Islamic Studies · R110'), findsOneWidget);
    expect(find.text('10:00'), findsOneWidget);
  });

  testWidgets('a subject below the requirement is flagged', (tester) async {
    final home = homeFixture('home_weekday');
    final s = home.standing!;
    final low = home.copyWith(
      standing: s.copyWith(
        subjects: [
          s.subjects[0].copyWith(
            percent: 81.4,
            attended: 69,
            belowRequirement: true,
          ),
          ...s.subjects.skip(1),
        ],
      ),
      gate: const GateTimes(inAt: '2026-11-23T07:48:00'),
    );
    await pumpToday(tester, TodayRepo(fetch: Future.value(res.ok(low))));
    expect(find.text('81'), findsOneWidget);
    expect(find.text('Below 85%'), findsOneWidget);
    expect(
      find.text('Biology is below 85%. Attend every class to recover.'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(find.text('In at 7:48'), 200);
    expect(find.text('In at 7:48'), findsOneWidget);
  });

  testWidgets('an empty day names the next class from next_class', (
    tester,
  ) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_flagged')))),
      now: DateTime(2026, 11, 29, 9),
    );
    expect(find.text('No classes today'), findsOneWidget);
    expect(
      find.text('Next: Mon 30 Nov · 10:00 · Computer Science'),
      findsOneWidget,
    );
  });

  testWidgets('after the last class: "No more classes today" + next', (
    tester,
  ) async {
    final home = homeFixture('home_weekday')
        .copyWith(nextClass: homeFixture('home_flagged').nextClass);
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(home))),
      now: DateTime(2026, 11, 23, 17),
    );
    expect(find.text('No more classes today'), findsOneWidget);
    expect(find.textContaining('Next: Mon 30 Nov'), findsOneWidget);
  });

  testWidgets('dark mode: the band is the deep brandFill, not pale brand', (
    tester,
  ) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => StudentHomeBloc(
          TodayRepo(fetch: Future.value(res.ok(homeFixture('home_flagged')))),
          userId: 1,
        )..add(const StudentHomeEvent.started()),
        child: StudentTodayPage(clock: () => DateTime(2026, 11, 23, 10, 30)),
      ),
      dark: true,
    );
    final dark = kHeuserClassic.dark;
    final fills = tester
        .widgetList<DecoratedBox>(find.byType(DecoratedBox))
        .map((d) => d.decoration)
        .whereType<BoxDecoration>()
        .map((d) => d.color)
        .toSet();
    expect(fills, contains(dark.brandFill));
    expect(fills, isNot(contains(dark.brand)));
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty day says so', (tester) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home')))),
    );
    expect(find.text('No classes today'), findsOneWidget);
    expect(find.text('Sunday 29 Nov · AS Level'), findsOneWidget);
  });

  testWidgets('a restriction replaces the board', (tester) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_restricted')))),
    );
    expect(find.text("You've been called to an office"), findsOneWidget);
    expect(find.textContaining('Report to Head of Academics'), findsOneWidget);
    expect(find.text("Head of Academics' office"), findsOneWidget);
    expect(find.text('By subject'), findsNothing);
  });

  testWidgets('no cache: the skeleton holds the layout', (tester) async {
    await pumpToday(tester, TodayRepo());
    expect(find.byType(TodaySkeleton), findsOneWidget);
  });

  testWidgets('no cache and the load fails: message and retry', (tester) async {
    final repo = await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.fail(const Failure.noConnection()))),
    );
    expect(find.text("Couldn't load today"), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(repo.fetches, 2);
  });

  testWidgets('a failed refresh keeps the cached board and toasts', (
    tester,
  ) async {
    await pumpToday(
      tester,
      TodayRepo(
        cached: homeFixture('home_weekday'),
        fetch: Future.value(res.fail(const Failure.noConnection())),
      ),
    );
    expect(find.text('By subject'), findsOneWidget);
    expect(
      find.text("Couldn't refresh. Showing what was loaded last."),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('lays out at 200% text without overflow', (tester) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_weekday')))),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });
}
