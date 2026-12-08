import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';

part 'read_cubit.freezed.dart';

/// State of a [ReadCubit].
@freezed
sealed class ReadState<T> with _$ReadState<T> {
  /// Nothing cached yet.
  const factory ReadState.loading() = ReadLoading<T>;

  /// Content; [refreshing] while a fetch runs behind it, [failure] when it
  /// failed and this is the cached copy.
  const factory ReadState.ready(
    T value, {
    @Default(false) bool refreshing,
    Failure? failure,
  }) = ReadReady<T>;

  /// The first load failed and nothing is cached.
  const factory ReadState.failed(Failure failure) = ReadFailed<T>;
}

/// One read-only screen (a Ward's meetings, appeals, homework…, the notice
/// board, a teacher's view of a student): the cached copy first, then the
/// network. Created per route with its own `cached` / `fetch`.
class ReadCubit<T> extends Cubit<ReadState<T>> {
  /// Creates the cubit.
  ReadCubit({required this.cached, required this.fetch})
    : super(ReadState<T>.loading());

  /// The copy on this device, or `null`.
  final Future<T?> Function() cached;

  /// The server's copy (cached on success by the repository).
  final Future<Result<T>> Function() fetch;

  /// The cached copy (if any), then the network.
  Future<void> start() async {
    final c = await cached();
    if (isClosed) return;
    if (c != null) emit(ReadState<T>.ready(c, refreshing: true));
    await refresh();
  }

  /// Re-reads from the server; a failure keeps what is on screen.
  Future<void> refresh() async {
    final s = state;
    switch (s) {
      case ReadReady(:final value, :final failure) when !s.refreshing:
        emit(ReadState<T>.ready(value, refreshing: true, failure: failure));
      case ReadFailed():
        emit(ReadState<T>.loading());
      default:
    }
    final r = await fetch();
    if (isClosed) return;
    r.fold((f) {
      final now = state;
      emit(switch (now) {
        ReadReady(:final value) => ReadState<T>.ready(value, failure: f),
        _ => ReadState<T>.failed(f),
      });
    }, (v) => emit(ReadState<T>.ready(v)));
  }

  /// [value] replaces what is on screen (after an action returned it).
  void replace(T value) => emit(ReadState<T>.ready(value));
}
