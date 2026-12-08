import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

double _c(Color a, Color b) => HBrandScheme.contrast(a, b);

void main() {
  // Real college colours plus awkward ones an admin might type.
  const primaries = {
    'heuser maroon': Color(0xFF881A21),
    'heuser red': Color(0xFFDA2A35),
    'royal blue': Color(0xFF2A5C9A),
    'forest green': Color(0xFF1F6B3A),
    'pale yellow': Color(0xFFFFE680),
    'near white': Color(0xFFF4F4F4),
    'near black': Color(0xFF0A0A0A),
  };

  for (final MapEntry(key: name, value: primary) in primaries.entries) {
    group(name, () {
      final preset = HBrandScheme.preset(
        id: 'p',
        label: name,
        primary: primary,
      );
      for (final s in [preset.light, preset.dark]) {
        test('${s.brightness.name} meets the contrast floors', () {
          for (final surface in [s.surface, s.surfaceAlt, s.surfaceRaised]) {
            expect(_c(s.textPrimary, surface), greaterThanOrEqualTo(4.5));
            expect(_c(s.textSecondary, surface), greaterThanOrEqualTo(4.5));
          }
          expect(_c(s.onBrand, s.brand), greaterThanOrEqualTo(4.5));
          expect(_c(s.onBrandFill, s.brandFill), greaterThanOrEqualTo(4.5));
          expect(
            _c(s.onBrandFill, s.brandFillStrong),
            greaterThanOrEqualTo(4.5),
          );
          expect(_c(s.onBrandAccent, s.brandFill), greaterThanOrEqualTo(4.5));
          expect(
            _c(s.onBrandAccent, s.brandFillStrong),
            greaterThanOrEqualTo(4.5),
          );
          expect(_c(s.onAccent, s.accent), greaterThanOrEqualTo(4.5));
          expect(_c(s.brandStrong, s.brandSoft), greaterThanOrEqualTo(4.5));
          expect(_c(s.brand, s.surface), greaterThanOrEqualTo(3));
          expect(
            _c(s.textInverse, s.surfaceInverse),
            greaterThanOrEqualTo(4.5),
          );
        });
      }
    });
  }

  test('the header band fill stays a deep primary in dark', () {
    final p = HBrandScheme.preset(
      id: 'p',
      label: 'p',
      primary: const Color(0xFF881A21),
    );
    expect(p.light.brandFill, p.light.brand);
    expect(p.light.onBrandFill, p.light.onBrand);
    expect(p.dark.onBrandFill, const Color(0xFFFFFFFF));
    // Darker than the pale dark-mode brand, not a tint of it.
    expect(
      p.dark.brandFill.computeLuminance(),
      lessThan(p.dark.brand.computeLuminance()),
    );
  });

  test('a readable primary is used exactly as the light brand', () {
    expect(
      HBrandScheme.light(const Color(0xFF881A21)).brand,
      const Color(0xFF881A21),
    );
    expect(kHeuserClassic.light.brand, kHeuserPrimary);
  });

  test('mobile_theme `primary` rebuilds a preset from one colour', () {
    final theme = MobileThemeCodec.decode({
      'active_preset': 'heuser_classic',
      'presets': [
        {
          'id': 'heuser_classic',
          'primary': '#DA2A35',
          'light': {'accent': '#123456'},
        },
      ],
    });
    final p = theme.presetById('heuser_classic')!;
    expect(p.light.brand, HBrandScheme.light(const Color(0xFFDA2A35)).brand);
    expect(p.dark.brand, HBrandScheme.dark(const Color(0xFFDA2A35)).brand);
    expect(p.light.accent, const Color(0xFF123456), reason: 'override wins');
    expect(p.label, 'Heuser Classic');
  });

  test('an invalid `primary` keeps the built-in preset', () {
    final theme = MobileThemeCodec.decode({
      'presets': [
        {'id': 'heuser_classic', 'primary': 'maroon'},
      ],
    });
    expect(theme.presetById('heuser_classic')!.light.brand, kHeuserPrimary);
  });
}
