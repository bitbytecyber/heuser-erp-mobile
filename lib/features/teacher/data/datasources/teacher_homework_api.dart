import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';

/// A-Level homework for its teachers (`assessment_ops/api_homework.py`):
/// the groups and their homework, setting it, one piece with every hand-in,
/// and marking a hand-in. Refusals are `400 {code, detail}`.
class TeacherHomeworkApi {
  /// Creates the api.
  TeacherHomeworkApi(this._dio);

  final Dio _dio;

  /// `homework/` (`?academic_year=`; `POST` multipart).
  static const homework = 'api/v1/homework/';

  /// `homework/{id}/`
  static String detail(String id) => '$homework$id/';

  /// `homework/submissions/{id}/grade/`
  static String grade(String submission) =>
      '${homework}submissions/$submission/grade/';

  /// `GET homework/?academic_year=`
  Future<Result<HomeworkBoard>> fetchBoard(int year) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      homework,
      queryParameters: {'academic_year': year},
    );
    return HomeworkBoard.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET homework/{id}/`: every hand-in. A read: a student who joined
  /// after it was set reads as pending under the id their row gets when it
  /// is graded, so grading it works like any other.
  Future<Result<HomeworkDetail>> fetchDetail(String id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(detail(id));
    return HomeworkDetail.fromServer(unwrapEnvelope(r.data));
  });

  /// `POST homework/` multipart: `group`, `title`, `description`,
  /// `assignment_type`, `due_date` (ISO, UTC), `max_marks` and repeated
  /// `attachments`.
  Future<Result<TeacherHomework>> create(NewHomework h) => safeCall(() async {
    final form = FormData.fromMap({
      'group': h.group,
      'title': h.title,
      'description': h.description,
      'assignment_type': h.type,
      if (h.due != null) 'due_date': h.due!.toUtc().toIso8601String(),
      if (h.maxMarks != null) 'max_marks': h.maxMarks,
    });
    for (final f in await multipartFiles(h.files)) {
      form.files.add(MapEntry('attachments', f));
    }
    final r = await _dio.post<Map<String, dynamic>>(
      homework,
      data: form,
      options: uploadOptions(),
    );
    return TeacherHomework.fromJson(unwrapEnvelope(r.data));
  });

  /// `POST homework/submissions/{id}/grade/ {marks_obtained, feedback}`
  Future<Result<GradeResult>> gradeSubmission(
    String submission, {
    required int? marks,
    required String feedback,
  }) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      grade(submission),
      data: {'marks_obtained': marks, 'feedback': feedback},
    );
    return GradeResult.fromJson(unwrapEnvelope(r.data));
  });
}
