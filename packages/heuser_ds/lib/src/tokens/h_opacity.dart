/// Emphasis steps applied as opacity to a role colour (never to a literal),
/// for secondary text on a fill that has no muted role of its own.
abstract final class HOpacity {
  /// Secondary text on a brand band (date, captions): still 4.5:1 on the
  /// default presets' `brandFill`, quieter than the figures it frames.
  static const double muted = 0.78;

  /// A second part beside a full-strength one on a band (a split bar's
  /// "left"); not for text.
  static const double half = 0.5;

  /// A third, quieter part on a band; not for text.
  static const double soft = 0.32;

  /// The faintest wash of a band's ink: a track, a chip behind a figure.
  static const double wash = 0.16;
}
