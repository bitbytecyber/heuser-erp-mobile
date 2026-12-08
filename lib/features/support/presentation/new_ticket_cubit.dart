import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';

part 'new_ticket_cubit.freezed.dart';

/// State of [NewTicketCubit] (a form: one class with `copyWith`).
@freezed
abstract class NewTicketState with _$NewTicketState {
  /// Creates the state.
  const factory NewTicketState({
    required NewTicket draft,
    @Default(<String, TicketProblem>{}) Map<String, TicketProblem> problems,
    @Default(false) bool sending,
    Failure? failure,
    TicketCreated? sent,
  }) = _NewTicketState;
}

/// "Ask for help": the draft (phone, email and admission number prefilled
/// from the account), checked here, then sent once.
class NewTicketCubit extends Cubit<NewTicketState> {
  /// Creates the cubit with the prefilled [draft].
  NewTicketCubit(this._repo, NewTicket draft)
    : super(NewTicketState(draft: draft));

  final SupportRepository _repo;

  /// Fills in the admission number once [lookup] resolves (the cached
  /// Today payload), unless the student has one already.
  Future<void> admissionFrom(Future<String?> lookup) async {
    final id = await lookup;
    if (isClosed || id == null || id.isEmpty) return;
    if ((state.draft.admissionNo ?? '').isNotEmpty) return;
    emit(state.copyWith(draft: state.draft.copyWith(admissionNo: id)));
  }

  /// The student edited a field.
  void changed(NewTicket Function(NewTicket d) update) {
    final draft = update(state.draft);
    final problems = {
      for (final e in state.problems.entries)
        if (ticketProblems(draft).containsKey(e.key)) e.key: e.value,
    };
    emit(state.copyWith(draft: draft, problems: problems, failure: null));
  }

  /// Checks and sends; a double tap sends once.
  Future<void> send() async {
    if (state.sending || state.sent != null) return;
    final d = state.draft;
    final clean = d.copyWith(
      subject: d.subject.trim(),
      description: d.description.trim(),
      phone: d.phone.trim(),
      email: usableEmail(d.email),
      admissionNo: d.admissionNo?.trim(),
    );
    final problems = ticketProblems(clean);
    if (problems.isNotEmpty) {
      emit(state.copyWith(problems: problems));
      return;
    }
    emit(state.copyWith(sending: true, failure: null, problems: const {}));
    final r = await _repo.create(clean);
    if (isClosed) return;
    r.fold(
      (f) => emit(state.copyWith(sending: false, failure: f)),
      (c) => emit(state.copyWith(sending: false, sent: c)),
    );
  }
}
