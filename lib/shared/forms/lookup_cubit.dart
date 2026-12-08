import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// A read that depends on a choice in a form (the options for the student
/// picked, a student's guardians): `null` until asked, then loading, the
/// value or the failure. A newer [load] wins over an older one still on its
/// way.
class LookupCubit<K, T> extends Cubit<ReadState<T>?> {
  /// Creates the cubit over [fetch].
  LookupCubit(this.fetch) : super(null);

  /// Reads the value for a key.
  final Future<Result<T>> Function(K key) fetch;

  int _ticket = 0;

  /// Reads for [key] (`null` clears).
  Future<void> load(K? key) async {
    final mine = ++_ticket;
    if (key == null) {
      emit(null);
      return;
    }
    emit(ReadState<T>.loading());
    final r = await fetch(key);
    if (isClosed || mine != _ticket) return;
    emit(r.fold(ReadState<T>.failed, ReadState<T>.ready));
  }
}
