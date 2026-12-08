import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/counselling/data/datasources/counselling_api.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/session_check.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/counselling_repository.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart';

/// [CounsellingRepository] over [CounsellingApi]: reads cached per user in
/// the signed-in cache (wiped on sign-out), the campus from the portal's
/// [CampusSource].
class CounsellingRepositoryImpl implements CounsellingRepository {
  /// Creates the repository.
  CounsellingRepositoryImpl(this._api, this._campus, this._cached);

  final CounsellingApi _api;
  final CampusSource _campus;
  final CachedReads _cached;

  String _key(int userId, String what) => 'cn_${userId}_$what';

  Future<Result<T>> _on<T>(int userId, Future<Result<T>> Function(int) run) =>
      onCampusOf(_campus, userId, run);

  @override
  Future<MyStudents?> cachedStudents({required int userId}) =>
      _cached.read(_key(userId, 'students'), MyStudents.fromJson);

  @override
  Future<Result<MyStudents>> fetchStudents({required int userId}) =>
      _cached.fetch(
        _key(userId, 'students'),
        () => _on(userId, _api.fetchStudents),
        (v) => v.toJson(),
      );

  @override
  Future<SessionList?> cachedHistory(int student, {required int userId}) =>
      _cached.read(_key(userId, 'history_$student'), SessionList.fromJson);

  @override
  Future<Result<SessionList>> fetchHistory(
    int student, {
    required int userId,
  }) => _cached.fetch(
    _key(userId, 'history_$student'),
    () => _on(userId, (c) => _api.fetchSessions(c, student: student)),
    (v) => v.toJson(),
  );

  @override
  Future<SessionList?> cachedMine({required int userId}) =>
      _cached.read(_key(userId, 'mine'), SessionList.fromJson);

  @override
  Future<Result<SessionList>> fetchMine({required int userId}) => _cached.fetch(
    _key(userId, 'mine'),
    () => _on(userId, _api.fetchSessions),
    (v) => v.toJson(),
  );

  @override
  Future<CounsellingSession?> cachedSession(int id, {required int userId}) =>
      _cached.read(_key(userId, 'session_$id'), CounsellingSession.fromJson);

  @override
  Future<Result<CounsellingSession>> fetchSession(
    int id, {
    required int userId,
  }) => _cached.fetch(
    _key(userId, 'session_$id'),
    () => _api.fetchSession(id),
    (v) => v.toJson(),
  );

  @override
  Future<Result<SessionCheck>> check(
    int student,
    DateTime at,
    int minutes, {
    required int userId,
  }) => _on(userId, (c) => _api.fetchCheck(c, student, at, minutes));

  @override
  Future<Result<CounsellingSession>> create(
    SessionDraft draft, {
    required int userId,
  }) => _on(userId, (c) => _api.create(draft.body(c)));

  @override
  Future<Result<CounsellingSession>> hold(int id, SessionDraft draft) =>
      _api.act(id, 'held', draft.body(0));

  @override
  Future<Result<CounsellingSession>> miss(int id) => _api.act(id, 'missed');

  @override
  Future<Result<CounsellingSession>> cancel(int id, String reason) =>
      _api.act(id, 'cancel', {'reason': reason});

  @override
  Future<Result<CounsellingSession>> commit(int id, CommitmentDraft draft) =>
      _api.act(id, 'commit', draft.body());

  @override
  Future<Result<CounsellingSession>> closeCommitment(
    int id,
    String outcome,
    String note,
  ) => _api.closeCommitment(id, outcome, note);

  @override
  Future<Result<CounsellingSession>> share(
    int id, {
    List<int> departments = const [],
    List<int> users = const [],
  }) => _api.act(id, 'share', {'departments': departments, 'users': users});

  @override
  Future<Result<CounsellingSession>> unshare(int id, int share) =>
      _api.act(id, 'unshare', {'share': share});

  @override
  Future<Result<ShareOptions>> shareOptions({required int userId}) =>
      _on(userId, _api.fetchShareOptions);

  @override
  Future<Result<CounsellingFlag>> raiseFlag(
    int student,
    String note, {
    required int userId,
  }) => _on(userId, (c) => _api.raiseFlag(c, student, note));

  @override
  Future<Result<void>> clearFlag(int id, String note) =>
      _api.clearFlag(id, note);

  @override
  Future<Result<int>> freeze(
    int student,
    FreezeDraft draft, {
    required int userId,
  }) => _on(userId, (c) => _api.freeze(draft.body(c, student)));

  @override
  Future<Result<void>> lift(int id, String note) => _api.lift(id, note);

  @override
  Future<FreezeList?> cachedFreezes({
    required int userId,
    bool lifted = false,
  }) => _cached.read(
    _key(userId, lifted ? 'freezes_lifted' : 'freezes'),
    FreezeList.fromJson,
  );

  @override
  Future<Result<FreezeList>> fetchFreezes({
    required int userId,
    bool lifted = false,
  }) => _cached.fetch(
    _key(userId, lifted ? 'freezes_lifted' : 'freezes'),
    () => _on(userId, (c) => _api.fetchFreezes(c, lifted: lifted)),
    (v) => v.toJson(),
  );

  @override
  Future<RecommendationList?> cachedRecommendations({
    required int userId,
    bool decided = false,
  }) => _cached.read(
    _key(userId, decided ? 'recs_decided' : 'recs'),
    RecommendationList.fromJson,
  );

  @override
  Future<Result<RecommendationList>> fetchRecommendations({
    required int userId,
    bool decided = false,
  }) => _cached.fetch(
    _key(userId, decided ? 'recs_decided' : 'recs'),
    () => _on(userId, (c) => _api.fetchRecommendations(c, decided: decided)),
    (v) => v.toJson(),
  );

  @override
  Future<Result<Recommendation>> recommend(
    int student,
    RecommendDraft draft, {
    required int userId,
  }) => _on(userId, (c) => _api.recommend(draft.body(c, student)));

  @override
  Future<Result<Recommendation>> decline(int id, String note) =>
      _api.decline(id, note);

  @override
  Future<SharedNotes?> cachedShared({required int userId}) =>
      _cached.read(_key(userId, 'shared'), SharedNotes.fromJson);

  @override
  Future<Result<SharedNotes>> fetchShared({required int userId}) =>
      _cached.fetch(
        _key(userId, 'shared'),
        () => _on(userId, _api.fetchShared),
        (v) => v.toJson(),
      );
}
