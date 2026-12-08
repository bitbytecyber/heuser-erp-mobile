import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;

import '../student_fixtures.dart';
import 'today_harness.dart';

void main() {
  testWidgets('open flags read "Flag · N%"; the lines are explained', (
    tester,
  ) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_flagged')))),
      now: DateTime(2026, 11, 29, 9),
    );
    expect(find.text('Flag · 90%'), findsOneWidget); // Business Studies
    expect(find.text('Flag · 95%'), findsNWidgets(3));
    expect(find.textContaining('Below'), findsNothing); // none is below now
    // Overall 92.6 and three subjects at 92.9, all rounded down.
    expect(find.text('92'), findsNWidgets(4));
    expect(find.text('315 of 340 classes'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('What the lines mean'), 200);
    const requirement =
        '85% (requirement): Formal flag: parent meeting, signed undertaking, '
        'CAIE registration review, scholarship at risk.';
    for (final line in [
      '95%: Early warning email to the student and parents.',
      '90%: Written warning to the parents; on the weekly report.',
      requirement,
    ]) {
      expect(find.text(line), findsOneWidget);
    }
    expect(find.textContaining('75%: Probation'), findsOneWidget);
    expect(find.textContaining('70%: '), findsNothing);
  });

  testWidgets('no ladder (older backend): the open flags note instead', (
    tester,
  ) async {
    final home = homeFixture('home_flagged');
    final old = home.copyWith(standing: home.standing!.copyWith(ladder: null));
    await pumpToday(tester, TodayRepo(fetch: Future.value(res.ok(old))));
    await tester.scrollUntilVisible(find.text('Flags'), 200);
    expect(find.text('What the lines mean'), findsNothing);
    expect(
      find.text('95%: Early warning email to the student and parents.'),
      findsOneWidget,
    );
    expect(find.textContaining('(requirement)'), findsNothing);
  });

  testWidgets('every label sits on its own line under the subject name', (
    tester,
  ) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_flagged')))),
    );
    final gaps = <double>[];
    for (final (name, label) in [
      ('Business Studies', 'Flag · 90%'),
      ('Chemistry', 'Flag · 95%'),
      ('Computer Science', 'Flag · 95%'),
      ('Physics', 'Flag · 95%'),
    ]) {
      final n = tester.getRect(find.text(name));
      final l = tester.getRect(
        find.descendant(
          of: find
              .ancestor(of: find.text(name), matching: find.byType(Column))
              .first,
          matching: find.text(label),
        ),
      );
      expect(l.top, greaterThanOrEqualTo(n.bottom - 0.5), reason: name);
      expect(l.left, n.left, reason: name);
      gaps.add(l.top - n.bottom);
    }
    // Same placement on every row: directly under the name.
    expect(gaps.toSet(), hasLength(1));
  });

  testWidgets('large text reflows the table: names whole, figures below', (
    tester,
  ) async {
    await pumpToday(
      tester,
      TodayRepo(fetch: Future.value(res.ok(homeFixture('home_flagged')))),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Held'), findsNothing); // no column headers
    await tester.scrollUntilVisible(find.text('Business Studies'), 200);
    expect(find.text('85 held · 78 present'), findsOneWidget);
    expect(find.text('85 held · 79 present'), findsNWidgets(3));
    // The name is one text run on its own line, never split mid-word.
    final name = tester.getSize(find.text('Business Studies'));
    final row = tester.getSize(find.text('85 held · 78 present'));
    expect(name.height, lessThan(row.height * 1.5));
  });
}
