import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/albums_bloc.dart';
import 'package:heuser_erp_mobile/features/gallery/presentation/widgets/album_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';

/// Gallery (web `/student/gallery`): the college's albums shared with the
/// student, newest first, searchable by title and year. Reads
/// [AlbumsBloc].
class GalleryPage extends StatelessWidget {
  /// Creates the page.
  const GalleryPage({required this.onOpen, this.clock, super.key});

  /// Opens an album.
  final ValueChanged<GalleryAlbum> onOpen;

  /// This year, for the year chips (tests).
  final DateTime Function()? clock;

  static const _placeholder = [
    GalleryAlbum(
      id: 1,
      title: 'An album title',
      eventDate: '2026-11-12',
      mediaCount: 6,
    ),
    GalleryAlbum(
      id: 2,
      title: 'Another album',
      eventDate: '2026-10-17',
      mediaCount: 5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<AlbumsBloc>();
    return BlocListener<AlbumsBloc, AlbumsState>(
      listenWhen: (a, b) =>
          a is AlbumsReady &&
          a.refreshing &&
          b is AlbumsReady &&
          b.failure != null,
      listener: (context, _) => HToast.error(context, t.student.refreshFailed),
      child: BlocBuilder<AlbumsBloc, AlbumsState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.gallery.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const AlbumsEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! AlbumsReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            AlbumsRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            AlbumsFailed(:final failure) when failure is ModuleDisabled => [
              _off(context),
            ],
            _ => [
              _filters(context, state),
              HSpace.gap4,
              _content(context, state),
            ],
          },
        ),
      ),
    );
  }

  Widget _filters(BuildContext context, AlbumsState state) {
    final t = Translations.of(context).gallery;
    final bloc = context.read<AlbumsBloc>();
    final year = switch (state) {
      AlbumsLoading(:final filter) ||
      AlbumsReady(:final filter) ||
      AlbumsFailed(:final filter) => filter.year,
      AlbumsRestricted() => null,
    };
    final now = (clock ?? DateTime.now)().year;
    void pick(int? y) {
      unawaited(HHaptics.selection());
      bloc.add(AlbumsEvent.yearChanged(y));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HTextField(
          hint: t.searchHint,
          leadingIcon: HIcons.search,
          autocorrect: false,
          onChanged: (q) => bloc.add(AlbumsEvent.searched(q)),
        ),
        HSpace.gap3,
        Wrap(
          spacing: HSpace.x2,
          runSpacing: HSpace.x2,
          children: [
            HChip(t.allYears, selected: year == null, onTap: () => pick(null)),
            for (final y in [now, now - 1, now - 2])
              HChip(
                '$y',
                selected: year == y,
                onTap: () => pick(year == y ? null : y),
              ),
          ],
        ),
      ],
    );
  }

  Widget _content(BuildContext context, AlbumsState state) {
    final tr = Translations.of(context);
    final t = tr.gallery;
    final bloc = context.read<AlbumsBloc>();
    return switch (state) {
      AlbumsLoading() || AlbumsRestricted() => HSkeleton(
        enabled: true,
        child: _grid(_placeholder),
      ),
      AlbumsFailed(:final failure) => HCard(
        elevation: HCardElevation.flat,
        child: HEmptyState(
          compact: true,
          icon: HIcons.warning,
          tone: HTone.warning,
          title: t.loadFailedTitle,
          message: failureMessage(failure, tr),
          actionLabel: tr.common.retry,
          onAction: () => bloc.add(const AlbumsEvent.refreshed()),
        ),
      ),
      AlbumsReady(
        :final albums,
        :final count,
        :final filter,
        :final loadingMore,
      ) =>
        albums.isEmpty
            ? HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.gallery,
                  tone: HTone.neutral,
                  title: filter.search.isEmpty && filter.year == null
                      ? t.emptyTitle
                      : t.noMatches,
                  message: filter.search.isEmpty && filter.year == null
                      ? t.emptyMessage
                      : null,
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _grid(albums),
                  if (albums.length < count) ...[
                    HSpace.gap3,
                    HButton.tonal(
                      label: t.showMore,
                      loading: loadingMore,
                      onPressed: loadingMore
                          ? null
                          : () => bloc.add(const AlbumsEvent.moreRequested()),
                    ),
                  ],
                ],
              ),
    };
  }

  /// Two albums a row (covers stay sharp at thumbnail size); one a row
  /// from 1.35x text, so titles have room.
  Widget _grid(List<GalleryAlbum> albums) => Builder(
    builder: (context) {
      final perRow = MediaQuery.textScalerOf(context).scale(1) > 1.35 ? 1 : 2;
      final rows = <Widget>[];
      for (var i = 0; i < albums.length; i += perRow) {
        if (i > 0) rows.add(HSpace.gap3);
        rows.add(
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var j = i; j < i + perRow; j++) ...[
                if (j > i) HSpace.hgap3,
                Expanded(
                  child: j < albums.length
                      ? AlbumCard(
                          album: albums[j],
                          onOpen: () => onOpen(albums[j]),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rows,
      );
    },
  );

  Widget _off(BuildContext context) {
    final t = Translations.of(context).gallery;
    return HCard(
      elevation: HCardElevation.flat,
      child: HEmptyState(
        compact: true,
        icon: HIcons.lock,
        tone: HTone.neutral,
        title: t.offTitle,
        message: t.offMessage,
      ),
    );
  }
}
