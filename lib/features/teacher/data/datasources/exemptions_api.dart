import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';

/// Exemptions (`academic_ops/api_exemptions.py`, capability
/// `exemption.issue`): students an Issuer pulls out of class for a window,
/// Excused in the register; ended early, or one student at a time when they
/// come back.
class ExemptionsApi {
  /// Creates the api.
  ExemptionsApi(this._dio);

  final Dio _dio;

  /// `academic-ops/exemptions/`
  static const list = 'api/v1/academic-ops/exemptions/';

  /// `…/options/?campus=`
  static const options = '${list}options/';

  /// `…/students/?campus=&q=`
  static const students = '${list}students/';

  /// `…/groups/?campus=&q=`
  static const groups = '${list}groups/';

  /// `…/preview/`
  static const preview = '${list}preview/';

  /// `…/{id}/`
  static String one(int id) => '$list$id/';

  /// `…/{id}/release/`
  static String release(int id) => '$list$id/release/';

  /// `…/{id}/cancel/`
  static String cancel(int id) => '$list$id/cancel/';

  /// `…/groups/{id}/students/?date=`
  static String groupStudents(int id) => '$groups$id/students/';

  /// `GET exemptions/?campus=&status=`
  Future<Result<ExemptionList>> fetchList(int campus, String status) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          list,
          queryParameters: {'campus': campus, 'status': status},
        );
        return ExemptionList.fromJson(unwrapEnvelope(r.data));
      });

  /// `GET exemptions/{id}/`
  Future<Result<Exemption>> fetchOne(int id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(one(id));
    return Exemption.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET exemptions/options/?campus=`
  Future<Result<ExemptionOptions>> fetchOptions(int campus) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          options,
          queryParameters: {'campus': campus},
        );
        return ExemptionOptions.fromJson(unwrapEnvelope(r.data));
      });

  /// `GET exemptions/students/?campus=&q=` (two letters at least).
  Future<Result<List<ExemptStudent>>> searchStudents(int campus, String q) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          students,
          queryParameters: {'campus': campus, 'q': q},
        );
        return [
          for (final s
              in unwrapEnvelope(r.data)['students'] as List? ?? const [])
            if (s is Map<String, dynamic>)
              ExemptStudent.fromJson({...s, 'student': s['id']}),
        ];
      });

  /// `GET exemptions/groups/?campus=&q=`
  Future<Result<List<ExemptGroup>>> searchGroups(int campus, String q) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          groups,
          queryParameters: {'campus': campus, 'q': q},
        );
        return [
          for (final g in unwrapEnvelope(r.data)['groups'] as List? ?? const [])
            if (g is Map<String, dynamic>) ExemptGroup.fromJson(g),
        ];
      });

  /// `GET exemptions/groups/{id}/students/?date=`
  Future<Result<List<ExemptStudent>>> fetchGroupStudents(int id, String date) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(
          groupStudents(id),
          queryParameters: {'date': date},
        );
        return [
          for (final s
              in unwrapEnvelope(r.data)['students'] as List? ?? const [])
            if (s is Map<String, dynamic>)
              ExemptStudent.fromJson({...s, 'student': s['id']}),
        ];
      });

  /// `POST exemptions/preview/`: writes nothing.
  Future<Result<ExemptPreview>> previewOf(int campus, ExemptionDraft d) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          preview,
          data: d.previewBody(campus),
        );
        return ExemptPreview.fromServer(unwrapEnvelope(r.data));
      });

  /// `POST exemptions/`: a 409 `assessment_clash` carries the clashes.
  Future<Result<Exemption>> create(int campus, ExemptionDraft d) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          list,
          data: d.body(campus),
        );
        return Exemption.fromJson(unwrapEnvelope(r.data));
      });

  /// `POST exemptions/{id}/release/ {students?}`: the named students came
  /// back (all of them, ending it early, when [students] is empty).
  Future<Result<Exemption>> releaseStudents(int id, List<int> students) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          release(id),
          data: {if (students.isNotEmpty) 'students': students},
        );
        return Exemption.fromJson(unwrapEnvelope(r.data));
      });

  /// `POST exemptions/{id}/cancel/`
  Future<Result<Exemption>> cancelOne(int id) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(cancel(id));
    return Exemption.fromJson(unwrapEnvelope(r.data));
  });
}
