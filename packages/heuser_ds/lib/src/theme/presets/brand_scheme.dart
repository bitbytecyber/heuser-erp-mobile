import 'dart:math' as math;
import 'dart:ui' show Brightness, Color;

import 'package:flutter/painting.dart' show HSLColor;

import 'package:heuser_ds/src/theme/presets/h_preset.dart';
import 'package:heuser_ds/src/tokens/h_colors.dart';

/// Builds a whole preset from one primary colour.
///
/// Every brand role (fill, deeper shade, pastel tint, the text on it, the
/// focus ring, the dark-mode brand) and the neutral surfaces' faint tint
/// come from one primary colour, so a college changes its look by changing one hex
/// (`primary` in the backend `mobile_theme` payload). Status colours stay fixed so
/// an error never reads as branding. Every derived role is nudged until it
/// meets the contrast floors the preset tests enforce.
abstract final class HBrandScheme {
  static const _white = Color(0xFFFFFFFF);
  static const _black = Color(0xFF000000);

  /// A preset whose light and dark schemes derive from [primary].
  static HPreset preset({
    required String id,
    required String label,
    required Color primary,
    Color? accent,
    String description = '',
  }) => HPreset(
    id: id,
    label: label,
    description: description,
    light: light(primary, accent: accent),
    dark: dark(primary, accent: accent),
  );

  /// Light scheme: [primary] is the brand fill as given (darkened only if it
  /// would be unreadable as text on the page).
  static HColorScheme light(Color primary, {Color? accent}) {
    final surface = mix(const Color(0xFFFBFBFB), primary, 0.012);
    final brand = _until(primary, _black, (c) => contrast(c, surface) >= 4.5);
    final brandSoft = mix(brand, _white, 0.84);
    final brandStrong = _until(
      mix(brand, _black, 0.35),
      _black,
      (c) => contrast(c, brandSoft) >= 4.5,
    );
    final acc = _until(
      accent ?? _defaultAccent(brand),
      _black,
      (c) => contrast(_white, c) >= 4.5,
    );
    final accentSoft = mix(acc, _white, 0.86);
    final ink = mix(const Color(0xFF141416), brand, 0.06);
    return HColorScheme(
      brightness: Brightness.light,
      brand: brand,
      onBrand: _onFill(brand, ink),
      brandSoft: brandSoft,
      brandStrong: brandStrong,
      brandFill: brand,
      onBrandFill: _onFill(brand, ink),
      brandFillStrong: fillStrong(brand, _onFill(brand, ink)),
      onBrandAccent: bandAccent(acc, brand, _onFill(brand, ink)),
      accent: acc,
      onAccent: _onFill(acc, ink),
      accentSoft: accentSoft,
      surface: surface,
      surfaceAlt: mix(const Color(0xFFF4F4F5), brand, 0.02),
      surfaceRaised: _white,
      surfaceInverse: mix(const Color(0xFF1C1A1C), brand, 0.08),
      outline: mix(const Color(0xFFCACACE), brand, 0.04),
      outlineSoft: mix(const Color(0xFFDFDFE2), brand, 0.03),
      divider: mix(const Color(0xFFEDEDEF), brand, 0.02),
      textPrimary: ink,
      textSecondary: mix(const Color(0xFF4B4B52), brand, 0.04),
      textTertiary: const Color(0xFF8C8C93),
      textInverse: const Color(0xFFF2F1F2),
      success: const Color(0xFF2E7D5B),
      onSuccess: _white,
      successSoft: const Color(0xFFD7F0E4),
      warning: const Color(0xFF8F5A00),
      onWarning: _white,
      warningSoft: const Color(0xFFFBEFD5),
      danger: const Color(0xFFB3261E),
      onDanger: _white,
      dangerSoft: const Color(0xFFF9DEDC),
      info: const Color(0xFF2A5C9A),
      onInfo: _white,
      infoSoft: const Color(0xFFDCE8F7),
      heroGradientStart: brandSoft,
      heroGradientEnd: accentSoft,
      overlay: ink.withAlpha(140),
      shimmerBase: mix(const Color(0xFFEDEDEF), brand, 0.02),
      shimmerHighlight: _white,
      navIndicator: brand,
      focusRing: mix(brand, _white, 0.55),
    );
  }

