import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';

/// The class register (`academic_ops/api.py`): one class's roster with each
/// student's mark and starting state, and marking it. Rule breaks come back
/// as `{code, detail, details}` (`400`; `403 not_your_class`).
class RegisterApi {
  /// Creates the api.
  RegisterApi(this._dio);

  final Dio _dio;

  /// `academic-ops/sessions/{id}/register/`
  static String register(int session) =>
      'api/v1/academic-ops/sessions/$session/register/';

  /// `academic-ops/sessions/{id}/mark/`
  static String mark(int session) =>
      'api/v1/academic-ops/sessions/$session/mark/';

  /// `GET sessions/{id}/register/`
  Future<Result<SessionRegister>> fetchRegister(int session) =>
      safeCall(() async {
        final r = await _dio.get<Map<String, dynamic>>(register(session));
        return SessionRegister.fromJson(unwrapEnvelope(r.data));
      });

  /// `POST sessions/{id}/mark/ {marks, actual_start?, actual_end?}`. Never
  /// retried here: the register bloc's queue owns re-sending. Sending the
  /// same marks twice is harmless (the server skips unchanged ones).
  Future<Result<MarkResult>> markSession(PendingMarks p) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      mark(p.session),
      data: p.body(),
    );
    return MarkResult.fromJson(unwrapEnvelope(r.data));
  });
}
