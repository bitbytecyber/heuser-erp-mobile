import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemptions_repository.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';

/// "Pull students out": the draft, finding students one by one or a whole
/// class, and one send.
class ExemptionFormCubit extends DraftFormCubit<ExemptionDraft, Exemption> {
  /// Creates the cubit; the exemption starts today, from now for an hour.
  ExemptionFormCubit(
    this._repo, {
    required this.userId,
    DateTime? now,
    int? department,
  }) : super(
         initial: _start(now ?? DateTime.now())
             .copyWith(department: department),
         isValid: (d) => d.problems(DateTime.now()).isEmpty,
         send: (d) => _repo.create(d, userId: userId),
       );

  static ExemptionDraft _start(DateTime now) {
    final m = (now.hour * 60 + now.minute) ~/ 5 * 5;
    return ExemptionDraft(
      date: DateTime(now.year, now.month, now.day),
      startsAt: m,
      endsAt: m + 60 > 23 * 60 + 55 ? 23 * 60 + 55 : m + 60,
    );
  }

  final ExemptionsRepository _repo;

  /// The signed-in user.
  final int userId;

  /// Students matching [query] (two letters at least; one page).
  Future<List<ExemptStudent>> students(String query, int offset) async {
    if (offset > 0 || query.trim().length < 2) return const [];
    return (await _repo.searchStudents(
      query.trim(),
      userId: userId,
    )).getOrElse((f) => throw Exception(f));
  }

  /// Classes matching [query] (one page).
  Future<List<ExemptGroup>> groups(String query, int offset) async {
    if (offset > 0) return const [];
    return (await _repo.searchGroups(
      query.trim(),
      userId: userId,
    )).getOrElse((f) => throw Exception(f));
  }

  /// Adds [s] (once).
  void addStudent(ExemptStudent s) => edit(
    (d) => d.students.any((x) => x.student == s.student)
        ? d
        : d.copyWith(students: [...d.students, s], acknowledgeClashes: false),
  );

  /// Removes student [id].
  void removeStudent(int id) => edit(
    (d) => d.copyWith(
      students: [
        for (final s in d.students)
          if (s.student != id) s,
      ],
      acknowledgeClashes: false,
    ),
  );

  /// Adds everyone in [group] on the exemption's day.
  Future<void> addGroup(ExemptGroup group) async {
    final r = await _repo.groupStudents(
      group.id,
      state.draft.date ?? DateTime.now(),
    );
    if (isClosed) return;
    r.fold(
      (f) => emit(state.copyWith(failure: f)),
      (all) => all.forEach(addStudent),
    );
  }
}

/// An exemption's actions: a student came back, end it early, cancel it.
class ExemptionActions extends ActionCubit<Exemption> {
  /// Creates the cubit.
  ExemptionActions(this._repo);

  final ExemptionsRepository _repo;

  /// Students [ids] came back (everyone still out when empty: ends it).
  Future<bool> release(int id, {List<int> ids = const []}) =>
      run(() => _repo.release(id, students: ids));

  /// Cancels it.
  Future<bool> cancel(int id) => run(() => _repo.cancel(id));
}