  /// Dark scheme: near-black surfaces with a faint brand tint (never navy),
  /// and a light tone of [primary] as the brand.
  static HColorScheme dark(Color primary, {Color? accent}) {
    final surface = mix(const Color(0xFF121113), primary, 0.05);
    final raised = mix(const Color(0xFF242124), primary, 0.08);
    final brand = _until(
      mix(primary, _white, 0.6),
      _white,
      (c) => contrast(c, raised) >= 4.5,
    );
    final brandSoft = mix(surface, primary, 0.38);
    final brandStrong = _until(
      mix(primary, _white, 0.85),
      _white,
      (c) => contrast(c, brandSoft) >= 4.5,
    );
    final acc = _until(
      mix(accent ?? _defaultAccent(primary), _white, 0.45),
      _white,
      (c) => contrast(c, raised) >= 4.5,
    );
    const ink = Color(0xFFF2F0F1);
    // The header band stays a deep, saturated primary (the pale [brand]
    // would glare on a near-black screen), dark enough for white text.
    final brandFill = _until(
      mix(primary, _black, 0.15),
      _black,
      (c) => contrast(_white, c) >= 4.5,
    );
    return HColorScheme(
      brightness: Brightness.dark,
      brand: brand,
      onBrand: _onFill(brand, mix(primary, _black, 0.55)),
      brandSoft: brandSoft,
      brandStrong: brandStrong,
      brandFill: brandFill,
      onBrandFill: _white,
      brandFillStrong: fillStrong(brandFill, _white),
      onBrandAccent: bandAccent(
        accent ?? _defaultAccent(primary),
        brandFill,
        _white,
      ),
      accent: acc,
      onAccent: _onFill(acc, mix(acc, _black, 0.75)),
      accentSoft: mix(surface, accent ?? _defaultAccent(primary), 0.4),
      surface: surface,
      surfaceAlt: mix(const Color(0xFF1B191B), primary, 0.06),
      surfaceRaised: raised,
      surfaceInverse: const Color(0xFFF2F0F1),
      outline: mix(const Color(0xFF4A464A), primary, 0.08),
      outlineSoft: mix(const Color(0xFF353235), primary, 0.06),
      divider: mix(const Color(0xFF2A272A), primary, 0.05),
      textPrimary: ink,
      textSecondary: const Color(0xFFC8C3C6),
      textTertiary: const Color(0xFF8F898D),
      textInverse: mix(const Color(0xFF141416), primary, 0.06),
      success: const Color(0xFF8FD6B4),
      onSuccess: const Color(0xFF0F2E21),
      successSoft: const Color(0xFF1F4D3A),
      warning: const Color(0xFFF2C96B),
      onWarning: const Color(0xFF3A2A05),
      warningSoft: const Color(0xFF5A4312),
      danger: const Color(0xFFF2B8B5),
      onDanger: const Color(0xFF601410),
      dangerSoft: const Color(0xFF8C1D18),
      info: const Color(0xFF9EC2F0),
      onInfo: const Color(0xFF0C2240),
      infoSoft: const Color(0xFF1E3A5F),
      heroGradientStart: raised,
      heroGradientEnd: brandSoft,
      overlay: const Color(0x99000000),
      shimmerBase: raised,
      shimmerHighlight: mix(raised, _white, 0.08),
      navIndicator: brand,
      focusRing: primary,
    );
  }

  /// The deeper step of a band [fill]: moved away from its ink [onFill]
  /// until the ink reads on it at 4.5:1 (it always does on [fill] already).
  static Color fillStrong(Color fill, Color onFill) {
    final away = onFill.computeLuminance() > 0.5 ? _black : _white;
    return _until(
      mix(fill, away, 0.28),
      away,
      (c) => contrast(onFill, c) >= 4.5,
    );
  }

  /// [accent] lifted towards the band's ink until it reads as small text
  /// (4.5:1) on both the band [fill] and its [fillStrong] step: the warm
  /// highlight for ticks and times on a header band. Falls back to [onFill]
  /// when no tint of [accent] can reach that.
  static Color bandAccent(Color accent, Color fill, Color onFill) {
    final strong = fillStrong(fill, onFill);
    final toward = onFill.computeLuminance() > 0.5 ? _white : _black;
    bool reads(Color c) =>
        contrast(c, fill) >= 4.5 && contrast(c, strong) >= 4.5;
    // Keep the hue, make it a bright pastel (apricot from Heuser's accent)
    // on dark bands or a deep tone on pale ones, then nudge until it reads.
    final hsl = HSLColor.fromColor(accent);
    final start = hsl
        .withSaturation(math.max(hsl.saturation, 0.9))
        .withLightness(toward == _white ? 0.8 : 0.25)
        .toColor();
    final warm = _until(start, toward, reads);
    // A mid-tone band leaves no room for a tint: fall back to its own ink.
    return reads(warm) ? warm : onFill;
  }

  /// A warm partner hue for presets that do not name an accent.
  static Color _defaultAccent(Color c) {
    final r = c.r;
    final g = c.g;
    final b = c.b;
    // Rotate the hue ~35° towards amber; keeps institutional colours sober.
    return _rgb(
      math.min(1, r * 0.85 + 0.20),
      math.min(1, g * 0.9 + r * 0.25 + 0.05),
      math.min(1, b * 0.6),
    );
  }

  static Color _onFill(Color fill, Color darkInk) =>
      contrast(_white, fill) >= 4.5 ? _white : darkInk;

  /// Moves [c] towards [target] in small steps until [ok] holds.
  static Color _until(Color c, Color target, bool Function(Color) ok) {
    var out = c;
    for (var i = 0; i < 20 && !ok(out); i++) {
      out = mix(out, target, 0.08);
    }
    return out;
  }

  /// [a] blended with [b] by [t] (0 = a, 1 = b), opaque, rounded to 8-bit
  /// channels so it survives a hex round trip.
  static Color mix(Color a, Color b, double t) =>
      _rgb(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t);

  static Color _rgb(double r, double g, double b) => Color.fromARGB(
    255,
    (r.clamp(0, 1) * 255).round(),
    (g.clamp(0, 1) * 255).round(),
    (b.clamp(0, 1) * 255).round(),
  );

  /// WCAG contrast ratio between two opaque colours.
  static double contrast(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }
}
