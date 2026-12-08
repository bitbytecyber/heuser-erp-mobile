import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';

/// The student's homework and Guided Study (`/api/v1/student-portal/…`,
/// `assessment_ops/api_student.py`). Every call answers a Restriction with
/// a 403. Reading never writes on the server.
class HomeworkApi {
  /// Creates the api.
  HomeworkApi(this._dio);

  final Dio _dio;

  /// `student-portal/homework/`
  static const list = '${StudentApi.base}homework/';

  /// `student-portal/homework/{id}/`
  static String detail(String id) => '$list$id/';

  /// `student-portal/homework/{id}/submit/`
  static String submit(String id) => '${detail(id)}submit/';

  /// `student-portal/guided-study/`
  static const guidedStudy = '${StudentApi.base}guided-study/';

  /// `GET homework/`
  Future<Result<HomeworkList>> fetchList() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(list);
    return HomeworkList.fromJson(r.data!);
  });

  /// `GET homework/{id}/`; `404` when it is not for one of their subjects.
  Future<Result<HomeworkItem>> fetchDetail(String id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(detail(id));
    return HomeworkItem.fromJson(r.data!);
  });

  /// `POST homework/{id}/submit/` (multipart `text` + repeated
  /// `attachments`). Handing in again replaces the earlier files; a marked
  /// piece answers `400 ALREADY_GRADED`, an empty one `400 EMPTY_SUBMISSION`.
  Future<Result<HomeworkItem>> handIn(
    String id, {
    required String text,
    List<UploadFile> files = const [],
  }) => safeCall(() async {
    final form = FormData.fromMap({
      'text': text,
      if (files.isNotEmpty) 'attachments': await multipartFiles(files),
    });
    final r = await _dio.post<Map<String, dynamic>>(
      submit(id),
      data: form,
      options: uploadOptions(),
    );
    return HomeworkItem.fromJson(r.data!);
  });

  /// `GET` a homework or submission file by its absolute [url].
  Future<Result<Uint8List>> download(String url) =>
      safeCall(() => getBytes(_dio, url));

  /// `GET guided-study/`
  Future<Result<GuidedStudy>> fetchGuidedStudy() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(guidedStudy);
    return GuidedStudy.fromJson(r.data!);
  });
}
