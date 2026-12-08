import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('select all from a hardware keyboard on ${platform.name}', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      final controller = TextEditingController(text: 'ahmed@nomail.com');
      await tester.pumpWidget(
        CupertinoApp(
          home: HThemeScope(
            animate: false,
            data: HThemeData.fromPreset(kHeuserClassic, dark: false),
            child: Center(child: HTextField(controller: controller)),
          ),
        ),
      );
      await tester.tap(find.byType(CupertinoTextField));
      await tester.pump();
      final mod = platform == TargetPlatform.iOS
          ? LogicalKeyboardKey.metaLeft
          : LogicalKeyboardKey.controlLeft;
      await tester.sendKeyDownEvent(mod);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
      await tester.sendKeyUpEvent(mod);
      await tester.pump();
      expect(controller.selection.start, 0);
      expect(controller.selection.end, controller.text.length);
      debugDefaultTargetPlatformOverride = null;
    });
  }
}
