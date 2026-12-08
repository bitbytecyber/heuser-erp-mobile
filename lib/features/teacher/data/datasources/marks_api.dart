import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/quiz_options.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';

/// Assessments and marks (`assessment_ops/api.py`, `api_teaching.py`). Rule
/// breaks come back as `{code, detail, details}` (`400`, or `403` for
/// `not_your_section`).
class MarksApi {
  /// Creates the api.
  MarksApi(this._dio);

  final Dio _dio;

  /// `my-teaching/assessments/?campus=`
  static const mine = 'api/v1/my-teaching/assessments/';

  /// `assessment-ops/assessments/` (declare a quiz).
  static const sittings = 'api/v1/assessment-ops/assessments/';

  /// `assessment-ops/options/?campus=`
  static const options = 'api/v1/assessment-ops/options/';

  /// `assessment-ops/assessments/{id}/`
  static String sitting(int id) => '$sittings$id/';

  /// `assessment-ops/assessments/{id}/marks/`
  static String marks(int id) => '$sittings$id/marks/';

  /// `assessment-ops/assessments/{id}/submit/`
  static String submit(int id) => '$sittings$id/submit/';

  /// `GET my-teaching/assessments/?campus=`: the sittings of the sections
  /// the caller teaches (a bare array).
  Future<Result<MySittings>> fetchMine(int campus) => safeCall(() async {
    final r = await _dio.get<List<dynamic>>(
      mine,
      queryParameters: {'campus': campus},
    );
    return MySittings.fromServer(r.data ?? const []);
  });

  /// `GET assessments/{id}/`
  Future<Result<SittingDetail>> fetchSitting(int id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(sitting(id));
    return SittingDetail.fromJson(unwrapEnvelope(r.data));
  });

  /// `POST assessments/{id}/marks/ {rows}` → `{entered, changed}`. Never
  /// retried here: the sheet's queue owns re-sending.
  Future<Result<ScoresSaved>> sendMarks(PendingScores p) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      marks(p.assessment),
      data: p.body(),
    );
    final d = unwrapEnvelope(r.data);
    return (
      entered: (d['entered'] as num?)?.toInt() ?? 0,
      changed: (d['changed'] as num?)?.toInt() ?? 0,
    );
  });

  /// `POST assessments/{id}/submit/ {group}`
  Future<Result<void>> submitSection(int id, int group) => safeCall(() async {
    await _dio.post<Map<String, dynamic>>(submit(id), data: {'group': group});
  });

  /// `GET assessment-ops/options/?campus=`
  Future<Result<QuizOptions>> fetchOptions(int campus) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      options,
      queryParameters: {'campus': campus},
    );
    return QuizOptions.fromJson(unwrapEnvelope(r.data));
  });

  /// `POST assessment-ops/assessments/` (a quiz) → the new id.
  Future<Result<int>> declare(QuizDraft q) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(sittings, data: q.body());
    return (unwrapEnvelope(r.data)['id'] as num).toInt();
  });
}
