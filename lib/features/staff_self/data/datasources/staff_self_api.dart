import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/payslip.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_card.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_complaint.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_leave.dart';

/// A member of staff's own HR records: leave (`portal/views.py`
/// `MeLeave*`, behind the `portal` and `staff_leave` switches), payslips
/// (`payroll`), the card (`id_cards`), attendance with HR and complaints
/// (`hr/api.py`, never switched off).
class StaffSelfApi {
  /// Creates the api.
  StaffSelfApi(this._dio);

  final Dio _dio;

  /// `me/leave-balances/?campus=`
  static const leaveBalances = 'api/v1/me/leave-balances/';

  /// `me/leave-types/?campus=`
  static const leaveTypes = 'api/v1/me/leave-types/';

  /// `me/leave-requests/`
  static const leaveRequests = 'api/v1/me/leave-requests/';

  /// `me/leave-requests/{id}/cancel/`
  static String cancelLeave(String id) => '$leaveRequests$id/cancel/';

  /// `payroll/me/payslips/`
  static const payslips = 'api/v1/payroll/me/payslips/';

  /// `payroll/me/payslips/{id}/pdf/`
  static String payslipPdf(String id) => '$payslips$id/pdf/';

  /// `hr/me/?month=`
  static const hrMe = 'api/v1/hr/me/';

  /// `id-cards/me/`
  static const card = 'api/v1/id-cards/me/';

  /// `id-cards/me/barcode/`
  static const cardBarcode = '${card}barcode/';

  /// `hr/complaints/`
  static const complaints = 'api/v1/hr/complaints/';

  /// `hr/complaints/{id}/`
  static String complaint(int id) => '$complaints$id/';

  /// `hr/options/?campus=`
  static const hrOptions = 'api/v1/hr/options/';

  Future<Object?> _get(String path, [Map<String, Object?>? q]) async =>
      (await _dio.get<Object?>(path, queryParameters: q)).data;

  /// `GET me/leave-balances/?campus=`
  Future<Result<LeaveBalances>> fetchBalances(int campus) => safeCall(
    () async => LeaveBalances.fromJson(
      unwrapEnvelope(await _get(leaveBalances, {'campus': campus})),
    ),
  );

  /// `GET me/leave-types/?campus=`
  Future<Result<List<StaffLeaveType>>> fetchTypes(int campus) => safeCall(
    () async => [
      for (final x
          in (await _get(leaveTypes, {'campus': campus}) as List? ?? const []))
        if (x is Map<String, dynamic>) StaffLeaveType.fromJson(x),
    ],
  );

  /// `GET me/leave-requests/` (a plain list, newest first).
  Future<Result<List<StaffLeaveRequest>>> fetchRequests() => safeCall(
    () async => [
      for (final x in (await _get(leaveRequests) as List? ?? const []))
        if (x is Map<String, dynamic>) StaffLeaveRequest.fromJson(x),
    ],
  );

  /// `POST me/leave-requests/`
  Future<Result<StaffLeaveRequest>> apply(Map<String, Object?> body) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          leaveRequests,
          data: body,
        );
        return StaffLeaveRequest.fromJson(unwrapEnvelope(r.data));
      });

  /// `POST me/leave-requests/{id}/cancel/`
  Future<Result<StaffLeaveRequest>> cancel(String id) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      cancelLeave(id),
      data: const <String, Object?>{},
    );
    return StaffLeaveRequest.fromJson(unwrapEnvelope(r.data));
  });

  /// `GET payroll/me/payslips/`
  Future<Result<Payslips>> fetchPayslips() => safeCall(
    () async => Payslips.fromJson(unwrapEnvelope(await _get(payslips))),
  );

  /// `GET payroll/me/payslips/{id}/pdf/`
  Future<Result<Uint8List>> fetchPayslipPdf(String id) => safeCall(() async {
    final r = await _dio.get<List<int>>(
      payslipPdf(id),
      options: Options(responseType: ResponseType.bytes),
    );
    return Uint8List.fromList(r.data ?? const []);
  });

  /// `GET hr/me/?month=`
  Future<Result<MyHr>> fetchHr({String? month}) => safeCall(
    () async =>
        MyHr.fromJson(unwrapEnvelope(await _get(hrMe, {'month': ?month}))),
  );

  /// `GET id-cards/me/`
  Future<Result<StaffCard>> fetchCard() => safeCall(
    () async => StaffCard.fromJson(unwrapEnvelope(await _get(card))),
  );

  /// `GET id-cards/me/barcode/` (SVG text).
  Future<Result<String>> fetchBarcode() => safeCall(() async {
    final r = await _dio.get<String>(
      cardBarcode,
      options: Options(responseType: ResponseType.plain),
    );
    return r.data ?? '';
  });

  /// `GET hr/complaints/?campus=`
  Future<Result<ComplaintList>> fetchComplaints(int campus) => safeCall(
    () async => ComplaintList.fromJson(
      unwrapEnvelope(await _get(complaints, {'campus': campus})),
    ),
  );

  /// `GET hr/complaints/{id}/`
  Future<Result<StaffComplaint>> fetchComplaint(int id) => safeCall(
    () async =>
        StaffComplaint.fromJson(unwrapEnvelope(await _get(complaint(id)))),
  );

  /// `GET hr/options/?campus=` (the people and categories).
  Future<Result<ComplaintOptions>> fetchOptions(int campus) => safeCall(
    () async => ComplaintOptions.fromJson(
      unwrapEnvelope(await _get(hrOptions, {'campus': campus})),
    ),
  );

  /// `POST hr/complaints/`
  Future<Result<StaffComplaint>> file(Map<String, Object?> body) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(complaints, data: body);
        return StaffComplaint.fromJson(unwrapEnvelope(r.data));
      });
}
