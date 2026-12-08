import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/discipline_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_repository.dart';

/// [DisciplineCasesRepository] over [DisciplineApi], cached per user.
class DisciplineCasesRepositoryImpl implements DisciplineCasesRepository {
  /// Creates the repository.
  DisciplineCasesRepositoryImpl(this._api, this._context, this._cached);

  final DisciplineApi _api;
  final TeachingContextStore _context;
  final CachedReads _cached;

  String _key(int userId, String what) => 'tp_${userId}_discipline_$what';

  @override
  Future<DisciplineCases?> cachedRecords({required int userId}) =>
      _cached.read(_key(userId, 'list'), DisciplineCases.fromJson);

  @override
  Future<Result<DisciplineCases>> fetchRecords({required int userId}) =>
      _cached.fetch(
        _key(userId, 'list'),
        () => _context.onCampus(userId, _api.fetchRecords),
        (r) => r.toJson(),
      );

  @override
  Future<DisciplineCase?> cachedRecord(String id, {required int userId}) =>
      _cached.read(_key(userId, id), DisciplineCase.fromJson);

  @override
  Future<Result<DisciplineCase>> fetchRecord(
    String id, {
    required int userId,
  }) => _cached.fetch(
    _key(userId, id),
    () => _api.fetchRecord(id),
    (r) => r.toJson(),
  );

  @override
  Future<Result<DisciplineCase>> create(DisciplineDraft draft) =>
      _api.create(draft);

  @override
  Future<Result<DisciplineCase>> resolve(String id, String actionTaken) =>
      _api.resolveRecord(id, actionTaken);

  @override
  Future<Result<List<StudentPick>>> searchStudents(
    String query, {
    required int userId,
    int offset = 0,
  }) => _context.onCampus(
    userId,
    (c) => _api.searchStudents(c, query, offset: offset),
  );
}
