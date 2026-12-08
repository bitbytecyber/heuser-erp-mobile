import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';

part 'crp_appeal_cubit.freezed.dart';

/// State of [CrpAppealCubit]: the withdrawal being appealed, and the last
/// outcome once per [seq].
@freezed
abstract class CrpAppealState with _$CrpAppealState {
  /// Creates the state.
  const factory CrpAppealState({
    int? busyId,
    @Default(false) bool sent,
    Failure? failure,
    @Default(0) int seq,
  }) = _CrpAppealState;
}

/// Appeals a CRP withdrawal on the Ward's behalf (`filed_as: guardian`).
class CrpAppealCubit extends Cubit<CrpAppealState> {
  /// Creates the cubit.
  CrpAppealCubit(this._repo) : super(const CrpAppealState());

  final WardRepository _repo;

  /// Sends [grounds] against [withdrawal]; one at a time.
  Future<void> appeal(int withdrawal, String grounds) async {
    if (state.busyId != null) return;
    emit(state.copyWith(busyId: withdrawal));
    final r = await _repo.appealCrp(withdrawal, grounds);
    if (isClosed) return;
    emit(
      CrpAppealState(
        sent: r.isRight(),
        failure: r.fold((f) => f, (_) => null),
        seq: state.seq + 1,
      ),
    );
  }
}
