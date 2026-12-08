import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/timetable_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/timetable/timetable_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';

class _Repo extends Fake implements StudentRepository {
  _Repo(this.week);
  final TimetableWeek? week;

  @override
  Future<TimetableWeek?> cachedWeek({
    required int userId,
    required DateTime monday,
  }) async => null;

  @override
  Future<res.Result<TimetableWeek>> fetchWeek({
    required int userId,
    required DateTime monday,
  }) {
    final w = week;
    return w == null
        ? Completer<res.Result<TimetableWeek>>().future
        : Future.value(res.ok(w));
  }
}

void main() {
  final captured = TimetableWeek.fromJson(
    fixtureJson('timetable')! as Map<String, dynamic>,
  );

  Future<void> pump(
    WidgetTester tester,
    TimetableWeek? week, {
    double textScale = 1,
    DateTime? now,
  }) async {
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3
      ..padding = const FakeViewPadding(top: 186, bottom: 102);
    addTearDown(tester.view.reset);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => TimetableBloc(
          _Repo(week),
          userId: 1,
          clock: () => now ?? DateTime(2026, 11, 23, 9),
        )..add(const TimetableEvent.started()),
        child: const TimetablePage(),
      ),
      textScale: textScale,
    );
  }

  testWidgets("the week band and Monday's classes", (tester) async {
    await pump(tester, captured);
    expect(find.text('23 – 28 Nov'), findsOneWidget);
    expect(find.bySemanticsLabel('Previous week'), findsOneWidget);
    expect(find.bySemanticsLabel('Next week'), findsOneWidget);
    for (final d in ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']) {
      expect(find.text(d), findsOneWidget);
    }
    expect(find.text('Computer Science'), findsOneWidget);
    expect(find.text('R103 · Zafar Ali Khan'), findsOneWidget);
    expect(find.text('10:00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an empty day says so and names the next day with classes', (
    tester,
  ) async {
    final noTuesday = captured.copyWith(
      classes: captured.classes.where((c) => c.date != '2026-11-24').toList(),
    );
    await pump(tester, noTuesday);
    await tester.tap(find.text('24'));
    await tester.pumpAndSettle();
    expect(find.text('No classes on Tuesday'), findsOneWidget);
    expect(find.text('Next classes: Wednesday 25 Nov'), findsOneWidget);
    await tester.tap(find.text('28'));
    await tester.pumpAndSettle();
    expect(find.text('No classes on Saturday'), findsOneWidget);
    expect(find.text('No more classes this week.'), findsOneWidget);
  });

  testWidgets('status labels: cancelled is struck, changed is flagged', (
    tester,
  ) async {
    final changed = captured.copyWith(
      classes: [
        captured.classes[0].copyWith(cancelled: true),
        captured.classes[1].copyWith(changed: true, online: true),
        ...captured.classes.skip(2),
      ],
    );
    await pump(tester, changed);
    expect(find.text('Cancelled'), findsOneWidget);
    expect(find.text('Changed'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);
    final struck = tester.widget<HText>(
      find.widgetWithText(HText, 'Computer Science'),
    );
    expect(struck.strike, isTrue);
  });

  testWidgets('swiping left moves to the next day', (tester) async {
    await pump(tester, captured);
    await tester.fling(
      find.text('Computer Science'),
      const Offset(-300, 0),
      1000,
    );
    await tester.pumpAndSettle();
    final bloc = BlocProvider.of<TimetableBloc>(
      tester.element(find.byType(TimetablePage)),
    );
    expect(bloc.state.selectedDay, DateTime(2026, 11, 24));
  });

  testWidgets('next week from the band', (tester) async {
    await pump(tester, captured);
    await tester.tap(find.bySemanticsLabel('Next week'));
    await tester.pumpAndSettle();
    expect(find.text('30 Nov – 5 Dec'), findsOneWidget);
  });

  testWidgets('nothing cached: the skeleton keeps the layout', (tester) async {
    await pump(tester, null);
    expect(find.byType(HSkeleton), findsOneWidget);
    expect(find.text('23 – 28 Nov'), findsOneWidget);
  });

  testWidgets('lays out at 200% text without overflow', (tester) async {
    await pump(tester, captured, textScale: 2);
    expect(tester.takeException(), isNull);
    expect(find.text('Computer Science'), findsOneWidget);
  });
}
