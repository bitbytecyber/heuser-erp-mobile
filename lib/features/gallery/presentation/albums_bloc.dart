import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/gallery/data/models/gallery_album.dart';
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'albums_bloc.freezed.dart';

/// What the album list is filtered by.
typedef AlbumFilter = ({String search, int? year});

/// Events of [AlbumsBloc].
@freezed
sealed class AlbumsEvent with _$AlbumsEvent {
  /// First load: the cached first page (if any), then the network.
  const factory AlbumsEvent.started() = AlbumsStarted;

  /// Pull to refresh or retry: the first page for the filter again.
  const factory AlbumsEvent.refreshed() = AlbumsRefreshed;

  /// The search text changed (debounced here).
  const factory AlbumsEvent.searched(String query) = AlbumsSearched;

  /// The year changed (`null`: every year).
  const factory AlbumsEvent.yearChanged(int? year) = AlbumsYearChanged;

  /// The end of the grid was reached.
  const factory AlbumsEvent.moreRequested() = AlbumsMoreRequested;
}

/// State of [AlbumsBloc].
@freezed
sealed class AlbumsState with _$AlbumsState {
  /// The first page for [filter] is on its way and nothing is shown.
  const factory AlbumsState.loading({
    @Default((search: '', year: null)) AlbumFilter filter,
  }) = AlbumsLoading;

  /// Albums for [filter] ([count] in all).
  const factory AlbumsState.ready({
    required List<GalleryAlbum> albums,
    required int count,
    @Default((search: '', year: null)) AlbumFilter filter,
    @Default(false) bool refreshing,
    @Default(false) bool loadingMore,
    Failure? failure,
  }) = AlbumsReady;

  /// The first page failed (`ModuleDisabled` when the gallery is off).
  const factory AlbumsState.failure(
    Failure failure, {
    @Default((search: '', year: null)) AlbumFilter filter,
  }) = AlbumsFailed;

  /// The portal is closed by a Restriction (as on the web).
  const factory AlbumsState.restricted(Restriction restriction) =
      AlbumsRestricted;
}

/// The gallery's albums, cache first, searchable by title and year, paged.
class AlbumsBloc extends Bloc<AlbumsEvent, AlbumsState> {
  /// Creates the bloc for the signed-in user (`userId`).
  AlbumsBloc(
    this._repo,
    this._student, {
    required this._userId,
    Duration? debounce,
  }) : _debounce = debounce ?? const Duration(milliseconds: 300),
       super(const AlbumsState.loading()) {
    on<AlbumsStarted>(_onStarted, transformer: restartable());
    // restartable: a newer filter cancels a load still waiting or running.
    on<AlbumsRefreshed>(
      (e, emit) => _first(emit, _filter),
      transformer: restartable(),
    );
    on<AlbumsSearched>(_onSearched, transformer: restartable());
    on<AlbumsYearChanged>(
      (e, emit) => _refilter(emit, (search: _filter.search, year: e.year)),
      transformer: restartable(),
    );
    // droppable: one next-page request at a time.
    on<AlbumsMoreRequested>(_onMore, transformer: droppable());
  }

  final GalleryRepository _repo;

  /// `null` for a Guardian (a Ward's Restriction never closes the gallery).
  final StudentRepository? _student;
  final int _userId;
  final Duration _debounce;

  AlbumFilter get _filter => switch (state) {
    AlbumsLoading(:final filter) => filter,
    AlbumsReady(:final filter) => filter,
    AlbumsFailed(:final filter) => filter,
    AlbumsRestricted() => (search: '', year: null),
  };

  Future<void> _onStarted(AlbumsStarted e, Emitter<AlbumsState> emit) async {
    final cached = await _repo.cachedAlbums(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(
        AlbumsState.ready(
          albums: cached.results,
          count: cached.count,
          refreshing: true,
        ),
      );
    }
    await _first(emit, (search: '', year: null), checkRestriction: true);
  }

  Future<void> _onSearched(AlbumsSearched e, Emitter<AlbumsState> emit) async {
    final f = (search: e.query.trim(), year: _filter.year);
    if (f.search == _filter.search) return;
    emit(AlbumsState.loading(filter: f));
    await Future<void>.delayed(_debounce);
    if (emit.isDone) return;
    await _first(emit, f);
  }

  Future<void> _refilter(Emitter<AlbumsState> emit, AlbumFilter f) async {
    if (f == _filter) return;
    emit(AlbumsState.loading(filter: f));
    await _first(emit, f);
  }

  Future<void> _first(
    Emitter<AlbumsState> emit,
    AlbumFilter f, {
    bool checkRestriction = false,
  }) async {
    final s = state;
    if (s is AlbumsReady && !s.refreshing) {
      emit(
        AlbumsState.ready(
          albums: s.albums,
          count: s.count,
          filter: s.filter,
          refreshing: true,
        ),
      );
    }
    final student = _student;
    final check =
        student != null && (checkRestriction || s is AlbumsRestricted);
    final (r, restriction) = await (
      _repo.albums(userId: _userId, search: f.search, year: f.year),
      check
          ? restrictionNow(student, userId: _userId)
          : Future<Restriction?>.value(),
    ).wait;
    if (emit.isDone) return;
    if (restriction != null) {
      emit(AlbumsState.restricted(restriction));
      return;
    }
    final now = state;
    emit(
      r.fold(
        (fail) => now is AlbumsReady && now.filter == f
            ? AlbumsState.ready(
                albums: now.albums,
                count: now.count,
                filter: f,
                failure: fail,
              )
            : AlbumsState.failure(fail, filter: f),
        (p) => AlbumsState.ready(albums: p.results, count: p.count, filter: f),
      ),
    );
  }

  Future<void> _onMore(AlbumsMoreRequested e, Emitter<AlbumsState> emit) async {
    final s = state;
    if (s is! AlbumsReady || s.loadingMore || s.albums.length >= s.count) {
      return;
    }
    emit(
      AlbumsState.ready(
        albums: s.albums,
        count: s.count,
        filter: s.filter,
        loadingMore: true,
      ),
    );
    final r = await _repo.albums(
      userId: _userId,
      search: s.filter.search,
      year: s.filter.year,
      offset: s.albums.length,
    );
    if (emit.isDone) return;
    final now = state;
    if (now is! AlbumsReady || now.filter != s.filter) return;
    emit(
      r.fold(
        (f) => AlbumsState.ready(
          albums: now.albums,
          count: now.count,
          filter: now.filter,
          failure: f,
        ),
        (p) => AlbumsState.ready(
          albums: [...now.albums, ...p.results],
          count: p.count,
          filter: now.filter,
        ),
      ),
    );
  }
}
