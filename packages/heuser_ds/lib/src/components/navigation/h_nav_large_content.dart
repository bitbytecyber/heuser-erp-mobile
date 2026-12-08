import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// The large content viewer's bubble: a tab's icon and label at the user's
/// full text size, centred over the screen while the tab is long-pressed.
class HNavLargeContent extends StatelessWidget {
  /// Creates the bubble.
  const HNavLargeContent({required this.icon, required this.label, super.key});

  /// Glyph.
  final IconData icon;

  /// Label, shown in full.
  final String label;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: HSpace.x16 * 4),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surfaceRaised,
          borderRadius: HRadius.lgAll,
          border: Border.all(color: c.outlineSoft),
          // Dark: the outline alone; a shadow there reads as a light halo.
          boxShadow: c.isDark ? const [] : h.elevation.floating,
        ),
        child: Padding(
          padding: const EdgeInsets.all(HSpace.x6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HIcon(icon, size: HIconSize.xl, color: c.textPrimary),
              HSpace.gap2,
              HText(label, style: HTextStyle.titleLg, align: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
