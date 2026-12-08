import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  for (final preset in HPresets.builtIn) {
    for (final dark in [false, true]) {
      test('${preset.id} ${dark ? 'dark' : 'light'}: every value from H', () {
        final h = HThemeData.fromPreset(preset, dark: dark);
        final c = h.colors;
        final cu = cupertinoThemeFrom(h);

        expect(cu.brightness, c.brightness);
        expect(cu.primaryColor, c.brand);
        expect(cu.primaryContrastingColor, c.onBrand);
        expect(cu.scaffoldBackgroundColor, c.surface);
        expect(
          cu.barBackgroundColor.toARGB32() & 0xFFFFFF,
          c.surface.toARGB32() & 0xFFFFFF,
        );
        expect(cu.barBackgroundColor.a, lessThan(1));

        final t = cu.textTheme;
        expect(t.textStyle.color, c.textPrimary);
        expect(t.navTitleTextStyle.color, c.textPrimary);
        expect(t.navLargeTitleTextStyle.color, c.textPrimary);
        expect(t.navLargeTitleTextStyle.fontFamily, contains(h.fonts.display));
        expect(t.actionTextStyle.color, c.brand);
        expect(t.navActionTextStyle.color, c.brand);
        expect(t.pickerTextStyle.color, c.textPrimary);
      });
    }
  }

  testWidgets('HThemeScope exposes the bridged CupertinoTheme', (tester) async {
    final h = HThemeData.fromPreset(kHeuserClassic, dark: false);
    late CupertinoThemeData seen;
    await tester.pumpWidget(
      CupertinoApp(
        home: HThemeScope(
          animate: false,
          data: h,
          child: Builder(
            builder: (context) {
              seen = CupertinoTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    expect(seen.primaryColor, h.colors.brand);
    expect(seen.scaffoldBackgroundColor, h.colors.surface);
  });
}
