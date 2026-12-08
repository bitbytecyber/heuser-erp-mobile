import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

/// Finding a student the teacher teaches, and their record in the
/// teacher's view.
abstract interface class TeacherStudentsRepository {
  /// Students the teacher teaches whose name or ID matches [query] (at most
  /// twenty; an empty query lists the first twenty).
  Future<Result<List<StudentHit>>> search(String query, {required int userId});

  /// The student as last read, or `null`.
  Future<StudentBrief?> cachedStudent(int id, {required int userId});

  /// Reads the student; cached.
  Future<Result<StudentBrief>> fetchStudent(int id, {required int userId});
}
