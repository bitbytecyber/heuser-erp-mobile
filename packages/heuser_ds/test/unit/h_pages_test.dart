import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// A two-page stack built from H pages, the way go_router builds it.
Widget _app({required bool reduceMotion, required ValueNotifier<bool> top}) {
  final data = HThemeData.fromPreset(
    kHeuserClassic,
    dark: false,
    reduceMotion: reduceMotion,
  );
  return CupertinoApp(
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
      child: HThemeScope(animate: false, data: data, child: child!),
    ),
    home: ValueListenableBuilder<bool>(
      valueListenable: top,
      builder: (context, showTop, _) => Navigator(
        pages: [
          const HFadePage<void>(key: ValueKey('root'), child: Text('root')),
          if (showTop)
            const HPage<void>(key: ValueKey('top'), child: Text('top')),
        ],
        onDidRemovePage: (_) => top.value = false,
      ),
    ),
  );
}

void main() {
  testWidgets('a push slides in over time and an edge swipe pops it', (
    tester,
  ) async {
    final top = ValueNotifier(false);
    await tester.pumpWidget(_app(reduceMotion: false, top: top));
    top.value = true;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // Mid-push: both pages are on screen.
    expect(find.text('root'), findsOneWidget);
    expect(find.text('top'), findsOneWidget);
    await tester.pumpAndSettle();

    // Drag from the leading edge past half the width: the page pops.
    await tester.dragFrom(const Offset(5, 300), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(top.value, isFalse);
    expect(find.text('top'), findsNothing);
  });

  testWidgets('with reduced motion the push lands in one frame', (
    tester,
  ) async {
    final top = ValueNotifier(false);
    await tester.pumpWidget(_app(reduceMotion: true, top: top));
    top.value = true;
    await tester.pump();
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
    expect(find.text('top'), findsOneWidget);
  });

  testWidgets('HStepTransition swaps steps and settles', (tester) async {
    Widget step(int i) => Directionality(
      textDirection: TextDirection.ltr,
      child: HThemeScope(
        animate: false,
        data: HThemeData.fromPreset(kHeuserClassic, dark: false),
        child: HStepTransition(index: i, child: Text('step $i')),
      ),
    );
    await tester.pumpWidget(step(1));
    await tester.pumpWidget(step(2));
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('step 1'), findsOneWidget);
    expect(find.text('step 2'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('step 1'), findsNothing);
    expect(find.text('step 2'), findsOneWidget);
  });
}
