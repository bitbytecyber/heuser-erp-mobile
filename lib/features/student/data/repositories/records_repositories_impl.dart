import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/appeals_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/overview_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';

/// [OverviewRepository] over [OverviewApi]: one cache file per user.
class OverviewRepositoryImpl implements OverviewRepository {
  /// Creates the repository.
  OverviewRepositoryImpl(this._api, this._cache)
    : _cached = CachedReads(_cache);

  final OverviewApi _api;
  final JsonFileCache _cache;
  final CachedReads _cached;

  static String _key(int userId) => 'overview_$userId';

  @override
  Future<OverviewBundle?> cached({required int userId}) =>
      _cached.read(_key(userId), OverviewBundle.fromJson);

  @override
  Future<Result<OverviewBundle>> fetch({required int userId}) =>
      _cached.fetch(_key(userId), () async {
        final (overview, contact) = await (
          _api.fetchOverview(),
          _api.fetchContact(),
        ).wait;
        // The profile is secondary: keep the last copy when it fails.
        final keep = contact.isLeft()
            ? (await cached(userId: userId))?.contact
            : null;
        return overview.map(
          (o) => OverviewBundle(
            overview: o,
            contact: contact.fold((_) => keep, (c) => c),
          ),
        );
      }, (b) => b.toJson());

  @override
  Future<Result<ProfileContact>> updateProfile(
    Map<String, dynamic> body, {
    required int userId,
  }) async {
    final r = await _api.patchProfile(body);
    final contact = r.valueOrNull;
    final bundle = contact == null ? null : await cached(userId: userId);
    if (contact != null && bundle != null) {
      await _cache.write(
        _key(userId),
        bundle.copyWith(contact: contact).toJson(),
      );
    }
    return r;
  }
}

/// [AppealsRepository] over [AppealsApi].
class AppealsRepositoryImpl implements AppealsRepository {
  /// Creates the repository.
  AppealsRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final AppealsApi _api;
  final CachedReads _cached;

  @override
  Future<StudentAppeals?> cached({required int userId}) =>
      _cached.read('appeals_$userId', StudentAppeals.fromJson);

  @override
  Future<Result<StudentAppeals>> fetch({required int userId}) =>
      _cached.fetch('appeals_$userId', _api.fetch, (a) => a.toJson());

  @override
  Future<Result<AppealRow>> file({
    required String kind,
    required int id,
    required String grounds,
  }) => _api.file(kind: kind, id: id, grounds: grounds);
}

/// [SubjectChangeRepository] over [SubjectChangeApi].
class SubjectChangeRepositoryImpl implements SubjectChangeRepository {
  /// Creates the repository.
  SubjectChangeRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final SubjectChangeApi _api;
  final CachedReads _cached;

  @override
  Future<SubjectChanges?> cached({required int userId}) =>
      _cached.read('changes_$userId', SubjectChanges.fromJson);

  @override
  Future<Result<SubjectChanges>> fetch({required int userId}) =>
      _cached.fetch('changes_$userId', _api.fetch, (c) => c.toJson());

  @override
  Future<Result<ChangeRequestRow>> submit(ChangeDraft draft) =>
      _api.submit(draft);

  @override
  Future<Result<ChangeRequestRow>> withdraw(int id) => _api.withdrawRequest(id);

  @override
  Future<Result<ChangeRequestRow>> appeal(int id, String text) =>
      _api.appealRefusal(id, text);
}
