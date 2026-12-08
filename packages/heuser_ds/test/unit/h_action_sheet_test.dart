import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  Future<BuildContext> pumpHost(WidgetTester tester) async {
    late BuildContext ctx;
    final data = HThemeData.fromPreset(
      kHeuserClassic,
      dark: false,
      reduceMotion: true,
    );
    await tester.pumpWidget(
      CupertinoApp(
        home: HThemeScope(
          animate: false,
          data: data,
          child: Builder(
            builder: (context) {
              ctx = context;
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );
    return ctx;
  }

  testWidgets('resolves with the chosen value', (tester) async {
    final context = await pumpHost(tester);
    final result = HActionSheet.show<int>(
      context,
      title: 'Add a file',
      actions: const [
        HSheetAction(label: 'Camera', value: 1),
        HSheetAction(label: 'Files', value: 2),
      ],
    );
    await tester.pumpAndSettle();
    expect(find.text('Add a file'), findsOneWidget);
    await tester.tap(find.text('Files'));
    await tester.pumpAndSettle();
    expect(await result, 2);
  });

  testWidgets('cancel resolves null', (tester) async {
    final context = await pumpHost(tester);
    final result = HActionSheet.show<int>(
      context,
      cancelLabel: 'Not now',
      actions: const [
        HSheetAction(label: 'Delete', value: 1, destructive: true),
      ],
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });

  testWidgets('a list tile with a tap handler is one button node', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      CupertinoApp(
        home: HThemeScope(
          animate: false,
          data: HThemeData.fromPreset(kHeuserClassic, dark: false),
          child: HListSection(
            children: [HListTile(title: 'Appearance', onTap: () {})],
          ),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Appearance').first),
      matchesSemantics(
        label: 'Appearance',
        isButton: true,
        isEnabled: true,
        hasEnabledState: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}
