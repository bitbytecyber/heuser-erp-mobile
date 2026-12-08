import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_repository.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';

/// "New discipline record": the draft, the student search, one send.
class DisciplineFormCubit
    extends DraftFormCubit<DisciplineDraft, DisciplineCase> {
  /// Creates the cubit; [today] dates the incident by default.
  DisciplineFormCubit(this._repo, {required this.userId, DateTime? today})
    : super(
        initial: DisciplineDraft(date: today ?? DateTime.now()),
        isValid: (d) => d.problems(DateTime.now()).isEmpty,
        send: _repo.create,
      );

  final DisciplineCasesRepository _repo;

  /// The signed-in user.
  final int userId;

  /// One page of the teacher's students matching [query] (thrown failure
  /// shows the picker's retry).
  Future<List<StudentPick>> students(String query, int offset) async =>
      (await _repo.searchStudents(
        query,
        userId: userId,
        offset: offset,
      )).getOrElse((f) => throw Exception(f));
}

/// A record's one action: resolve it with what was done.
class DisciplineActions extends ActionCubit<DisciplineCase> {
  /// Creates the cubit.
  DisciplineActions(this._repo);

  final DisciplineCasesRepository _repo;

  /// Resolves record [id].
  Future<bool> resolve(String id, String actionTaken) =>
      run(() => _repo.resolve(id, actionTaken));
}
