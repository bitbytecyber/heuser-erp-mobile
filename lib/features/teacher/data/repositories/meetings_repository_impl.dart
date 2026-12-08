import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/discipline_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/ptm_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meetings_repository.dart';

/// [MeetingsRepository] over [PtmApi] (the student picker is the discipline
/// form's `students/summary/`).
class MeetingsRepositoryImpl implements MeetingsRepository {
  /// Creates the repository.
  MeetingsRepositoryImpl(
    this._api,
    this._students,
    this._context,
    this._cached,
  );

  final PtmApi _api;
  final DisciplineApi _students;
  final TeachingContextStore _context;
  final CachedReads _cached;

  String _key(int userId, String what) => 'tp_${userId}_ptm_$what';

  @override
  Future<PtmPage?> cachedRequests({required int userId}) =>
      _cached.read(_key(userId, 'list'), PtmPage.fromJson);

  @override
  Future<Result<PtmPage>> fetchRequests({required int userId}) => _cached.fetch(
    _key(userId, 'list'),
    () => _context.onCampus(userId, _api.fetchRequests),
    (r) => r.toJson(),
  );

  @override
  Future<PtmRequest?> cachedRequest(String id, {required int userId}) =>
      _cached.read(_key(userId, id), PtmRequest.fromJson);

  @override
  Future<Result<PtmRequest>> fetchRequest(String id, {required int userId}) =>
      _cached.fetch(
        _key(userId, id),
        () => _api.fetchRequest(id),
        (r) => r.toJson(),
      );

  @override
  Future<Result<List<GuardianContact>>> guardians(int student) =>
      _api.fetchGuardians(student);

  @override
  Future<Result<PtmRequest>> invite(
    MeetingDraft draft, {
    required int userId,
  }) => _context.withContext(userId, (c) async {
    final me = await _api.fetchSelf();
    final teacher = me.valueOrNull?.teacher;
    if (teacher == null) {
      return fail<PtmRequest>(me.failureOrNull ?? const Failure.forbidden());
    }
    return await _api.create(
      draft.body(
        campus: c.campusId,
        year: c.yearId,
        teacher: teacher,
        name: me.valueOrNull!.teacherName,
        email: me.valueOrNull!.email,
      ),
    );
  });

  @override
  Future<Result<PtmRequest>> respond(String id, MeetingReply reply) =>
      _api.sendResponse(id, reply);

  @override
  Future<Result<List<StudentPick>>> searchStudents(
    String query, {
    required int userId,
    int offset = 0,
  }) => _context.onCampus(
    userId,
    (c) => _students.searchStudents(c, query, offset: offset),
  );
}
