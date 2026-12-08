import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// The digital ID card in the band language, for any card holder: a
/// `brandFill` card with the photo (or initials), the name, the ID line in
/// the figure face, up to a few quiet lines (class, department, campus),
/// and the barcode on its white scanning panel ([barcodeMissing] when the
/// office has not issued one). [large] is the "show at the gate" size. The
/// student card and the staff card both draw it.
class IdCardFaceView extends StatelessWidget {
  /// Creates the card.
  const IdCardFaceView({
    required this.name,
    required this.idLine,
    required this.lines,
    required this.code,
    required this.barcodeMissing,
    this.photoUrl,
    this.barcodeSvg,
    this.large = false,
    this.onTap,
    this.semanticsLabel,
    super.key,
  });

  /// The holder's name.
  final String name;

  /// "Student ID 2026000021", "Staff 0042".
  final String idLine;

  /// Quiet lines under the ID (empty ones are skipped).
  final List<String> lines;

  /// The barcode's value.
  final String code;

  /// Shown instead of the barcode when there is none.
  final String barcodeMissing;

  /// The photo, when on file.
  final String? photoUrl;

  /// The barcode as SVG.
  final String? barcodeSvg;

  /// The full-screen size.
  final bool large;

  /// Opens the gate view.
  final VoidCallback? onTap;

  /// What a tap does, for screen readers.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final muted = c.onBrandFill.withValues(alpha: HOpacity.muted);
    final url = photoUrl;
    final svg = barcodeSvg;
    final face = DecoratedBox(
      decoration: BoxDecoration(
        color: c.brandFill,
        borderRadius: HRadius.lgAll,
      ),
      child: Padding(
        padding: EdgeInsets.all(large ? HSpace.x6 : HSpace.x4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                HAvatar(
                  name: name,
                  size: large ? HAvatarSize.xl : HAvatarSize.lg,
                  image: url != null && url.startsWith('http')
                      ? CachedNetworkImageProvider(url)
                      : null,
                ),
                HSpace.hgap3,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HText(
                        name,
                        style: large
                            ? HTextStyle.headlineMd
                            : HTextStyle.titleLg,
                        color: c.onBrandFill,
                      ),
                      // Shrunk to one line, never broken: a wrapped ID
                      // ("202600000 / 2") reads as the wrong number.
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: HText(
                          idLine,
                          style: HTextStyle.figure,
                          color: c.onBrandFill,
                          weight: FontWeight.w700,
                          tabular: true,
                          maxLines: 1,
                        ),
                      ),
                      for (final l in lines)
                        if (l.trim().isNotEmpty)
                          HText(l, style: HTextStyle.bodySm, color: muted),
                    ],
                  ),
                ),
              ],
            ),
            HSpace.gap4,
            if (svg != null && svg.isNotEmpty)
              HBarcode(svg: svg, value: code, height: large ? 120 : 64)
            else
              HText(barcodeMissing, style: HTextStyle.bodySm, color: muted),
          ],
        ),
      ),
    );
    if (onTap == null) return face;
    return HPressable(
      onPressed: onTap,
      semanticsLabel: semanticsLabel,
      pressedScale: 0.98,
      builder: (context, _) => face,
    );
  }
}
