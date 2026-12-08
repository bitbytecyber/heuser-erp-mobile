import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  testWidgets('the sheet sits above the keyboard', (tester) async {
    const keyboard = 300.0;
    tester.view.viewInsets = const FakeViewPadding(bottom: keyboard);
    addTearDown(tester.view.resetViewInsets);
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
          child: HScaffold(
            body: Builder(
              builder: (context) => GestureDetector(
                onTap: () => HBottomSheet.show<void>(
                  context,
                  builder: (_) => const HBottomSheet(
                    title: 'Search',
                    child: HTextField(label: 'Search', key: Key('search')),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    final keyboardTop = screen.height - keyboard / tester.view.devicePixelRatio;
    expect(
      tester.getRect(find.byKey(const Key('search'))).bottom,
      lessThanOrEqualTo(keyboardTop),
    );
  });

  testWidgets('a focused field keeps focus when the keyboard opens', (
    tester,
  ) async {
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
          child: HScaffold(
            body: Builder(
              builder: (context) => GestureDetector(
                onTap: () => HBottomSheet.show<void>(
                  context,
                  builder: (_) => const HBottomSheet(
                    title: 'Note',
                    child: HTextField(label: 'Note'),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(EditableText));
    await tester.pump();
    final field = tester.state<EditableTextState>(find.byType(EditableText));
    expect(field.widget.focusNode.hasFocus, isTrue);

    // The keyboard opens: the sheet lifts without remounting its body.
    tester.view.viewInsets = const FakeViewPadding(bottom: 900);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(
      tester.state<EditableTextState>(find.byType(EditableText)),
      same(field),
    );
    expect(field.widget.focusNode.hasFocus, isTrue);
  });
}
