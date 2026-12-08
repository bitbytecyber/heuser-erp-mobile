import 'dart:ui' show FontFeature, FontWeight, TextLeadingDistribution;

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, immutable;
import 'package:flutter/painting.dart' show TextStyle;

/// Font families used by the system. [ui] and [display] are bundled inside
/// this package (OFL licensed). On Apple platforms UI text uses the system
/// font (SF Pro) instead of [ui] when [systemUiOnApple] is set: it is what
/// makes text feel native there, and it is not ours to bundle elsewhere.
/// [display] (Barlow) stays everywhere as the brand signature.
@immutable
class HFonts {
  /// Creates a font pair.
  const HFonts({
    this.ui = 'Manrope',
    this.display = 'BarlowSemiCondensed',
    this.systemUiOnApple = true,
  });

  /// Default pair.
  static const HFonts standard = HFonts();

  /// Body / labels / titles (variable weight 200–800).
  final String ui;

  /// Display and headline sizes (condensed, confident).
  final String display;

  /// Whether UI text uses SF Pro on iOS/macOS.
  final bool systemUiOnApple;

  /// The package the fonts are declared in.
  static const String package = 'heuser_ds';

  /// iOS system text face (SF Pro Text, sizes below 20).
  static const String systemText = 'CupertinoSystemText';

  /// iOS system display face (SF Pro Display, 20 and up).
  static const String systemDisplay = 'CupertinoSystemDisplay';

  /// Whether UI text currently renders in the system font.
  bool get usesSystemUi =>
      systemUiOnApple &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  /// Returns a copy with the given families replaced.
  HFonts copyWith({String? ui, String? display, bool? systemUiOnApple}) =>
      HFonts(
        ui: ui ?? this.ui,
        display: display ?? this.display,
        systemUiOnApple: systemUiOnApple ?? this.systemUiOnApple,
      );

  @override
  bool operator ==(Object other) =>
      other is HFonts &&
      other.ui == ui &&
      other.display == display &&
      other.systemUiOnApple == systemUiOnApple;

  @override
  int get hashCode => Object.hash(ui, display, systemUiOnApple);
}

/// SF Pro Text tracking by point size (Apple HIG), applied only when UI text
/// is the system font; Manrope keeps the scale's own spacing.
double _sfTracking(double size) => switch (size) {
  <= 11 => 0.07,
  <= 12 => 0,
  <= 13 => -0.08,
  <= 14 => -0.15,
  <= 15 => -0.24,
  <= 16 => -0.31,
  <= 17 => -0.41,
  _ => -0.45,
};

/// The type scale. Styles carry size, weight, line height and letter spacing
/// but **no colour**: colour is applied by `HText` from the colour scheme so
/// one scale serves every preset.
class HTypeScale {
  /// Builds the scale for a font pair.
  const HTypeScale({required this.fonts});

  /// Families this scale renders with.
  final HFonts fonts;

  /// OpenType features every bundled-font style carries. Standard
  /// ligatures are off: besides fi / fl, Manrope's `liga` turns "(c)" into
  /// "©", "->" into an arrow, "--" into a dash and " <3 " into a heart, and
  /// Barlow's joins "IJ" and "--". Server text (teacher replies, reasons,
  /// codes) must render exactly as typed. The system font on Apple
  /// platforms has no such ligatures and keeps its defaults.
  static const List<FontFeature> bundledFeatures = [
    FontFeature.disable('liga'),
  ];

  /// Bundled-font features plus tabular figures.
  static const List<FontFeature> _tabular = [
    ...bundledFeatures,
    FontFeature.tabularFigures(),
  ];

  TextStyle _display(double size, double height, {double spacing = -0.5}) =>
      TextStyle(
        fontFamily: fonts.display,
        package: HFonts.package,
        fontSize: size,
        fontWeight: FontWeight.w600,
        height: height,
        letterSpacing: spacing,
        leadingDistribution: TextLeadingDistribution.even,
        fontFeatures: bundledFeatures,
      );

