import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/subject_change_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_students_repository.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';

/// "Ask for a subject change": the draft, the search over the students
/// the teacher teaches (`academic-ops/student-search/`), one send.
class RaiseChangeCubit extends DraftFormCubit<ChangeDraft, ChangeRequest> {
  /// Creates the cubit.
  RaiseChangeCubit(
    ChangeRequestsRepository repo,
    this._students, {
    required this.userId,
  }) : super(
         initial: const ChangeDraft(),
         isValid: (d) => d.problems.isEmpty,
         send: (d) => repo.raise(d, userId: userId),
       );

  final TeacherStudentsRepository _students;

  /// The signed-in user.
  final int userId;

  /// The teacher's students matching [query] (one page of up to 20).
  Future<List<StudentHit>> students(String query, int offset) async {
    if (offset > 0) return const [];
    return (await _students.search(
      query,
      userId: userId,
    )).getOrElse((f) => throw Exception(f));
  }
}
