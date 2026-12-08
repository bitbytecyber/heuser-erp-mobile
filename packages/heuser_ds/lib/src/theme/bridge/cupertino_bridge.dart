import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/theme/h_theme_data.dart';

/// Opacity of translucent bars (navigation and tab bars) so content blurs
/// through them.
const double kHBarOpacity = 0.86;

/// Derives a [CupertinoThemeData] from [HThemeData].
///
/// Cupertino is an engine here, not a style: its widgets bring iOS behaviour
/// (route physics, sheets, pickers, large titles), and every visible value is
/// copied from the H theme so nothing falls back to iOS system blue or greys.
/// Installed through `ThemeData.cupertinoOverrideTheme` in the Material
/// bridge, so any subtree under `HThemeScope` sees it.
CupertinoThemeData cupertinoThemeFrom(HThemeData h) {
  final c = h.colors;
  final t = h.type;
  TextStyle ink(TextStyle s) => s.copyWith(color: c.textPrimary);
  return CupertinoThemeData(
    brightness: c.brightness,
    primaryColor: c.brand,
    primaryContrastingColor: c.onBrand,
    barBackgroundColor: c.surface.withValues(alpha: kHBarOpacity),
    scaffoldBackgroundColor: c.surface,
    selectionHandleColor: c.brand,
    applyThemeToAll: true,
    textTheme: CupertinoTextThemeData(
      primaryColor: c.brand,
      textStyle: ink(t.bodyLg),
      actionTextStyle: t.titleMd.copyWith(color: c.brand),
      actionSmallTextStyle: t.titleSm.copyWith(color: c.brand),
      tabLabelTextStyle: t.labelSm.copyWith(color: c.textSecondary),
      navTitleTextStyle: ink(t.titleLg),
      navLargeTitleTextStyle: ink(t.largeTitle),
      navActionTextStyle: t.titleMd.copyWith(color: c.brand),
      pickerTextStyle: ink(t.picker),
      dateTimePickerTextStyle: ink(t.picker),
    ),
  );
}
