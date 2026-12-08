import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/session_check.dart';

/// Counselling (`subject_change/api.py`, mounted at
/// `/api/v1/subject-change/`). Errors are `{code, detail}` (`OpsError`).
class CounsellingApi {
  /// Creates the api.
  CounsellingApi(this._dio);

  final Dio _dio;

  /// `counselling/`
  static const sessions = 'api/v1/subject-change/counselling/';

  /// `counselling/students/`
  static const students = '${sessions}students/';

  /// `counselling/check/`
  static const check = '${sessions}check/';

  /// `counselling/freezes/`
  static const freezes = '${sessions}freezes/';

  /// `counselling/recommendations/`
  static const recommendations = '${sessions}recommendations/';

  /// `counselling/shared/`
  static const shared = '${sessions}shared/';

  /// `counselling/share-options/`
  static const shareOptionsPath = '${sessions}share-options/';

  /// `counselling/{id}/`
  static String session(int id) => '$sessions$id/';

  /// `counselling/{id}/{action}/`
  static String action(int id, String action) => '$sessions$id/$action/';

  /// `commitments/{id}/{outcome}/`
  static String commitment(int id, String outcome) =>
      'api/v1/subject-change/commitments/$id/$outcome/';

  /// `counselling/flags/{id}/clear/`
  static String clearFlagPath(int id) => '${sessions}flags/$id/clear/';

  /// `counselling/freezes/{id}/lift/`
  static String liftPath(int id) => '$freezes$id/lift/';

  /// `counselling/recommendations/{id}/decline/`
  static String declinePath(int id) => '$recommendations$id/decline/';

  Future<Map<String, dynamic>> _get(
    String path,
    Map<String, Object?> q,
  ) async => unwrapEnvelope(
    (await _dio.get<Map<String, dynamic>>(path, queryParameters: q)).data,
  );

  Future<Map<String, dynamic>> _post(String path, Object body) async =>
      unwrapEnvelope(
        (await _dio.post<Map<String, dynamic>>(path, data: body)).data,
      );

  /// `GET counselling/students/?campus=`
  Future<Result<MyStudents>> fetchStudents(int campus) => safeCall(
    () async => MyStudents.fromJson(await _get(students, {'campus': campus})),
  );

  /// `GET counselling/?campus=&student=` or `&mine=1`.
  Future<Result<SessionList>> fetchSessions(int campus, {int? student}) =>
      safeCall(
        () async => SessionList.fromJson(
          await _get(sessions, {
            'campus': campus,
            if (student != null) 'student': student else 'mine': 1,
          }),
        ),
      );

  /// `GET counselling/{id}/`
  Future<Result<CounsellingSession>> fetchSession(int id) => safeCall(
    () async => CounsellingSession.fromJson(await _get(session(id), const {})),
  );

  /// `GET counselling/check/?campus=&student=&scheduled_at=&duration_minutes=`
  Future<Result<SessionCheck>> fetchCheck(
    int campus,
    int student,
    DateTime at,
    int minutes,
  ) => safeCall(
    () async => SessionCheck.fromJson(
      await _get(check, {
        'campus': campus,
        'student': student,
        'scheduled_at': at.toUtc().toIso8601String(),
        'duration_minutes': minutes,
      }),
    ),
  );

  /// `POST counselling/`
  Future<Result<CounsellingSession>> create(Map<String, Object?> body) =>
      safeCall(
        () async => CounsellingSession.fromJson(await _post(sessions, body)),
      );

  /// `POST counselling/{id}/{action}/`
  Future<Result<CounsellingSession>> act(
    int id,
    String name, [
    Map<String, Object?> body = const {},
  ]) => safeCall(
    () async =>
        CounsellingSession.fromJson(await _post(action(id, name), body)),
  );

  /// `POST commitments/{id}/{outcome}/ {note}`
  Future<Result<CounsellingSession>> closeCommitment(
    int id,
    String outcome,
    String note,
  ) => safeCall(
    () async => CounsellingSession.fromJson(
      await _post(commitment(id, outcome), {'note': note}),
    ),
  );

  /// `GET counselling/share-options/?campus=`
  Future<Result<ShareOptions>> fetchShareOptions(int campus) => safeCall(
    () async =>
        ShareOptions.fromJson(await _get(shareOptionsPath, {'campus': campus})),
  );

  /// `POST counselling/students/ {campus, student, note}`
  Future<Result<CounsellingFlag>> raiseFlag(
    int campus,
    int student,
    String note,
  ) => safeCall(
    () async => CounsellingFlag.fromJson(
      await _post(students, {
        'campus': campus,
        'student': student,
        'note': note,
      }),
    ),
  );

  /// `POST counselling/flags/{id}/clear/ {note}`
  Future<Result<void>> clearFlag(int id, String note) =>
      safeCall<void>(() async {
        await _post(clearFlagPath(id), {'note': note});
      });

  /// `POST counselling/freezes/` → `{id}`
  Future<Result<int>> freeze(Map<String, Object?> body) =>
      safeCall(() async => (await _post(freezes, body))['id'] as int);

  /// `POST counselling/freezes/{id}/lift/ {note}`
  Future<Result<void>> lift(int id, String note) => safeCall<void>(() async {
    await _post(liftPath(id), {'note': note});
  });

  /// `GET counselling/freezes/?campus=&status=in_force|lifted`
  Future<Result<FreezeList>> fetchFreezes(int campus, {bool lifted = false}) =>
      safeCall(
        () async => FreezeList.fromJson(
          await _get(freezes, {
            'campus': campus,
            'status': lifted ? 'lifted' : 'in_force',
          }),
        ),
      );

  /// `GET counselling/recommendations/?campus=&status=open|closed`
  Future<Result<RecommendationList>> fetchRecommendations(
    int campus, {
    bool decided = false,
  }) => safeCall(
    () async => RecommendationList.fromJson(
      await _get(recommendations, {
        'campus': campus,
        'status': decided ? 'closed' : 'open',
      }),
    ),
  );

  /// `POST counselling/recommendations/`
  Future<Result<Recommendation>> recommend(Map<String, Object?> body) =>
      safeCall(
        () async => Recommendation.fromJson(await _post(recommendations, body)),
      );

  /// `POST counselling/recommendations/{id}/decline/ {note}`
  Future<Result<Recommendation>> decline(int id, String note) => safeCall(
    () async =>
        Recommendation.fromJson(await _post(declinePath(id), {'note': note})),
  );

  /// `GET counselling/shared/?campus=`
  Future<Result<SharedNotes>> fetchShared(int campus) => safeCall(
    () async => SharedNotes.fromJson(await _get(shared, {'campus': campus})),
  );
}
