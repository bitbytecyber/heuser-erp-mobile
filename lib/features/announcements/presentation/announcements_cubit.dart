import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcements_repository.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

part 'announcements_cubit.freezed.dart';

/// The list on screen: the status filter (`null`: all), its pages, and
/// a "more" read on its way or failed.
@freezed
abstract class AnnouncementsState with _$AnnouncementsState {
  /// Creates the state.
  const factory AnnouncementsState({
    String? status,
    @Default(ReadState<AnnouncementsPage>.loading())
    ReadState<AnnouncementsPage> read,
    @Default(false) bool loadingMore,
    Failure? moreFailure,
  }) = _AnnouncementsState;
}

/// Announcements, newest first, one status at a time: the cached first
/// page, then the server; "more" appends the next page. A newer filter
/// wins over an older read still on its way.
class AnnouncementsCubit extends Cubit<AnnouncementsState> {
  /// Creates the cubit.
  AnnouncementsCubit(this._repo, {required this.userId})
    : super(const AnnouncementsState());

  final AnnouncementsRepository _repo;

  /// Whose cache.
  final int userId;

  int _ticket = 0;

  /// Reads the current filter: cache first, then the network.
  Future<void> start() => _load(state.status, cacheFirst: true);

  /// Shows [status] (`null`: all).
  Future<void> select(String? status) async {
    if (status == state.status) return;
    emit(AnnouncementsState(status: status));
    await _load(status, cacheFirst: true);
  }

  /// Re-reads the first page; a failure keeps what is shown.
  Future<void> refresh() => _load(state.status, cacheFirst: false);

  Future<void> _load(String? status, {required bool cacheFirst}) async {
    final mine = ++_ticket;
    if (cacheFirst) {
      final c = await _repo.cachedList(status, userId: userId);
      if (isClosed || mine != _ticket) return;
      if (c != null) {
        emit(state.copyWith(read: ReadState.ready(c, refreshing: true)));
      }
    } else if (state.read case ReadReady(:final value)) {
      emit(state.copyWith(read: ReadState.ready(value, refreshing: true)));
    }
    final r = await _repo.fetchList(status, userId: userId);
    if (isClosed || mine != _ticket) return;
    r.fold(
      (f) => emit(
        state.copyWith(
          read: switch (state.read) {
            ReadReady(:final value) => ReadState.ready(value, failure: f),
            _ => ReadState.failed(f),
          },
        ),
      ),
      (p) => emit(state.copyWith(read: ReadState.ready(p), moreFailure: null)),
    );
  }

  /// Appends the next page, if there is one.
  Future<void> loadMore() async {
    final read = state.read;
    if (read is! ReadReady<AnnouncementsPage> || state.loadingMore) return;
    final page = read.value;
    if (page.next == null) return;
    final mine = _ticket;
    emit(state.copyWith(loadingMore: true, moreFailure: null));
    final r = await _repo.fetchList(
      state.status,
      userId: userId,
      offset: page.results.length,
    );
    if (isClosed || mine != _ticket) return;
    r.fold(
      (f) => emit(state.copyWith(loadingMore: false, moreFailure: f)),
      (more) => emit(
        state.copyWith(
          loadingMore: false,
          read: ReadState.ready(
            page.copyWith(
              next: more.next,
              count: more.count,
              results: [...page.results, ...more.results],
            ),
          ),
        ),
      ),
    );
  }
}
