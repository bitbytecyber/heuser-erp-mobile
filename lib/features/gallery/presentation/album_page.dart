import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/album_bloc.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/widgets/gallery_image.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// An album: when, what it was, and its photos as a grid of thumbnails; a
/// photo opens the full-screen viewer at it. Reads [AlbumBloc].
class AlbumPage extends StatelessWidget {
  /// Creates the page.
  const AlbumPage({required this.title, required this.onPhoto, super.key});

  /// The album's title (from the list, so the bar never waits).
  final String title;

  /// Opens the viewer at a photo.
  final void Function(GalleryAlbum album, int index) onPhoto;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final bloc = context.read<AlbumBloc>();
    return BlocBuilder<AlbumBloc, AlbumState>(
      builder: (context, state) => HLargeTitleScaffold(
        title: switch (state) {
          AlbumReady(:final album) => album.title,
          _ => title,
        },
        refreshLabel: tr.common.loading,
        onRefresh: () async {
          bloc.add(const AlbumEvent.refreshed());
          await bloc.stream
              .firstWhere((s) => s is! AlbumReady || !s.refreshing)
              .timeout(
                const Duration(seconds: 15),
                onTimeout: () => bloc.state,
              );
        },
        children: switch (state) {
          AlbumLoading(:final summary) => [
            HSkeleton(
              enabled: true,
              child: _body(
                context,
                (summary ??
                        const GalleryAlbum(
                          id: 0,
                          description: 'A line about the album.',
                        ))
                    .copyWith(
                      assets: [
                        for (
                          var i = 0;
                          i < (summary?.mediaCount ?? 6).clamp(3, 9);
                          i++
                        )
                          MediaAsset(id: -i),
                      ],
                    ),
              ),
            ),
          ],
          AlbumFailed(:final failure) => [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.warning,
                tone: HTone.warning,
                title: tr.gallery.albumFailedTitle,
                message: failureMessage(failure, tr),
                actionLabel: tr.common.retry,
                onAction: () => bloc.add(const AlbumEvent.refreshed()),
              ),
            ),
          ],
          AlbumReady(:final album) => [_body(context, album)],
        },
      ),
    );
  }

  Widget _body(BuildContext context, GalleryAlbum a) {
    final t = Translations.of(context).gallery;
    final when = isoDateLabel(a.eventDate, 'EEEE d MMMM yyyy');
    final meta = [
      when,
      if ((a.categoryName ?? '').isNotEmpty) a.categoryName!,
    ].join(' · ');
    final photos = a.assets;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (meta.isNotEmpty) HText(meta, tone: HTextTone.secondary),
        if (a.description.isNotEmpty) ...[HSpace.gap2, HText(a.description)],
        HSpace.gap4,
        if (photos.isEmpty)
          HCard(
            elevation: HCardElevation.flat,
            child: HEmptyState(
              compact: true,
              icon: HIcons.photo,
              tone: HTone.neutral,
              title: t.noPhotosTitle,
              message: t.noPhotosMessage,
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: photos.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: HSpace.x1,
              crossAxisSpacing: HSpace.x1,
            ),
            itemBuilder: (context, i) {
              final p = photos[i];
              return HPressable(
                onPressed: () => onPhoto(a, i),
                semanticsLabel: p.caption.isEmpty
                    ? t.photoN(n: i + 1)
                    : p.caption,
                excludeChildSemantics: true,
                builder: (context, _) => ClipRRect(
                  borderRadius: HRadius.smAll,
                  child: GalleryImage(
                    url: p.isVideo ? p.posterUrl : p.thumbnailUrl,
                    cacheId: 'asset-${p.id}',
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
