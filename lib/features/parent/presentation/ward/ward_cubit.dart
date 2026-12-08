import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_rules.dart';
import 'package:heuser_erp_mobile/features/parent/domain/wards_repository.dart';

part 'ward_cubit.freezed.dart';

/// State of [WardCubit].
@freezed
sealed class WardState with _$WardState {
  /// Nothing cached yet.
  const factory WardState.loading() = WardLoading;

  /// The Wards and the one on screen. [failure] when a refresh failed and
  /// this is the cached list.
  const factory WardState.ready({
    required List<Ward> wards,
    required Ward selected,
    Failure? failure,
  }) = WardReady;

  /// The account holds no Ward the app may show (none with custody, or
  /// every one closed 90 days after leaving).
  const factory WardState.none() = WardNone;

  /// The first load failed and nothing is cached.
  const factory WardState.failed(Failure failure) = WardFailed;
}

/// Which Ward every parent screen is about. Session-scoped (above the
/// router), cache first; the choice is remembered across launches.
class WardCubit extends Cubit<WardState> {
  /// Creates the cubit for the signed-in Guardian [_userId].
  WardCubit(this._repo, {required this._userId})
    : super(const WardState.loading());

  final WardsRepository _repo;
  final int _userId;

  /// The Ward on screen, or `null`.
  Ward? get ward => switch (state) {
    WardReady(:final selected) => selected,
    _ => null,
  };

  /// Cached list first (with the remembered Ward), then the network.
  Future<void> start() async {
    final (cached, remembered) = await (
      _repo.cachedWards(userId: _userId),
      _repo.rememberedWard(userId: _userId),
    ).wait;
    if (isClosed) return;
    if (cached != null) _show(cached.children, remembered);
    await refresh();
  }

  /// Re-reads the Wards (pull to refresh, resume, a 404 on a Ward).
  Future<void> refresh() async {
    final r = await _repo.fetchWards(userId: _userId);
    if (isClosed) return;
    r.fold((f) {
      final s = state;
      emit(switch (s) {
        WardReady() => WardState.ready(
          wards: s.wards,
          selected: s.selected,
          failure: f,
        ),
        _ => WardState.failed(f),
      });
    }, (list) => _show(list.children, ward?.id));
  }

  /// Shows Ward [id] everywhere and remembers it.
  Future<void> select(int id) async {
    final s = state;
    if (s is! WardReady || s.selected.id == id) return;
    final next = s.wards.where((w) => w.id == id).firstOrNull;
    if (next == null) return;
    emit(WardState.ready(wards: s.wards, selected: next, failure: s.failure));
    await _repo.rememberWard(userId: _userId, ward: id);
  }

  void _show(List<Ward> wards, int? preferred) {
    final pick = pickWard(wards, preferred);
    emit(
      pick == null
          ? const WardState.none()
          : WardState.ready(wards: wards, selected: pick),
    );
  }
}
