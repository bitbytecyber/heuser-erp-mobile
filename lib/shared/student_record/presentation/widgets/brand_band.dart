import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// The Scorecard band: a `brandFill` block under the status bar with
/// rounded bottom corners, status-bar glyphs in its own ink. Today's
/// scoreboard and the Timetable's week header both sit in one.
class BrandBand extends StatelessWidget {
  /// Creates the band.
  const BrandBand({required this.child, super.key});

  /// Content, padded below the status bar.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final top = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: c.onBrandFill.computeLuminance() > 0.5
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.brandFill,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(HRadius.xl),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            HSpace.x5,
            top + HSpace.x3,
            HSpace.x5,
            HSpace.x5,
          ),
          child: child,
        ),
      ),
    );
  }
}
