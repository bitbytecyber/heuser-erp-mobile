import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

part 'applications_cubit.freezed.dart';

/// The applications list: the search, the status filter, the pages read
/// and a "more" read on its way or failed.
@freezed
abstract class ApplicationsState with _$ApplicationsState {
  /// Creates the state.
  const factory ApplicationsState({
    @Default('') String query,
    String? status,
    @Default(ReadState<ApplicationRowsPage>.loading())
    ReadState<ApplicationRowsPage> read,
    @Default(false) bool loadingMore,
    Failure? moreFailure,
  }) = _ApplicationsState;
}

/// Applications, newest first, searched by name, reference or email and
/// narrowed by status; live (a newer search wins over an older one).
class ApplicationsCubit extends Cubit<ApplicationsState> {
  /// Creates the cubit.
  ApplicationsCubit(this._repo) : super(const ApplicationsState());

  final AdmissionsRepository _repo;
  int _ticket = 0;

  /// Reads the first page.
  Future<void> start() => _load();

  /// Searches for [query].
  Future<void> search(String query) {
    if (query.trim() == state.query) return Future.value();
    emit(state.copyWith(query: query.trim()));
    return _load();
  }

  /// Narrows to [status] (`null`: every status).
  Future<void> filter(String? status) {
    if (status == state.status) return Future.value();
    emit(state.copyWith(status: status));
    return _load();
  }

  /// Reads the first page again.
  Future<void> refresh() => _load();

  Future<void> _load() async {
    final mine = ++_ticket;
    emit(
      state.copyWith(
        read: switch (state.read) {
          ReadReady(:final value) => ReadState.ready(value, refreshing: true),
          _ => const ReadState.loading(),
        },
        moreFailure: null,
      ),
    );
    final r = await _repo.fetchApplications(
      query: state.query,
      status: state.status,
    );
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
      (p) => emit(state.copyWith(read: ReadState.ready(p))),
    );
  }

  /// Appends the next page.
  Future<void> loadMore() async {
    final read = state.read;
    if (read is! ReadReady<ApplicationRowsPage> ||
        state.loadingMore ||
        read.value.next == null) {
      return;
    }
    final mine = _ticket;
    final page = read.value;
    emit(state.copyWith(loadingMore: true, moreFailure: null));
    final r = await _repo.fetchApplications(
      query: state.query,
      status: state.status,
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
