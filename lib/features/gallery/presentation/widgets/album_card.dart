import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/widgets/gallery_image.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// An album in the gallery list: its cover, title, and when and how many
/// photos. Opens the album.
class AlbumCard extends StatelessWidget {
  /// Creates the card.
  const AlbumCard({required this.album, required this.onOpen, super.key});

  /// The album.
  final GalleryAlbum album;

  /// Opens it.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).gallery;
    final a = album;
    final when = isoDateLabel(a.eventDate, 'd MMM yyyy');
    final meta = [
      when,
      t.photos(n: a.mediaCount),
    ].where((s) => s.isNotEmpty).join(' · ');
    return HPressable(
      onPressed: onOpen,
      semanticsLabel: [a.title, meta].join(', '),
      excludeChildSemantics: true,
      builder: (context, _) => HCard(
        elevation: HCardElevation.flat,
        padding: EdgeInsets.zero,
        clip: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: GalleryImage(
                url: a.coverThumbnailUrl,
                cacheId: 'asset-${a.coverAsset ?? 'album-${a.id}'}',
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(HSpace.x3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if ((a.categoryName ?? '').isNotEmpty)
                    HText(
                      a.categoryName!,
                      style: HTextStyle.labelSm,
                      tone: HTextTone.brand,
                    ),
                  HText(a.title, style: HTextStyle.titleSm),
                  HText(
                    meta,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
