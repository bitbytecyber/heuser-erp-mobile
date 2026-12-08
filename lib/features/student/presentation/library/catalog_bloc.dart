import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart';

part 'catalog_bloc.freezed.dart';

/// Events of [CatalogBloc].
@freezed
sealed class CatalogEvent with _$CatalogEvent {
  /// First load: the cached first page (if any), then the network.
  const factory CatalogEvent.started() = CatalogStarted;

  /// The search text changed (debounced here).
  const factory CatalogEvent.searched(String query) = CatalogSearched;

  /// The end of the list was reached: the next page.
  const factory CatalogEvent.moreRequested() = CatalogMoreRequested;

  /// Pull to refresh or retry: the first page again.
  const factory CatalogEvent.refreshed() = CatalogRefreshed;
}

/// State of [CatalogBloc].
@freezed
sealed class CatalogState with _$CatalogState {
  /// The first page for [query] is loading and nothing is shown yet.
  const factory CatalogState.loading({@Default('') String query}) =
      CatalogLoading;

  /// Books matching [query] ([count] in all); [loadingMore] while the next
  /// page is on its way, [failure] when a later page (or a refresh) failed.
  const factory CatalogState.ready({
    required List<CatalogBook> books,
    required int count,
    @Default('') String query,
    @Default(false) bool loadingMore,
    Failure? failure,
  }) = CatalogReady;

  /// The first page for [query] failed.
  const factory CatalogState.failure(
    Failure failure, {
    @Default('') String query,
  }) = CatalogFailed;
}

/// The campus catalogue: search by title, author or shelf mark, paged.
class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  /// Creates the bloc for the signed-in user (`userId`).
  CatalogBloc(this._repo, {required this._userId, Duration? debounce})
    : _debounce = debounce ?? const Duration(milliseconds: 300),
      super(const CatalogState.loading()) {
    on<CatalogStarted>(_onStarted, transformer: restartable());
    // restartable: a newer search cancels the one still waiting or loading.
    on<CatalogSearched>(_onSearched, transformer: restartable());
    // droppable: one next-page request at a time.
    on<CatalogMoreRequested>(_onMore, transformer: droppable());
    on<CatalogRefreshed>(
      (e, emit) => _first(emit, _query),
      transformer: restartable(),
    );
  }

  final LibraryRepository _repo;
  final int _userId;
  final Duration _debounce;

  String get _query => switch (state) {
    CatalogLoading(:final query) => query,
    CatalogReady(:final query) => query,
    CatalogFailed(:final query) => query,
  };

  Future<void> _onStarted(CatalogStarted e, Emitter<CatalogState> emit) async {
    final cached = await _repo.cachedCatalog(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(CatalogState.ready(books: cached.items, count: cached.count));
    }
    await _first(emit, '');
  }

  Future<void> _onSearched(
    CatalogSearched e,
    Emitter<CatalogState> emit,
  ) async {
    final q = e.query.trim();
    if (q == _query) return;
    emit(CatalogState.loading(query: q));
    await Future<void>.delayed(_debounce);
    if (emit.isDone) return;
    await _first(emit, q);
  }

  Future<void> _first(Emitter<CatalogState> emit, String q) async {
    final r = await _repo.catalog(userId: _userId, search: q);
    if (emit.isDone) return;
    final now = state;
    emit(
      r.fold(
        (f) => now is CatalogReady && now.query == q
            ? CatalogState.ready(
                books: now.books,
                count: now.count,
                query: q,
                failure: f,
              )
            : CatalogState.failure(f, query: q),
        (p) => CatalogState.ready(books: p.items, count: p.count, query: q),
      ),
    );
  }

  Future<void> _onMore(
    CatalogMoreRequested e,
    Emitter<CatalogState> emit,
  ) async {
    final s = state;
    if (s is! CatalogReady || s.loadingMore || s.books.length >= s.count) {
      return;
    }
    emit(
      CatalogState.ready(
        books: s.books,
        count: s.count,
        query: s.query,
        loadingMore: true,
      ),
    );
    final r = await _repo.catalog(
      userId: _userId,
      search: s.query,
      offset: s.books.length,
    );
    if (emit.isDone) return;
    final now = state;
    if (now is! CatalogReady || now.query != s.query) return;
    emit(
      r.fold(
        (f) => CatalogState.ready(
          books: now.books,
          count: now.count,
          query: now.query,
          failure: f,
        ),
        (p) => CatalogState.ready(
          books: [...now.books, ...p.items],
          count: p.count,
          query: now.query,
        ),
      ),
    );
  }
}
