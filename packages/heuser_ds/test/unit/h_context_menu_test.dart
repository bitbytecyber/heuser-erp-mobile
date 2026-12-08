import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  testWidgets('long-press opens the actions and choosing one runs it', (
    tester,
  ) async {
    var opened = 0;
    final data = HThemeData.fromPreset(kHeuserClassic, dark: false);
    await tester.pumpWidget(
      CupertinoApp(
        builder: (context, child) =>
            HThemeScope(animate: false, data: data, child: child!),
        home: Center(
          child: HContextMenu(
            actions: [HMenuAction(label: 'Open', onPressed: () => opened++)],
            child: HCard(
              onTap: () {},
              child: const HText('Card', style: HTextStyle.titleMd),
            ),
          ),
        ),
      ),
    );
    await tester.longPress(find.text('Card'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Open'), findsOneWidget);
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(opened, 1);
  });

  testWidgets('a plain tap still reaches the card', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      CupertinoApp(
        builder: (context, child) => HThemeScope(
          animate: false,
          data: HThemeData.fromPreset(kHeuserClassic, dark: false),
          child: child!,
        ),
        home: Center(
          child: HContextMenu(
            actions: [HMenuAction(label: 'Open', onPressed: () {})],
            child: HCard(onTap: () => tapped++, child: const HText('Card')),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Card'));
    await tester.pumpAndSettle();
    expect(tapped, 1);
    expect(find.text('Open'), findsNothing);
  });
}
