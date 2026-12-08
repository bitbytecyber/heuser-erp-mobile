import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/photo_download_cubit.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/widgets/gallery_image.dart';

/// An album's photos full screen ([HPhotoViewer]): swipe, pinch and
/// double-tap to zoom, and Download (the original, to save or share).
/// Reads [PhotoDownloadCubit].
class PhotoViewerPage extends StatelessWidget {
  /// Creates the page.
  const PhotoViewerPage({
    required this.album,
    required this.initialIndex,
    super.key,
  });

  /// The album.
  final GalleryAlbum album;

  /// The photo to open at.
  final int initialIndex;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.gallery;
    final photos = album.assets;
    final download = context.watch<PhotoDownloadCubit>().state;
    return BlocListener<PhotoDownloadCubit, PhotoDownload>(
      listenWhen: (a, b) => a.seq != b.seq,
      listener: (context, s) => HToast.error(
        context,
        s.failure != null ? failureMessage(s.failure!, tr) : t.couldNotOpen,
      ),
      child: HPhotoViewer(
        count: photos.length,
        initialIndex: initialIndex.clamp(
          0,
          photos.isEmpty ? 0 : photos.length - 1,
        ),
        closeLabel: tr.common.close,
        counterLabel: (p, n) => t.counter(p: p, n: n),
        captionOf: (i) {
          final p = photos[i];
          return p.isVideo
              ? [p.caption, t.videoOnWeb].where((s) => s.isNotEmpty).join(' · ')
              : p.caption;
        },
        itemBuilder: (context, i) {
          final p = photos[i];
          final ratio = (p.width ?? 0) > 0 && (p.height ?? 0) > 0
              ? p.width! / p.height!
              : 3 / 2;
          return AspectRatio(
            aspectRatio: ratio,
            child: GalleryImage(
              url: p.isVideo
                  ? p.posterUrl
                  : (p.displayUrl.isNotEmpty ? p.displayUrl : p.thumbnailUrl),
              cacheId: 'asset-${p.id}',
              size: GalleryImageSize.display,
              fit: BoxFit.contain,
              semanticLabel: p.altText.isNotEmpty ? p.altText : p.caption,
            ),
          );
        },
        actions: [
          HPhotoAction(
            icon: HIcons.download,
            label: t.download,
            busy: download.busy != null,
            onPressed: (i) =>
                context.read<PhotoDownloadCubit>().download(photos[i].id),
          ),
        ],
      ),
    );
  }
}
