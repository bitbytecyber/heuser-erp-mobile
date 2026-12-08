import 'dart:ui' show Color;

import 'package:heuser_ds/src/theme/presets/brand_scheme.dart';
import 'package:heuser_ds/src/theme/presets/h_preset.dart';
import 'package:heuser_ds/src/tokens/h_colors.dart';

/// Heuser's primary colour (heusercollege.com, maroon). Change this one value,
/// or send `primary` for this preset in the backend `mobile_theme`, and every
/// brand role in light and dark follows.
const Color kHeuserPrimary = Color(0xFF881A21);

/// The default preset, derived from [kHeuserPrimary] with Heuser's apricot
/// partner as the accent.
final HPreset kHeuserClassic = HBrandScheme.preset(
  id: 'heuser_classic',
  label: 'Heuser Classic',
  description: 'Heuser maroon on clean, warm-neutral surfaces.',
  primary: kHeuserPrimary,
  accent: const Color(0xFFA85A1E),
);

/// Light scheme of [kHeuserClassic].
final HColorScheme kHeuserClassicLight = kHeuserClassic.light;

/// Dark scheme of [kHeuserClassic].
final HColorScheme kHeuserClassicDark = kHeuserClassic.dark;
