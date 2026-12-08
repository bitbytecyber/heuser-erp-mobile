import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show FontLoader;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// Manrope's `liga` turned "(c)" into "©" in teacher replies on Android
/// (and "->", "--", " <3 " into symbols); Barlow's joins "IJ". The bundled
/// fonts render text as typed.
void main() {
  const scale = HTypeScale(fonts: HFonts.standard);
  const off = FontFeature.disable('liga');

  tearDown(() => debugDefaultTargetPlatformOverride = null);

  Future<void> load(String family, String file) async {
    final bytes = File('fonts/$file').readAsBytesSync();
    final loader = FontLoader('packages/heuser_ds/$family')
      ..addFont(Future.value(ByteData.sublistView(bytes)));
    await loader.load();
  }

  double width(String text, TextStyle style) {
    final p = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    final w = p.width;
    p.dispose();
    return w;
  }

  test('Android: every bundled style turns standard ligatures off', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    for (final s in [
      scale.bodyMd,
      scale.titleSm,
      scale.labelSm,
      scale.headlineLg,
      scale.mono,
      scale.largeTitle,
      scale.displayLg,
      scale.figure,
      scale.displayXl,
    ]) {
      expect(s.fontFeatures, contains(off), reason: '${s.fontFamily}');
    }
    expect(
      scale.figure.fontFeatures,
      contains(const FontFeature.tabularFigures()),
    );
  });

  test('iOS: the system font keeps its own features; Barlow still off', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(scale.bodyMd.fontFeatures ?? const [], isNot(contains(off)));
    expect(scale.mono.fontFeatures, isEmpty);
    expect(scale.largeTitle.fontFeatures, contains(off));
  });

  testWidgets('HText(tabular) keeps the ligatures off', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await tester.pumpWidget(
      HThemeScope(
        animate: false,
        data: HThemeData.fromPreset(HPresets.fallback, dark: false),
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: HText('12', tabular: true),
        ),
      ),
    );
    final features = tester.widget<Text>(find.text('12')).style!.fontFeatures!;
    expect(features, contains(off));
    expect(features, contains(const FontFeature.tabularFigures()));
    debugDefaultTargetPlatformOverride = null;
  });

  test('Manrope renders "(c)" as three glyphs, not ©', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await load('Manrope', 'Manrope-Variable.ttf');
    final style = scale.bodyMd;
    final liga = style.copyWith(fontFeatures: const []);
    final parts = width('(', style) + width('c', style) + width(')', style);
    // With the font's defaults "(c)" shapes to one ligature glyph (©),
    // a third narrower than the three letters.
    expect(width('(c)', liga), lessThan(parts - 4));
    // As the scale sets it, it is "(", "c", ")" (kerned a little).
    expect(width('(c)', style), closeTo(parts, 1.5));
    expect(width('(c)', style), greaterThan(width('(c)', liga) + 4));
  });

  test('Barlow keeps "IJ" as two letters', () async {
    await load('BarlowSemiCondensed', 'BarlowSemiCondensed-SemiBold.ttf');
    final style = scale.figure.copyWith(fontWeight: FontWeight.w600);
    expect(
      width('IJ', style),
      closeTo(width('I', style) + width('J', style), 0.5),
    );
  });
}
