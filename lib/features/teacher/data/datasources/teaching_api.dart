import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teaching_context.dart';

/// A teacher's week and day: the campus they work on (`campuses/`), the
/// classes they take (`my-teaching/week/`, `assessment_ops/api_teaching.py`)
/// and Today in one read (`my-teaching/home/`).
class TeachingApi {
  /// Creates the api.
  TeachingApi(this._dio);

  final Dio _dio;

  /// `campuses/` (enveloped page).
  static const campuses = 'api/v1/campuses/';

  /// `my-teaching/week/?week=YYYY-MM-DD`
  static const week = 'api/v1/my-teaching/week/';

  /// `my-teaching/home/?date=YYYY-MM-DD`
  static const home = 'api/v1/my-teaching/home/';

  /// `GET campuses/`: the first active campus and its year; a
  /// [Failure.notFound] when the account sees no campus.
  Future<Result<TeachingContext>> fetchContext() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(campuses);
    return TeachingContext.fromCampuses(unwrapEnvelope(r.data)) ??
        // ignore: only_throw_errors, safeCall turns a thrown Failure into Left.
        (throw const Failure.notFound());
  });

  /// `GET my-teaching/week/?week=` for the week holding [day].
  Future<Result<MyWeek>> fetchWeek(DateTime day) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      week,
      queryParameters: {'week': isoDay(day)},
    );
    return MyWeek.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET my-teaching/home/?date=`: the day's classes and the next one, the
  /// registers the caller may mark (`null` without a marking role), the
  /// homework with hand-ins waiting and the question counts. Reads only.
  Future<Result<TeacherHome>> fetchHome(
    DateTime day,
    TeachingContext context,
  ) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      home,
      queryParameters: {'date': isoDay(day)},
    );
    return TeacherHome.fromServer(unwrapEnvelope(r.data), context);
  });
}
