import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart';

part 'album_bloc.freezed.dart';

/// Events of [AlbumBloc].
@freezed
sealed class AlbumEvent with _$AlbumEvent {
  /// First load: the cached album (if any), then the network.
  const factory AlbumEvent.started() = AlbumStarted;

  /// Pull to refresh or retry.
  const factory AlbumEvent.refreshed() = AlbumRefreshed;
}

/// State of [AlbumBloc].
@freezed
sealed class AlbumState with _$AlbumState {
  /// Nothing cached yet; [summary] is the list's copy, shown meanwhile.
  const factory AlbumState.loading({GalleryAlbum? summary}) = AlbumLoading;

  /// The album with its photos.
  const factory AlbumState.ready({
    required GalleryAlbum album,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = AlbumReady;

  /// The first load failed (`NotFound` once it is no longer shared).
  const factory AlbumState.failure(Failure failure, {GalleryAlbum? summary}) =
      AlbumFailed;
}

/// One album and its photos, cache first.
class AlbumBloc extends Bloc<AlbumEvent, AlbumState> {
  /// Creates the bloc for album [_id]; [summary] from the list, if known.
  AlbumBloc(
    this._repo, {
    required this._id,
    required this._userId,
    GalleryAlbum? summary,
  }) : super(AlbumState.loading(summary: summary)) {
    // restartable: a refresh supersedes a load still in flight.
    on<AlbumStarted>(_onStarted, transformer: restartable());
    on<AlbumRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
  }

  final GalleryRepository _repo;
  final int _id;
  final int _userId;

  GalleryAlbum? get _summary => switch (state) {
    AlbumLoading(:final summary) => summary,
    AlbumFailed(:final summary) => summary,
    AlbumReady(:final album) => album,
  };

  Future<void> _onStarted(AlbumStarted e, Emitter<AlbumState> emit) async {
    final cached = await _repo.cachedAlbum(_id, userId: _userId);
    if (emit.isDone) return;
    if (cached != null) emit(AlbumState.ready(album: cached, refreshing: true));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<AlbumState> emit) async {
    final s = state;
    if (s is AlbumReady && !s.refreshing) {
      emit(AlbumState.ready(album: s.album, refreshing: true));
    }
    if (s is AlbumFailed) emit(AlbumState.loading(summary: _summary));
    final r = await _repo.album(_id, userId: _userId);
    if (emit.isDone) return;
    final now = state;
    emit(
      r.fold(
        (f) => now is AlbumReady
            ? AlbumState.ready(album: now.album, failure: f)
            : AlbumState.failure(f, summary: _summary),
        (a) => AlbumState.ready(album: a),
      ),
    );
  }
}
