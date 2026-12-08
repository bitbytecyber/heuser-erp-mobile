import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';

/// Discipline records a teacher reported or may see, cache first, and
/// reporting one.
abstract interface class DisciplineCasesRepository {
  /// The list as last read here.
  Future<DisciplineCases?> cachedRecords({required int userId});

  /// The list on the teacher's campus; cached.
  Future<Result<DisciplineCases>> fetchRecords({required int userId});

  /// One record as last read here.
  Future<DisciplineCase?> cachedRecord(String id, {required int userId});

  /// One record; cached.
  Future<Result<DisciplineCase>> fetchRecord(String id, {required int userId});

  /// Reports [draft].
  Future<Result<DisciplineCase>> create(DisciplineDraft draft);

  /// Resolves record [id] with what was done.
  Future<Result<DisciplineCase>> resolve(String id, String actionTaken);

  /// The teacher's students matching [query].
  Future<Result<List<StudentPick>>> searchStudents(
    String query, {
    required int userId,
    int offset = 0,
  });
}
