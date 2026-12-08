import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';

part 'id_card_bloc.freezed.dart';

/// Events of [IdCardBloc].
@freezed
sealed class IdCardEvent with _$IdCardEvent {
  /// First load: the cached card (if any), then the network.
  const factory IdCardEvent.started() = IdCardStarted;

  /// Pull to refresh / resume.
  const factory IdCardEvent.refreshed() = IdCardRefreshed;
}

/// State of [IdCardBloc].
@freezed
sealed class IdCardState with _$IdCardState {
  /// Nothing cached yet.
  const factory IdCardState.loading() = IdCardLoading;

  /// The card; [failure] when the last fetch failed and this is the cached
  /// copy (which is exactly what the gate needs offline).
  const factory IdCardState.ready({
    required IdCardBundle card,
    Failure? failure,
  }) = IdCardReady;

  /// The first load failed and nothing is cached.
  const factory IdCardState.failure(Failure failure) = IdCardFailed;
}

/// The digital ID card (Me tab and the gate view). The cached copy shows at
/// once and stays when the network is not there.
class IdCardBloc extends Bloc<IdCardEvent, IdCardState> {
  /// Creates the bloc for the signed-in user (`userId`).
  IdCardBloc(this._repo, {required this._userId})
    : super(const IdCardState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<IdCardStarted>(_onStarted, transformer: restartable());
    on<IdCardRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
  }

  final StudentRepository _repo;
  final int _userId;

  Future<void> _onStarted(IdCardStarted e, Emitter<IdCardState> emit) async {
    final cached = await _repo.cachedIdCard(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) emit(IdCardState.ready(card: cached));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<IdCardState> emit) async {
    final r = await _repo.fetchIdCard(userId: _userId);
    if (emit.isDone) return;
    final shown = switch (state) {
      IdCardReady(:final card) => card,
      _ => null,
    };
    r.fold(
      (f) => emit(
        shown == null
            ? IdCardState.failure(f)
            : IdCardState.ready(card: shown, failure: f),
      ),
      (card) => emit(IdCardState.ready(card: card)),
    );
  }
}
