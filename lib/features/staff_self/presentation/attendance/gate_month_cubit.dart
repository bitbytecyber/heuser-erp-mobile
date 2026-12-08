import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_self_repository.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

part 'gate_month_cubit.freezed.dart';

/// The month on screen (`YYYY-MM`) and its read.
@freezed
abstract class GateMonthState with _$GateMonthState {
  /// Creates the state.
  const factory GateMonthState({
    required String month,
    required String thisMonth,
    @Default(ReadState<MyHr>.loading()) ReadState<MyHr> read,
  }) = _GateMonthState;
  const GateMonthState._();

  /// A later month can be opened (never one still to come).
  bool get canNext => month.compareTo(thisMonth) < 0;
}

/// Your gate register month by month: the cached copy first, then the
/// network; earlier months on demand. A newer month wins over a slower
/// read of an older one.
class GateMonthCubit extends Cubit<GateMonthState> {
  /// Creates the cubit on [today]'s month.
  GateMonthCubit(this._repo, {required this.userId, required DateTime today})
    : super(GateMonthState(month: monthOf(today), thisMonth: monthOf(today)));

  final StaffHrRepository _repo;

  /// The signed-in user.
  final int userId;

  int _ticket = 0;

  String? get _param => state.month == state.thisMonth ? null : state.month;

  /// Reads the month on screen.
  Future<void> start() async {
    final mine = ++_ticket;
    final cached = await _repo.cachedHr(userId: userId, month: _param);
    if (isClosed || mine != _ticket) return;
    emit(
      state.copyWith(
        read: cached == null
            ? const ReadState<MyHr>.loading()
            : ReadState<MyHr>.ready(cached, refreshing: true),
      ),
    );
    await refresh(ticket: mine);
  }

  /// Re-reads the month on screen; a failure keeps what is shown.
  Future<void> refresh({int? ticket}) async {
    final mine = ticket ?? ++_ticket;
    final r = await _repo.fetchHr(userId: userId, month: _param);
    if (isClosed || mine != _ticket) return;
    r.fold(
      (f) => emit(
        state.copyWith(
          read: switch (state.read) {
            ReadReady(:final value) => ReadState<MyHr>.ready(value, failure: f),
            _ => ReadState<MyHr>.failed(f),
          },
        ),
      ),
      (v) => emit(state.copyWith(read: ReadState<MyHr>.ready(v))),
    );
  }

  /// Opens the month [by] months away (not past this month).
  Future<void> shift(int by) async {
    final next = shiftMonth(state.month, by);
    if (next.compareTo(state.thisMonth) > 0) return;
    emit(state.copyWith(month: next, read: const ReadState<MyHr>.loading()));
    await start();
  }
}
