import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/datasources/staff_self_api.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../staff_fixtures.dart';

/// Answers the barcode and PDF paths with raw bytes, the rest as JSON.
class _RawAdapter implements HttpClientAdapter {
  _RawAdapter(this.json);
  final PathAdapter json;
  @override
  Future<ResponseBody> fetch(
    RequestOptions o,
    Stream<Uint8List>? s,
    Future<void>? c,
  ) async {
    if (o.path == StaffSelfApi.cardBarcode) {
      return ResponseBody.fromString(
        File('test/fixtures/staff_self/id_card_barcode.svg').readAsStringSync(),
        200,
      );
    }
    if (o.path.endsWith('/pdf/')) {
      return ResponseBody.fromBytes(utf8.encode('%PDF-1.7'), 200);
    }
    return await json.fetch(o, s, c);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  (StaffSelfApi, PathAdapter) api(Map<String, StubReply> replies) {
    final a = PathAdapter(replies);
    final d = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = _RawAdapter(a);
    return (StaffSelfApi(d), a);
  }

  test('paths end with a slash', () {
    for (final p in [
      StaffSelfApi.leaveBalances,
      StaffSelfApi.leaveTypes,
      StaffSelfApi.leaveRequests,
      StaffSelfApi.cancelLeave('x'),
      StaffSelfApi.payslips,
      StaffSelfApi.payslipPdf('x'),
      StaffSelfApi.hrMe,
      StaffSelfApi.card,
      StaffSelfApi.cardBarcode,
      StaffSelfApi.complaints,
      StaffSelfApi.complaint(1),
      StaffSelfApi.hrOptions,
    ]) {
      expect(p.startsWith('api/v1/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  test('reads parse the captured bodies', () async {
    final (c, a) = api({
      StaffSelfApi.leaveBalances: StubReply(200, staffJson('leave_balances')),
      StaffSelfApi.leaveTypes: StubReply(200, staffJson('leave_types')),
      StaffSelfApi.leaveRequests: StubReply(200, staffJson('leave_requests')),
      StaffSelfApi.payslips: StubReply(200, staffJson('payslips')),
      StaffSelfApi.hrMe: StubReply(200, staffJson('hr_me_nov')),
      StaffSelfApi.card: StubReply(200, staffJson('id_card')),
      StaffSelfApi.complaints: StubReply(200, staffJson('complaints')),
      StaffSelfApi.complaint(1): StubReply(200, staffJson('complaint_1')),
      StaffSelfApi.hrOptions: StubReply(200, staffJson('hr_options')),
    });
    final b = (await c.fetchBalances(1)).valueOrNull!;
    expect(
      (b.onRoster, b.balances.first.name, b.balances.first.remaining),
      (true, 'Annual Leave', '14.00'),
    );
    expect(b.attendance!.requireCheckout, isTrue);
    expect(
      (await c.fetchTypes(1)).valueOrNull!.map((x) => x.code),
      contains('casual'),
    );
    final r = (await c.fetchRequests()).valueOrNull!.single;
    expect((r.isPending, r.leaveTypeName, r.days), (true, 'Casual Leave', 1));
    final p = (await c.fetchPayslips()).valueOrNull!;
    expect(p.results.first.periodLabel, 'November 2026');
    expect(p.results.first.lines.first.label, 'Basic Salary');
    final hr = (await c.fetchHr(month: '2026-11')).valueOrNull!;
    expect(a.requests.last.queryParameters['month'], '2026-11');
    expect(hr.days.where((d) => d.missingCheckout), hasLength(1));
    await c.fetchHr();
    expect(a.requests.last.queryParameters.containsKey('month'), isFalse);
    final card = (await c.fetchCard()).valueOrNull!;
    expect((card.fullName, card.code), ('Sadia Rehman', 'HEU-F1X0Y8WM'));
    expect((await c.fetchBarcode()).valueOrNull, startsWith('<?xml'));
    expect((await c.fetchComplaints(1)).valueOrNull!.canManage, isTrue);
    expect(
      (await c.fetchComplaint(1)).valueOrNull!.history.single.text,
      'Filed.',
    );
    expect(
      (await c.fetchOptions(1)).valueOrNull!.complaintCategories,
      isNotEmpty,
    );
    expect((await c.fetchPayslipPdf('x')).valueOrNull, utf8.encode('%PDF-1.7'));
  });

  test('writes and a refusal', () async {
    final (c, a) = api({
      'POST ${StaffSelfApi.leaveRequests}': StubReply(
        201,
        (staffJson('leave_requests')! as List).first,
      ),
      'POST ${StaffSelfApi.cancelLeave('x')}': StubReply(
        200,
        (staffJson('leave_requests_withdrawn')! as List).first,
      ),
      'POST ${StaffSelfApi.complaints}': StubReply(
        201,
        staffJson('complaint_1'),
      ),
      'POST ${StaffSelfApi.cancelLeave('y')}': const StubReply(400, {
        'code': 'NOT_PENDING',
        'detail': 'Only a pending request can be cancelled.',
      }),
    });
    expect((await c.apply({'campus': 1})).valueOrNull!.isPending, isTrue);
    expect((await c.cancel('x')).valueOrNull!.status, 'cancelled');
    expect((await c.file({'campus': 1})).valueOrNull!.id, 1);
    expect(a.requests.map((r) => r.method), everyElement('POST'));
    expect((await c.cancel('y')).failureOrNull, isA<Validation>());
  });
}