  TextStyle _ui(
    double size,
    double height,
    FontWeight weight, {
    double spacing = 0,
  }) {
    if (fonts.usesSystemUi) {
      // System families must not carry a `package:` prefix, and must have
      // no fallback list: the engine resolves them by falling back to the
      // platform's system font (SF Pro), which a fallback would pre-empt.
      return TextStyle(
        fontFamily: size >= 20 ? HFonts.systemDisplay : HFonts.systemText,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: size >= 20 ? spacing : _sfTracking(size),
        leadingDistribution: TextLeadingDistribution.even,
      );
    }
    return TextStyle(
      fontFamily: fonts.ui,
      package: HFonts.package,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      leadingDistribution: TextLeadingDistribution.even,
      fontFeatures: bundledFeatures,
    );
  }

  /// 84 condensed, tabular — the one scoreboard figure on a screen (a
  /// student's overall attendance). Clamp its text scale where it sits.
  TextStyle get displayXl => _display(
    84,
    0.95,
    spacing: -1.5,
  ).copyWith(fontWeight: FontWeight.w700, fontFeatures: _tabular);

  /// 18 condensed, tabular — figures in a table and a title set in the
  /// display face at body size (scoreboard rows, the "now" class).
  TextStyle get figure =>
      _display(18, 1.25, spacing: 0).copyWith(fontFeatures: _tabular);

  /// 44/48 condensed — hero numbers and welcome screens.
  TextStyle get displayLg => _display(44, 1.08, spacing: -1);

  /// 36/40 condensed.
  TextStyle get displayMd => _display(36, 1.1, spacing: -0.8);

  /// 30/36 condensed.
  TextStyle get displaySm => _display(30, 1.15);

  /// 34/41 condensed — collapsing large navigation titles. The brand
  /// signature on every top-level screen.
  TextStyle get largeTitle => _display(34, 1.2, spacing: -0.6);

  /// 26/32 — page titles.
  TextStyle get headlineLg => _ui(26, 1.25, FontWeight.w700, spacing: -0.4);

  /// 22/28 — section titles.
  TextStyle get headlineMd => _ui(22, 1.27, FontWeight.w700, spacing: -0.3);

  /// 19/26.
  TextStyle get headlineSm => _ui(19, 1.3, FontWeight.w700, spacing: -0.2);

  /// 17/24 — card titles, app bar.
  TextStyle get titleLg => _ui(17, 1.4, FontWeight.w600);

  /// 15/22 — list tiles, buttons (large).
  TextStyle get titleMd => _ui(15, 1.45, FontWeight.w600);

  /// 13/18 — small titles, chips.
  TextStyle get titleSm => _ui(13, 1.4, FontWeight.w600, spacing: 0.1);

  /// 16/24 — long-form reading.
  TextStyle get bodyLg => _ui(16, 1.5, FontWeight.w400);

  /// 14/20 — default body.
  TextStyle get bodyMd => _ui(14, 1.45, FontWeight.w400);

  /// 12/16 — captions and helper text.
  TextStyle get bodySm => _ui(12, 1.35, FontWeight.w400);

  /// 14/20 — button labels.
  TextStyle get labelLg => _ui(14, 1.4, FontWeight.w600, spacing: 0.1);

  /// 12/16 — pills, tabs.
  TextStyle get labelMd => _ui(12, 1.35, FontWeight.w600, spacing: 0.3);

  /// 11/14 — overlines, uppercase meta.
  TextStyle get labelSm => _ui(11, 1.3, FontWeight.w600, spacing: 0.6);

  /// 21/28 — picker wheel rows.
  TextStyle get picker => _ui(21, 1.33, FontWeight.w400, spacing: -0.3);

  /// 13/18 tabular — references, amounts.
  TextStyle get mono => _ui(
    13,
    1.4,
    FontWeight.w500,
    spacing: 0.2,
  ).copyWith(fontFeatures: fonts.usesSystemUi ? const [] : bundledFeatures);
}
