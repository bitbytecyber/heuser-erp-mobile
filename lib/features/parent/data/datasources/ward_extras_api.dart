import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';

/// The parent features the web still serves from the older module APIs
/// (`portal/`, `fee_challan/`, `crp/`): fees and the bank
/// voucher, printed challans, homework, exam timetables and Career
/// Readiness. Ward checks run on the server for each call.
class WardExtrasApi {
  /// Creates the api.
  WardExtrasApi(this._dio);

  final Dio _dio;

  /// `me/fees/`: every Ward's bills and payments in one household ledger.
  static const fees = 'api/v1/me/fees/';

  /// `me/fees/{invoice}/challan/`: a bill's bank voucher (PDF).
  static String feeChallan(int invoice) => '$fees$invoice/challan/';

  /// `me/child-challans/` (`?student_id=`)
  static const challans = 'api/v1/me/child-challans/';

  /// `me/child-challans/{id}/download/`
  static String challanDownload(int id) => '$challans$id/download/';

  /// `me/child-assignments/` (`?student_id=`)
  static const homework = 'api/v1/me/child-assignments/';

  /// `me/child-exam-schedules/` (`?student_id=`)
  static const exams = 'api/v1/me/child-exam-schedules/';

  /// `crp/parent/` (`?ward=`)
  static const crp = 'api/v1/crp/parent/';

  /// `crp/parent/withdrawals/{id}/appeal/` (`{ward, grounds}`)
  static String crpAppeal(int withdrawal) =>
      '${crp}withdrawals/$withdrawal/appeal/';

  /// `GET me/fees/` (household). `enabled: false` is configuration.
  Future<Result<StudentFees>> fetchFees() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(fees);
    return StudentFees.fromJson(r.data!);
  });

  /// `GET me/fees/{invoice}/challan/`
  Future<Result<Uint8List>> fetchFeeChallan(int invoice) =>
      safeCall(() => getBytes(_dio, feeChallan(invoice)));

  /// `GET me/child-challans/?student_id=`
  Future<Result<WardChallans>> fetchChallans(int ward) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      challans,
      queryParameters: {'student_id': ward},
    );
    return WardChallans.fromJson(r.data!);
  });

  /// `GET me/child-challans/{id}/download/`
  Future<Result<Uint8List>> fetchChallanPdf(int id) =>
      safeCall(() => getBytes(_dio, challanDownload(id)));

  /// `GET me/child-assignments/?student_id=`
  Future<Result<WardHomework>> fetchHomework(int ward) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      homework,
      queryParameters: {'student_id': ward},
    );
    return WardHomework.fromJson(r.data!);
  });

  /// `GET me/child-exam-schedules/?student_id=`
  Future<Result<WardExams>> fetchExams(int ward) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      exams,
      queryParameters: {'student_id': ward},
    );
    return WardExams.fromJson(r.data!);
  });

  /// `GET crp/parent/?ward=`
  Future<Result<WardCrp>> fetchCrp(int ward) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      crp,
      queryParameters: {'ward': ward},
    );
    return WardCrp.fromJson(r.data!);
  });

  /// `POST crp/parent/withdrawals/{id}/appeal/ {ward, grounds}`: the appeal's
  /// id. A refusal is `400 {code, detail}`.
  Future<Result<int>> appealCrp(int ward, int withdrawal, String grounds) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          crpAppeal(withdrawal),
          data: {'ward': ward, 'grounds': grounds},
        );
        return (r.data!['id'] as num).toInt();
      });
}
