import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';

/// Appeals under §49.2 (`student-portal/appeals/`): open while the student
/// is suspended. Refusals are `400 {code, detail, details}`.
class AppealsApi {
  /// Creates the api.
  AppealsApi(this._dio);

  final Dio _dio;

  /// `student-portal/appeals/`
  static const appeals = 'api/v1/student-portal/appeals/';

  /// `GET appeals/`
  Future<Result<StudentAppeals>> fetch() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(appeals);
    return StudentAppeals.fromJson(r.data!);
  });

  /// `POST appeals/ {kind, id, grounds}`: the appeal as filed.
  Future<Result<AppealRow>> file({
    required String kind,
    required int id,
    required String grounds,
  }) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      appeals,
      data: {'kind': kind, 'id': id, 'grounds': grounds},
    );
    return AppealRow.fromJson(r.data!);
  });
}
