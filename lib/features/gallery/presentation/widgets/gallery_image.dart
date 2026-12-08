import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// Which rendition of a photo.
enum GalleryImageSize {
  /// The thumbnail, for grids (decoded small).
  thumb,

  /// The display rendition, for the viewer.
  display,
}

/// A gallery photo from the network, kept in the image cache under the
/// asset (not the URL, which is signed and changes), with a quiet tint
/// while it loads and a glyph if it cannot.
class GalleryImage extends StatelessWidget {
  /// Creates the image.
  const GalleryImage({
    required this.url,
    required this.cacheId,
    this.size = GalleryImageSize.thumb,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    super.key,
  });

  /// The rendition's URL (empty: not ready yet).
  final String url;

  /// A stable key, e.g. `asset-12`.
  final String cacheId;

  /// The rendition.
  final GalleryImageSize size;

  /// How it fills its box.
  final BoxFit fit;

  /// What the photo shows.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final placeholder = ColoredBox(color: c.surfaceAlt);
    if (url.isEmpty) {
      return ColoredBox(
        color: c.surfaceAlt,
        child: const Center(
          child: HIcon(HIcons.photo, tone: HTextTone.tertiary),
        ),
      );
    }
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return LayoutBuilder(
      builder: (context, box) => _image(
        context,
        // Thumbnails decode at the size they are drawn (never more).
        box.hasBoundedWidth ? (box.maxWidth * dpr).round() : null,
        placeholder,
      ),
    );
  }

  Widget _image(BuildContext context, int? px, Widget placeholder) {
    final c = context.h.colors;
    return Semantics(
      image: true,
      label: semanticLabel,
      child: CachedNetworkImage(
        imageUrl: url,
        cacheKey: '$cacheId-${size.name}',
        fit: fit,
        memCacheWidth: size == GalleryImageSize.thumb ? px : null,
        fadeInDuration: context.h.motion.fast,
        placeholder: (context, _) => size == GalleryImageSize.thumb
            ? placeholder
            : const Center(child: HSpinner(color: HPhotoViewer.ink)),
        errorWidget: (context, _, _) => size == GalleryImageSize.thumb
            ? ColoredBox(
                color: c.surfaceAlt,
                child: const Center(
                  child: HIcon(HIcons.photo, tone: HTextTone.tertiary),
                ),
              )
            : const Center(
                child: HIcon(HIcons.photo, color: HPhotoViewer.inkMuted),
              ),
      ),
    );
  }
}
