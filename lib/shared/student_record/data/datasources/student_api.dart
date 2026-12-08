import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/issued_report.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';

/// Student portal endpoints (`/api/v1/student-portal/…`). A Restriction is
/// answered by `home/` as data (200), never as an error.
class StudentApi {
  /// Creates the api.
  StudentApi(this._dio);

  final Dio _dio;

  /// `student-portal/`
  static const base = 'api/v1/student-portal/';

  /// `student-portal/home/`
  static const home = '${base}home/';

  /// `GET home/`: the Today tab in one request.
  Future<Result<StudentHome>> fetchHome() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(home);
    return StudentHome.fromJson(r.data!);
  });

  /// `student-portal/timetable/` (`?week=YYYY-MM-DD`, any day of the week).
  static const timetable = '${base}timetable/';

  /// `student-portal/results/`
  static const results = '${base}results/';

  /// `student-portal/reports/`
  static const reports = '${base}reports/';

  /// `student-portal/downloads/`
  static const downloads = '${base}downloads/';

  /// `student-portal/transcript/pdf/`
  static const transcriptPdf = '${base}transcript/pdf/';

  /// `student-portal/fees/`
  static const fees = '${base}fees/';

  /// `student-portal/id-card/`
  static const idCard = '${base}id-card/';

  /// `student-portal/id-card/barcode/` (`?output=svg|png`)
  static const idCardBarcode = '${idCard}barcode/';

  /// `student-portal/fees/{invoice}/challan/`
  static String challan(int invoice) => '$fees$invoice/challan/';

  /// `student-portal/leave/`
  static const leave = '${base}leave/';

  /// `student-portal/counselling/`
  static const counselling = '${base}counselling/';

  /// `student-portal/leave/{id}/withdraw/`
  static String withdrawLeave(int id) => '$leave$id/withdraw/';

  /// `student-portal/commitments/{id}/accept/` or `…/reject/`
  static String answerCommitment(int id, {required bool accept}) =>
      '${base}commitments/$id/${accept ? 'accept' : 'reject'}/';

  /// `student-portal/reports/{id}/pdf/`
  static String reportPdf(int id) => '$reports$id/pdf/';

  /// `GET timetable/?week=`: the week containing [day].
  Future<Result<TimetableWeek>> fetchWeek(DateTime day) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      timetable,
      queryParameters: {'week': _iso(day)},
    );
    return TimetableWeek.fromJson(r.data!);
  });

  /// `GET results/`: marks, upcoming assessments.
  Future<Result<StudentResults>> fetchResults() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(results);
    return StudentResults.fromJson(r.data!);
  });

  /// `GET reports/`: issued reports, newest first.
  Future<Result<List<IssuedReport>>> fetchReports() => safeCall(() async {
    final r = await _dio.get<List<dynamic>>(reports);
    return [
      for (final x in r.data ?? const <dynamic>[])
        IssuedReport.fromJson(x as Map<String, dynamic>),
    ];
  });

  /// `GET downloads/`: the finance download lock.
  Future<Result<DownloadsStatus>> fetchDownloads() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(downloads);
    return DownloadsStatus.fromJson(r.data!);
  });

  /// `GET reports/{id}/pdf/`; `403 finance_not_cleared` while fees are due.
  Future<Result<Uint8List>> fetchReportPdf(int id) => _pdf(reportPdf(id));

  /// `GET transcript/pdf/`; same finance lock.
  Future<Result<Uint8List>> fetchTranscriptPdf() => _pdf(transcriptPdf);

  /// `student-portal/probation/{id}/letter/`
  static String probationLetter(int id) => '${base}probation/$id/letter/';

  /// `GET probation/{id}/letter/`: the student's own probation letter (§10.3).
  Future<Result<Uint8List>> fetchProbationLetter(int id) =>
      _pdf(probationLetter(id));

  /// `GET fees/`: the student's bills (or `enabled: false`).
  Future<Result<StudentFees>> fetchFees() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(fees);
    return StudentFees.fromJson(r.data!);
  });

  /// `GET fees/{id}/challan/`: the bank voucher of an unpaid bill. Errors
  /// carry `{code, detail}` (`BILL_NOT_YOURS`, `BILL_NOT_PRINTABLE`,
  /// `VOUCHER_NOT_RENDERED`); the `detail` is shown verbatim.
  Future<Result<Uint8List>> fetchChallanPdf(int invoice) =>
      _pdf(challan(invoice));

  /// `GET id-card/`
  Future<Result<IdCard>> fetchIdCard() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(idCard);
    return IdCard.fromJson(r.data!);
  });

  /// `GET id-card/barcode/?output=svg`: the barcode as SVG markup (it needs
  /// the session, so it cannot be a plain image URL).
  Future<Result<String>> fetchBarcodeSvg() => safeCall(() async {
    final r = await _dio.get<String>(
      idCardBarcode,
      queryParameters: {'output': 'svg'},
      options: Options(responseType: ResponseType.plain),
    );
    return r.data ?? '';
  });

  /// `GET leave/`
  Future<Result<StudentLeave>> fetchLeave() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(leave);
    return StudentLeave.fromJson(r.data!);
  });

  /// `POST leave/` (multipart): dates, the reason and an optional document
  /// under 5 MB. A refusal is `400 {code, detail, details: {field}}`.
  Future<Result<LeaveRow>> submitLeave({
    required DateTime start,
    required DateTime end,
    required String reason,
    String? filePath,
    String? fileName,
  }) => safeCall(() async {
    final form = FormData.fromMap({
      'start_date': _iso(start),
      'end_date': _iso(end),
      'reason': reason,
      if (filePath != null)
        'document': await MultipartFile.fromFile(filePath, filename: fileName),
    });
    final r = await _dio.post<Map<String, dynamic>>(
      leave,
      data: form,
      options: Options(sendTimeout: const Duration(seconds: 60)),
    );
    return LeaveRow.fromJson(r.data!);
  });

  /// `POST leave/{id}/withdraw/` while pending.
  Future<Result<LeaveRow>> withdraw(int id) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(withdrawLeave(id));
    return LeaveRow.fromJson(r.data!);
  });

  /// `GET counselling/`
  Future<Result<StudentCounselling>> fetchCounselling() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(counselling);
    return StudentCounselling.fromJson(r.data!);
  });

  /// `POST commitments/{id}/accept/` or `reject/ {reason}`.
  Future<Result<Commitment>> answer(
    int id, {
    required bool accept,
    String reason = '',
  }) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      answerCommitment(id, accept: accept),
      data: {if (!accept) 'reason': reason},
    );
    return Commitment.fromJson(r.data!);
  });

  Future<Result<Uint8List>> _pdf(String path) => safeCall(() async {
    try {
      final r = await _dio.get<List<int>>(
        path,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(seconds: 60),
        ),
      );
      return Uint8List.fromList(r.data ?? const []);
    } on DioException catch (e) {
      // A bytes request gets its error body as bytes too: decode the JSON so
      // the official `detail` (e.g. the finance lock text) reaches the user.
      throw _withJsonBody(e);
    }
  });

  static DioException _withJsonBody(DioException e) {
    final res = e.response;
    final data = res?.data;
    if (res == null || data is! List<int>) return e;
    try {
      final decoded = jsonDecode(utf8.decode(data));
      return e.copyWith(
        response: Response<dynamic>(
          requestOptions: res.requestOptions,
          statusCode: res.statusCode,
          headers: res.headers,
          data: decoded,
        ),
      );
    } on Object {
      return e;
    }
  }

  static String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
