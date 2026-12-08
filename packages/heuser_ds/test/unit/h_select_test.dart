import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child, {double scale = 1}) {
    final data = HThemeData.fromPreset(
      kHeuserClassic,
      dark: false,
      reduceMotion: true,
    );
    return tester.pumpWidget(
      CupertinoApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: HThemeScope(
            animate: false,
            data: data,
            child: HScaffold(body: child),
          ),
        ),
      ),
    );
  }

  const options = [
    HSelectOption(value: 1, label: 'Accounting'),
    HSelectOption(value: 2, label: 'Chemistry (now AS CHE – Dr. Parsa Asif)'),
  ];

  testWidgets('opening the sheet closes the keyboard first', (tester) async {
    final field = FocusNode();
    addTearDown(field.dispose);
    await pump(
      tester,
      Column(
        children: [
          HTextField(label: 'Why', focusNode: field),
          HSelect<int>(
            options: options,
            value: null,
            onChanged: (_) {},
            label: 'Subject',
          ),
        ],
      ),
    );
    await tester.tap(find.byType(CupertinoTextField));
    await tester.pump();
    expect(field.hasFocus, isTrue);
    await tester.tap(find.text('Choose…'));
    await tester.pumpAndSettle();
    expect(field.hasFocus, isFalse);
    expect(find.text('Accounting'), findsOneWidget);
  });

  testWidgets('a long value wraps at 200% text instead of truncating', (
    tester,
  ) async {
    await pump(
      tester,
      HSelect<int>(
        options: options,
        value: 2,
        onChanged: (_) {},
        label: 'Subject',
      ),
      scale: 2,
    );
    expect(tester.takeException(), isNull);
    final text = tester.widget<Text>(
      find.text('Chemistry (now AS CHE – Dr. Parsa Asif)'),
    );
    expect(text.maxLines, isNull);
    expect(text.overflow, isNull);
  });
}
