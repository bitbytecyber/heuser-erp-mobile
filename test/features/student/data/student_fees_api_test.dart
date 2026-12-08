import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

/// Answers with a raw (non-JSON) body, as the barcode endpoint does.
class _Raw implements HttpClientAdapter {
  _Raw(this.body, this.type);
  final String body;
  final String type;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      body,
      200,
      headers: {
        Headers.contentTypeHeader: [type],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  (StudentApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (StudentApi(dio), adapter);
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(StudentApi.fees, 'api/v1/student-portal/fees/');
    expect(StudentApi.challan(1), 'api/v1/student-portal/fees/1/challan/');
    expect(StudentApi.idCard, 'api/v1/student-portal/id-card/');
    expect(StudentApi.idCardBarcode, 'api/v1/student-portal/id-card/barcode/');
  });

  test('fees: the captured bill parses', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('fees')));
    final f = value(await a.fetchFees());
    expect(adapter.requests.single.path, StudentApi.fees);
    expect(
      (f.enabled, f.currency, f.household.outstanding),
      (true, 'PKR', '6000.00'),
    );
    final i = f.children.single.invoices.single;
    expect(
      (i.id, i.invoiceNumber, i.dueDate, i.status, i.isOverdue),
      (1, 'INV-2026-000001', '2026-12-06', 'issued', false),
    );
    expect(i.lines.single.feeHead, 'Career Readiness Program');
    expect(i.payments, isEmpty);
  });

  test('fees: empty and disabled payloads parse', () {
    final empty = feesFixture('fees_empty');
    expect(empty.enabled, isTrue);
    expect(empty.children, isEmpty);
    final off = StudentFees.fromJson(feesDisabledJson);
    expect((off.enabled, off.reason), (false, 'finance_disabled'));
  });

  test('a payment row parses (shape from portal/services/fees.py)', () {
    final p = FeePayment.fromJson({
      'payment_number': 'PAY-1',
      'receipt_number': 'RCT-1',
      'method': 'Bank',
      'amount': '2000.00',
      'received_date': '2026-11-20',
    });
    expect(
      (p.receiptNumber, p.amount, p.receivedDate),
      ('RCT-1', '2000.00', '2026-11-20'),
    );
  });

  test('challan: bytes on success', () async {
    final (a, adapter) = api(const StubReply(200, {'pdf': 1}));
    expect(value(await a.fetchChallanPdf(1)), isNotEmpty);
    expect(adapter.requests.single.path, StudentApi.challan(1));
    expect(adapter.requests.single.responseType, ResponseType.bytes);
  });

  test('challan: every refusal keeps its detail', () async {
    final notPrintable = fixtureJson('challan_not_printable');
    for (final (status, body, expected) in [
      (404, notPrintable, const Failure.notFound(message: 'No such bill.')),
      (
        403,
        {'code': 'BILL_NOT_YOURS', 'detail': 'This bill is not yours.'},
        const Failure.forbidden(message: 'This bill is not yours.'),
      ),
    ]) {
      final (a, _) = api(StubReply(status, body));
      expect((await a.fetchChallanPdf(1)).failureOrNull, expected);
    }
    final (a, _) = api(
      const StubReply(400, {
        'code': 'VOUCHER_NOT_RENDERED',
        'detail': 'The voucher could not be made.',
      }),
    );
    final f = (await a.fetchChallanPdf(1)).failureOrNull;
    expect(f, isA<Validation>());
    expect((f! as Validation).message, 'The voucher could not be made.');
  });

  test('id card: the captured card parses', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('id_card')));
    final c = value(await a.fetchIdCard());
    expect(adapter.requests.single.path, StudentApi.idCard);
    expect(
      (c.fullName, c.stdId, c.code, c.photoUrl),
      ('Rayan Naqvi', '2025000020', 'HEU-5HTQKW4S', null),
    );
  });

  test('barcode: the captured SVG comes back as text', () async {
    final svg = barcodeSvgFixture();
    final adapter = _Raw(svg, 'image/svg+xml');
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    final got = value(await StudentApi(dio).fetchBarcodeSvg());
    expect(adapter.requests.single.path, StudentApi.idCardBarcode);
    expect(adapter.requests.single.queryParameters, {'output': 'svg'});
    expect(got, svg);
    expect(got, contains('<svg'));
    // The PNG capture is a real PNG (the app renders the SVG).
    final png = File('test/fixtures/student/id_card_barcode.png');
    expect(png.readAsBytesSync().sublist(1, 4), utf8.encode('PNG'));
  });
}
