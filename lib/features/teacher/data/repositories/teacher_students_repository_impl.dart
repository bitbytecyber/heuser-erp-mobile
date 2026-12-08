import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_students_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_students_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

/// [TeacherStudentsRepository]: the search runs on the teacher's campus;
/// a student's record (the 360 and, beside it, their attendance standing;
/// only the 360 is required) is cached per user.
class TeacherStudentsRepositoryImpl implements TeacherStudentsRepository {
  /// Creates the repository.
  TeacherStudentsRepositoryImpl(this._api, this._context, this._cached);

  final TeacherStudentsApi _api;
  final TeachingContextStore _context;
  final CachedReads _cached;

  @override
  Future<Result<List<StudentHit>>> search(
    String query, {
    required int userId,
  }) async {
    final ctx = await _context.context(userId: userId);
    final c = ctx.valueOrNull;
    if (c == null) return fail(ctx.failureOrNull!);
    return await _api.searchStudents(campus: c.campusId, query: query.trim());
  }

  @override
  Future<StudentBrief?> cachedStudent(int id, {required int userId}) =>
      _cached.read('tp_${userId}_student_$id', StudentBrief.fromJson);

  @override
  Future<Result<StudentBrief>> fetchStudent(int id, {required int userId}) =>
      _cached.fetch('tp_${userId}_student_$id', () async {
        final (brief, standing) = await (
          _api.fetchStudent(id),
          _api.fetchStanding(id),
        ).wait;
        return brief.map((s) => s.copyWith(attendance: standing.valueOrNull));
      }, (s) => s.toJson());
}
