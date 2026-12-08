import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_page.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/today_homework_card.dart';

import '../../../../helpers/pump_page.dart';
import '../../homework_fixtures.dart';
import '../today_harness.dart' show TodayRepo, iPhone;
import 'homework_harness.dart';

void main() {
  final moles = homeworkListFixture().items.first;
  // The evening before Moles and titration practice is due.
  DateTime now() => moles.due!.subtract(const Duration(hours: 11));

  Future<List<HomeworkItem>> pump(
    WidgetTester tester, {
    Failure? failure,
    double textScale = 1,
    bool dark = false,
  }) async {
    iPhone(tester);
    final opened = <HomeworkItem>[];
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => HomeworkBloc(
          FakeHomeworkRepo(failure: failure),
          TodayRepo(),
          userId: 1,
        )..add(const HomeworkEvent.started()),
        child: HomeworkPage(
          clock: now,
          onOpen: (i) async => opened.add(i),
          onGuidedStudy: () {},
        ),
      ),
      textScale: textScale,
      dark: dark,
    );
    return opened;
  }

  testWidgets('band, groups by deadline, tabs and subjects (captured)', (
    tester,
  ) async {
    final opened = await pump(tester);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('pieces to hand in'), findsOneWidget);
    expect(find.text('2 overdue'), findsOneWidget);
    expect(find.text('Next: Moles and titration practice'), findsOneWidget);
    expect(find.text('Overdue'), findsOneWidget);
    expect(find.text('Due this week'), findsOneWidget);
    expect(find.text('No deadline'), findsWidgets);
    expect(find.text('All subjects · 8'), findsOneWidget);
    await tester.tap(find.text('Computer Science: worksheet 3'));
    await tester.pumpAndSettle();
    expect(opened.single.title, 'Computer Science: worksheet 3');

    await tester.tap(find.text('Marked'));
    await tester.pumpAndSettle();
    expect(find.text('17/20'), findsOneWidget);
    expect(find.text('14/25'), findsOneWidget);
    await tester.ensureVisible(find.text('Chemistry · 3'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chemistry · 3'));
    await tester.pumpAndSettle();
    expect(find.text('17/20'), findsOneWidget);
    expect(find.text('14/25'), findsNothing);

    await tester.tap(find.text('Handed in'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing here'), findsOneWidget);
  });

  testWidgets('a first load that fails offers a retry', (tester) async {
    await pump(tester, failure: const Failure.noConnection());
    expect(find.text("Couldn't load homework"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('200% text in dark: tabs wrap as chips, nothing overflows', (
    tester,
  ) async {
    await pump(tester, textScale: 2, dark: true);
    expect(tester.takeException(), isNull);
    expect(find.byType(HSegmented<Object>), findsNothing);
    expect(find.text('Handed in'), findsOneWidget);
  });

  testWidgets("Today's card: the most urgent three and the rest", (
    tester,
  ) async {
    iPhone(tester);
    var all = 0;
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            HomeworkBloc(FakeHomeworkRepo(), TodayRepo(), userId: 1)
              ..add(const HomeworkEvent.started()),
        child: SingleChildScrollView(
          child: TodayHomeworkCard(
            clock: now,
            onAll: () => all++,
            onOpen: (_) {},
          ),
        ),
      ),
    );
    expect(find.text('Homework'), findsOneWidget);
    expect(find.text('Computer Science: worksheet 3'), findsOneWidget);
    expect(find.text('5 more to hand in'), findsOneWidget);
    await tester.tap(find.text('5 more to hand in'));
    expect(all, 1);
  });

  testWidgets("Today's card stays away until the list loads", (tester) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => HomeworkBloc(
          FakeHomeworkRepo(failure: const Failure.noConnection()),
          TodayRepo(),
          userId: 1,
        )..add(const HomeworkEvent.started()),
        child: TodayHomeworkCard(onAll: () {}, onOpen: (_) {}),
      ),
    );
    expect(find.text('Homework'), findsNothing);
  });
}
