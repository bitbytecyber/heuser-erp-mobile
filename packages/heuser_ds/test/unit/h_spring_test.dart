import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

Widget _host(double value, {required bool reduceMotion, List<double>? log}) =>
    Directionality(
      textDirection: TextDirection.ltr,
      child: HThemeScope(
        animate: false,
        data: HThemeData.fromPreset(
          kHeuserClassic,
          dark: false,
          reduceMotion: reduceMotion,
        ),
        child: HSpringBuilder(
          value: value,
          builder: (context, v, _) {
            log?.add(v);
            return const SizedBox();
          },
        ),
      ),
    );

void main() {
  testWidgets('starts at the value without animating', (tester) async {
    final log = <double>[];
    await tester.pumpWidget(_host(1, reduceMotion: false, log: log));
    expect(log, [1]);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('springs to a new value and settles there', (tester) async {
    final log = <double>[];
    await tester.pumpWidget(_host(0, reduceMotion: false, log: log));
    await tester.pumpWidget(_host(1, reduceMotion: false, log: log));
    await tester.pump(const Duration(milliseconds: 50));
    expect(log.last, inExclusiveRange(0, 1));
    await tester.pumpAndSettle();
    expect(log.last, moreOrLessEquals(1, epsilon: 1e-3));
  });

  testWidgets('keeps momentum when retargeted mid-flight', (tester) async {
    final log = <double>[];
    await tester.pumpWidget(_host(0, reduceMotion: false, log: log));
    await tester.pumpWidget(_host(1, reduceMotion: false, log: log));
    await tester.pump(const Duration(milliseconds: 60));
    final mid = log.last;
    await tester.pumpWidget(_host(0, reduceMotion: false, log: log));
    await tester.pump(const Duration(milliseconds: 16));
    // Still travelling forward for a moment: velocity carried over.
    expect(log.last, greaterThan(mid));
    await tester.pumpAndSettle();
    expect(log.last, moreOrLessEquals(0, epsilon: 1e-3));
  });

  testWidgets('snaps when motion is reduced', (tester) async {
    final log = <double>[];
    await tester.pumpWidget(_host(0, reduceMotion: true, log: log));
    await tester.pumpWidget(_host(1, reduceMotion: true, log: log));
    expect(log.last, 1);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
