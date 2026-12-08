import 'dart:ui' show FontFeature;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

void main() {
  const scale = HTypeScale(fonts: HFonts.standard);

  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('iOS: UI text is SF Pro, display stays Barlow', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(scale.bodyMd.fontFamily, HFonts.systemText);
    expect(scale.titleLg.letterSpacing, -0.41);
    expect(scale.headlineLg.fontFamily, HFonts.systemDisplay);
    expect(scale.bodyMd.fontFamilyFallback, isNull);
    expect(scale.largeTitle.fontFamily, contains('BarlowSemiCondensed'));
    expect(scale.displayLg.fontFamily, contains('BarlowSemiCondensed'));
  });

  test('Android: UI text stays Manrope', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(scale.bodyMd.fontFamily, contains('Manrope'));
    expect(scale.titleLg.letterSpacing, 0);
  });

  test('opting out keeps Manrope on iOS', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    const custom = HTypeScale(fonts: HFonts(systemUiOnApple: false));
    expect(custom.bodyMd.fontFamily, contains('Manrope'));
  });

  test('displayXl is the condensed face with tabular figures', () {
    expect(scale.displayXl.fontFamily, contains('BarlowSemiCondensed'));
    expect(scale.displayXl.fontSize, 84);
    expect(
      scale.displayXl.fontFeatures,
      contains(const FontFeature.tabularFigures()),
    );
  });

  test('figure is the condensed face at body size, tabular', () {
    expect(scale.figure.fontFamily, contains('BarlowSemiCondensed'));
    expect(scale.figure.fontSize, 18);
    expect(
      scale.figure.fontFeatures,
      contains(const FontFeature.tabularFigures()),
    );
  });
}
