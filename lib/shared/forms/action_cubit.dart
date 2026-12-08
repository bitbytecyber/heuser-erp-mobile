import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';

part 'action_cubit.freezed.dart';

/// State of an [ActionCubit]: one action at a time on a detail screen
/// (resolve, answer, release), its failure, and what the last success
/// returned ([done] counts successes so a listener sees each one).
@freezed
abstract class ActionState<T> with _$ActionState<T> {
  /// Creates the state.
  const factory ActionState({
    @Default(false) bool busy,
    Failure? failure,
    T? result,
    @Default(0) int done,
  }) = _ActionState<T>;
}

/// The actions of one detail screen. Subclasses name them and call [run];
/// a second action while one is on its way is ignored.
abstract class ActionCubit<T> extends Cubit<ActionState<T>> {
  /// Creates the cubit.
  ActionCubit() : super(ActionState<T>());

  /// Runs [job]; `true` when the server took it.
  @protected
  Future<bool> run(Future<Result<T>> Function() job) async {
    if (state.busy) return false;
    emit(state.copyWith(busy: true, failure: null));
    final r = await job();
    if (isClosed) return false;
    switch (r) {
      case Left(value: final f):
        emit(state.copyWith(busy: false, failure: f));
        return false;
      case Right(value: final v):
        emit(state.copyWith(busy: false, result: v, done: state.done + 1));
        return true;
    }
  }
}
