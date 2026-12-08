import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/exemptions_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemptions_repository.dart';

/// [ExemptionsRepository] over [ExemptionsApi]; the lists are cached.
class ExemptionsRepositoryImpl implements ExemptionsRepository {
  /// Creates the repository.
  ExemptionsRepositoryImpl(this._api, this._context, this._cached);

  final ExemptionsApi _api;
  final TeachingContextStore _context;
  final CachedReads _cached;

  String _key(int userId, String status) => 'tp_${userId}_exemptions_$status';

  @override
  Future<ExemptionList?> cachedList(String status, {required int userId}) =>
      _cached.read(_key(userId, status), ExemptionList.fromJson);

  @override
  Future<Result<ExemptionList>> fetchList(
    String status, {
    required int userId,
  }) => _cached.fetch(
    _key(userId, status),
    () => _context.onCampus(userId, (c) => _api.fetchList(c, status)),
    (r) => r.toJson(),
  );

  @override
  Future<Result<Exemption>> fetchOne(int id) => _api.fetchOne(id);

  @override
  Future<Result<ExemptionOptions>> options({required int userId}) =>
      _context.onCampus(userId, _api.fetchOptions);

  @override
  Future<Result<List<ExemptStudent>>> searchStudents(
    String query, {
    required int userId,
  }) => _context.onCampus(userId, (c) => _api.searchStudents(c, query));

  @override
  Future<Result<List<ExemptGroup>>> searchGroups(
    String query, {
    required int userId,
  }) => _context.onCampus(userId, (c) => _api.searchGroups(c, query));

  @override
  Future<Result<List<ExemptStudent>>> groupStudents(int id, DateTime date) =>
      _api.fetchGroupStudents(id, isoDay(date));

  @override
  Future<Result<ExemptPreview>> preview(
    ExemptionDraft draft, {
    required int userId,
  }) => _context.onCampus(userId, (c) => _api.previewOf(c, draft));

  @override
  Future<Result<Exemption>> create(
    ExemptionDraft draft, {
    required int userId,
  }) => _context.onCampus(userId, (c) => _api.create(c, draft));

  @override
  Future<Result<Exemption>> release(int id, {List<int> students = const []}) =>
      _api.releaseStudents(id, students);

  @override
  Future<Result<Exemption>> cancel(int id) => _api.cancelOne(id);
}
