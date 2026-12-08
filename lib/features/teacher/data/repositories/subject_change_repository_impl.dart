import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/subject_change_repository.dart';

/// [ChangeRequestsRepository] over [SubjectChangeApi], cached per user.
class ChangeRequestsRepositoryImpl implements ChangeRequestsRepository {
  /// Creates the repository.
  ChangeRequestsRepositoryImpl(this._api, this._context, this._cached);

  final SubjectChangeApi _api;
  final TeachingContextStore _context;
  final CachedReads _cached;

  String _key(int userId, String what) => 'tp_${userId}_changes_$what';

  @override
  Future<ChangeList?> cachedRequests({required int userId}) =>
      _cached.read(_key(userId, 'list'), ChangeList.fromJson);

  @override
  Future<Result<ChangeList>> fetchRequests({required int userId}) =>
      _cached.fetch(
        _key(userId, 'list'),
        () => _context.onCampus(userId, _api.fetchRequests),
        (r) => r.toJson(),
      );

  @override
  Future<ChangeRequest?> cachedRequest(int id, {required int userId}) =>
      _cached.read(_key(userId, '$id'), ChangeRequest.fromJson);

  @override
  Future<Result<ChangeRequest>> fetchRequest(int id, {required int userId}) =>
      _cached.fetch(
        _key(userId, '$id'),
        () => _api.fetchRequest(id),
        (r) => r.toJson(),
      );

  @override
  Future<Result<RaiseOptions>> options(int student, {required int userId}) =>
      _context.onCampus(userId, (c) => _api.fetchOptions(c, student));

  @override
  Future<Result<ChangeRequest>> raise(
    ChangeDraft draft, {
    required int userId,
  }) => _context.onCampus(userId, (c) => _api.raise(c, draft));
}
