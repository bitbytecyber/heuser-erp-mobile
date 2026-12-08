import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'loans_bloc.freezed.dart';

/// Events of [LoansBloc].
@freezed
sealed class LoansEvent with _$LoansEvent {
  /// First load: the cached copy (if any), then the network.
  const factory LoansEvent.started() = LoansStarted;

  /// Pull to refresh or resume.
  const factory LoansEvent.refreshed() = LoansRefreshed;
}

/// State of [LoansBloc].
@freezed
sealed class LoansState with _$LoansState {
  /// Nothing cached yet.
  const factory LoansState.loading() = LoansLoading;

  /// The loans; [failure] when a refresh behind the cached copy failed.
  const factory LoansState.ready({
    required LibraryLoans loans,
    @Default(false) bool refreshing,
    Failure? failure,
  }) = LoansReady;

  /// The first load failed and nothing is cached (`ModuleDisabled` while
  /// the college has the portal API switched off).
  const factory LoansState.failure(Failure failure) = LoansFailed;

  /// The portal is closed by a Restriction (as on the web).
  const factory LoansState.restricted(Restriction restriction) =
      LoansRestricted;
}

/// The student's library loans, cache first; `home/` is asked alongside
/// because the endpoint does not answer a Restriction.
class LoansBloc extends Bloc<LoansEvent, LoansState> {
  /// Creates the bloc for the signed-in user (`userId`).
  LoansBloc(this._repo, this._student, {required this._userId})
    : super(const LoansState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<LoansStarted>(_onStarted, transformer: restartable());
    on<LoansRefreshed>((e, emit) => _fetch(emit), transformer: restartable());
  }

  final LibraryRepository _repo;
  final StudentRepository _student;
  final int _userId;

  Future<void> _onStarted(LoansStarted e, Emitter<LoansState> emit) async {
    final cached = await _repo.cachedLoans(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) emit(LoansState.ready(loans: cached, refreshing: true));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<LoansState> emit) async {
    final s = state;
    if (s is LoansReady && !s.refreshing) {
      emit(LoansState.ready(loans: s.loans, refreshing: true));
    }
    if (s is LoansFailed || s is LoansRestricted) {
      emit(const LoansState.loading());
    }
    final (r, restriction) = await (
      _repo.fetchLoans(userId: _userId),
      restrictionNow(_student, userId: _userId),
    ).wait;
    if (emit.isDone) return;
    if (restriction != null) {
      emit(LoansState.restricted(restriction));
      return;
    }
    final now = state;
    emit(
      r.fold(
        (f) => now is LoansReady
            ? LoansState.ready(loans: now.loans, failure: f)
            : LoansState.failure(f),
        (l) => LoansState.ready(loans: l),
      ),
    );
  }
}
