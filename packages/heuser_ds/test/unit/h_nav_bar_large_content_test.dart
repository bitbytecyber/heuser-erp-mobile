import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  late List<int> changed;

  Future<void> pump(WidgetTester tester, double scale) {
    changed = [];
    return tester.pumpWidget(
      CupertinoApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(scale)),
          child: HThemeScope(
            animate: false,
            data: HThemeData.fromPreset(
              kHeuserClassic,
              dark: false,
              reduceMotion: true,
            ),
            child: child!,
          ),
        ),
        home: Align(
          alignment: Alignment.bottomCenter,
          child: HNavBar(
            items: const [
              HNavItem(icon: HIcons.home, label: 'Today'),
              HNavItem(icon: HIcons.calendar, label: 'Timetable'),
              HNavItem(icon: HIcons.review, label: 'Results'),
            ],
            index: 0,
            onChanged: changed.add,
            maxLabelScale: 1.3,
          ),
        ),
      ),
    );
  }

  /// The label shown in the bubble, or `null` when there is none.
  String? bubble(WidgetTester tester) {
    final f = find.byType(HNavLargeContent);
    if (f.evaluate().isEmpty) return null;
    return tester.widget<HNavLargeContent>(f).label;
  }

  Future<TestGesture> holdOn(WidgetTester tester, String label) async {
    final g = await tester.startGesture(tester.getCenter(find.text(label)));
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    return g;
  }

  testWidgets('above the cap, long-press shows the tab under the finger', (
    tester,
  ) async {
    await pump(tester, 2);
    final g = await holdOn(tester, 'Timetable');
    expect(bubble(tester), 'Timetable');
    await g.cancel();
    await tester.pump();
    expect(bubble(tester), isNull);
  });

  testWidgets('sliding across the bar re-targets the bubble', (tester) async {
    await pump(tester, 2);
    final g = await holdOn(tester, 'Today');
    expect(bubble(tester), 'Today');
    await g.moveTo(tester.getCenter(find.text('Timetable')));
    await tester.pump();
    expect(bubble(tester), 'Timetable');
    await g.moveTo(tester.getCenter(find.text('Results')));
    await tester.pump();
    expect(bubble(tester), 'Results');
    expect(changed, isEmpty); // nothing selected while holding
    await g.up();
  });

  testWidgets('release selects the tab under the finger', (tester) async {
    await pump(tester, 2);
    final g = await holdOn(tester, 'Today');
    await g.moveTo(tester.getCenter(find.text('Results')));
    await tester.pump();
    await g.up();
    await tester.pump();
    expect(changed, [2]);
    expect(bubble(tester), isNull);
  });

  testWidgets('release outside the bar selects nothing', (tester) async {
    await pump(tester, 2);
    final g = await holdOn(tester, 'Timetable');
    final bar = tester.getRect(find.byType(HNavBar));
    await g.moveTo(Offset(bar.center.dx, bar.top - 100));
    await tester.pump();
    expect(bubble(tester), isNull); // off the bar: no tab targeted
    await g.up();
    await tester.pump();
    expect(changed, isEmpty);
    expect(bubble(tester), isNull);
  });

  testWidgets('a plain tap still selects', (tester) async {
    await pump(tester, 2);
    await tester.tap(find.text('Results'));
    expect(changed, [2]);
  });

  testWidgets('at or below the cap there is no viewer: a hold is a tap', (
    tester,
  ) async {
    await pump(tester, 1.3);
    final g = await holdOn(tester, 'Timetable');
    expect(bubble(tester), isNull);
    await g.up();
    expect(changed, [1]);
  });

  testWidgets('labels never scale past the cap', (tester) async {
    await pump(tester, 2);
    final ctx = tester.element(find.text('Timetable'));
    expect(MediaQuery.textScalerOf(ctx).scale(1), 1.3);
  });
}
