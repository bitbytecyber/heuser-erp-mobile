import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// A scannable barcode (an SVG from the server) on a white panel with a
/// quiet zone on every side, and its value printed under it.
///
/// The panel is white and the ink black in every preset and in dark mode:
/// gate scanners read dark bars on a light ground, so this is the one
/// surface that deliberately ignores the theme's colour roles.
class HBarcode extends StatelessWidget {
  /// Creates the panel.
  const HBarcode({
    required this.svg,
    required this.value,
    this.height = 72,
    super.key,
  });

  /// The barcode as SVG markup (black bars; any background).
  final String svg;

  /// The encoded value, printed under the bars and read by screen readers.
  final String value;

  /// Bar height.
  final double height;

  /// Makes a print-oriented SVG drawable by flutter_svg: python-barcode emits
  /// millimetre units, a DOCTYPE and no viewBox, which renders blank. Units
  /// are dropped (one user unit per mm) and a viewBox is added from the
  /// document's width and height so the bars scale to the panel.
  @visibleForTesting
  static String normalizeSvg(String raw) {
    var s = raw
        .replaceAll(RegExp(r'<\?xml[^>]*\?>'), '')
        .replaceAll(RegExp('<!DOCTYPE[^>]*>', dotAll: true), '')
        .replaceAllMapped(RegExp(r'(\d+(?:\.\d+)?)mm'), (m) => m.group(1)!);
    final root = RegExp(r'<svg\b[^>]*>').firstMatch(s);
    if (root != null && !root.group(0)!.contains('viewBox')) {
      final tag = root.group(0)!;
      final w = RegExp(r'width="([\d.]+)"').firstMatch(tag)?.group(1);
      final hgt = RegExp(r'height="([\d.]+)"').firstMatch(tag)?.group(1);
      if (w != null && hgt != null) {
        s = s.replaceFirst(
          tag,
          tag.replaceFirst('<svg', '<svg viewBox="0 0 $w $hgt"'),
        );
      }
    }
    return s;
  }

  /// Scanner ground and ink (fixed on purpose, see the class doc).
  static const _paper = Color(0xFFFFFFFF);
  static const _ink = Color(0xFF000000);

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    return Semantics(
      label: value,
      image: true,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _paper,
          borderRadius: HRadius.smAll,
          border: Border.all(color: h.colors.outlineSoft),
        ),
        child: Padding(
          // Quiet zone: scanners need clear space beside the bars.
          padding: const EdgeInsets.symmetric(
            horizontal: HSpace.x6,
            vertical: HSpace.x3,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: height,
                width: double.infinity,
                child: SvgPicture.string(normalizeSvg(svg), fit: BoxFit.fill),
              ),
              HSpace.gap1,
              HText(value, style: HTextStyle.mono, color: _ink, maxLines: 1),
            ],
          ),
        ),
      ),
    );
  }
}
