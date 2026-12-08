import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/core/network/result.dart' show ResultX;
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/datasources/staff_self_api.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/repositories/staff_self_repositories.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/complaint_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/leave_draft.dart';

import '../../../helpers/fixed_campus.dart';
import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../staff_fixtures.dart';

/// Serves JSON from [json], and the barcode as SVG text.
class _Svg implements HttpClientAdapter {
  _Svg(this.json) : svg = '<svg/>';
  final PathAdapter json;
  String svg;
  @override
  Future<ResponseBody> fetch(
    RequestOptions o,
    Stream<Uint8List>? s,
    Future<void>? c,
  ) async => o.path == StaffSelfApi.cardBarcode
      ? ResponseBody.fromString(svg, svg.isEmpty ? 500 : 200)
      : await json.fetch(o, s, c);
  @override
  void close({bool force = false}) {}
}

void main() {
  late Directory dir;
  late CachedReads cached;
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('staff_repos');
    cached = CachedReads(JsonFileCache('student', root: () async => dir));
  });
  tearDown(() => dir.delete(recursive: true));

  (StaffSelfApi, PathAdapter, _Svg) api(Map<String, StubReply> replies) {
    final a = PathAdapter(replies);
    final svg = _Svg(a);
    return (
      StaffSelfApi(
        Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = svg,
      ),
      a,
      svg,
    );
  }

  test(
    'leave: the three reads in one cached bundle; apply and withdraw',
    () async {
      final (c, a, _) = api({
        StaffSelfApi.leaveBalances: StubReply(200, staffJson('leave_balances')),
        StaffSelfApi.leaveTypes: StubReply(200, staffJson('leave_types')),
        StaffSelfApi.leaveRequests: StubReply(200, staffJson('leave_requests')),
        'POST ${StaffSelfApi.leaveRequests}': StubReply(
          201,
          (staffJson('leave_requests')! as List).first,
        ),
        'POST ${StaffSelfApi.cancelLeave('x')}': StubReply(
          200,
          (staffJson('leave_requests_withdrawn')! as List).first,
        ),
      });
      final r = StaffLeaveRepositoryImpl(c, FixedCampus(res.ok(1)), cached);
      expect(await r.cachedLeave(userId: 7), isNull);
      final leave = (await r.fetchLeave(userId: 7)).valueOrNull!;
      expect(
        (
          leave.balances.balances.length,
          leave.requests.length,
          leave.types.length,
        ),
        (3, 1, 4),
      );
      expect((await r.cachedLeave(userId: 7))!.types, hasLength(4));
      await r.apply(
        LeaveDraft(
          from: DateTime(2026, 12, 2),
          to: DateTime(2026, 12, 2),
          reason: 'r',
        ),
        userId: 7,
      );
      expect((a.requests.last.data as Map)['campus'], 1);
      expect((await r.withdraw('x')).valueOrNull!.status, 'cancelled');
    },
  );

  test(
    'leave: one read failing fails the bundle; no campus sends nothing',
    () async {
      final (c, a, _) = api({
        StaffSelfApi.leaveBalances: StubReply(200, staffJson('leave_balances')),
        StaffSelfApi.leaveTypes: const StubReply(503, {
          'code': 'module_disabled',
        }),
        StaffSelfApi.leaveRequests: StubReply(200, staffJson('leave_requests')),
      });
      expect(
        (await StaffLeaveRepositoryImpl(
          c,
          FixedCampus(res.ok(1)),
          cached,
        ).fetchLeave(userId: 7)).failureOrNull,
        isA<ModuleDisabled>(),
      );
      final before = a.requests.length;
      final off = StaffLeaveRepositoryImpl(
        c,
        FixedCampus(res.fail(const Failure.noConnection())),
        cached,
      );
      expect(
        (await off.fetchLeave(userId: 8)).failureOrNull,
        isA<NoConnection>(),
      );
      expect(a.requests.length, before);
    },
  );

  test('payslips cached; the PDF is not', () async {
    final (c, _, _) = api({
      StaffSelfApi.payslips: StubReply(200, staffJson('payslips')),
    });
    final r = PayslipsRepositoryImpl(c, cached);
    await r.fetchPayslips(userId: 7);
    expect((await r.cachedPayslips(userId: 7))!.results, hasLength(2));
    expect((await r.pdf('missing')).isLeft(), isTrue);
  });

  test(
    'attendance per month and the card with its barcode, kept for the gate',
    () async {
      final (c, _, svg) = api({
        StaffSelfApi.hrMe: StubReply(200, staffJson('hr_me')),
        StaffSelfApi.card: StubReply(200, staffJson('id_card')),
      });
      final r = StaffHrRepositoryImpl(c, cached);
      await r.fetchHr(userId: 7);
      await r.fetchHr(userId: 7, month: '2026-11');
      expect(await r.cachedHr(userId: 7), isNotNull);
      expect(await r.cachedHr(userId: 7, month: '2026-11'), isNotNull);
      expect(await r.cachedHr(userId: 7, month: '2026-10'), isNull);
      final b = (await r.fetchCard(userId: 7)).valueOrNull!;
      expect(b.barcodeSvg, '<svg/>');
      svg.svg = '';
      expect((await r.fetchCard(userId: 7)).valueOrNull!.barcodeSvg, '<svg/>');
      expect((await r.cachedCard(userId: 7))!.card.fullName, 'Sadia Rehman');
    },
  );

  test('complaints: list, one, options and filing on the campus', () async {
    final (c, a, _) = api({
      StaffSelfApi.complaints: StubReply(200, staffJson('complaints')),
      StaffSelfApi.complaint(1): StubReply(200, staffJson('complaint_1')),
      StaffSelfApi.hrOptions: StubReply(200, staffJson('hr_options')),
      'POST ${StaffSelfApi.complaints}': StubReply(
        201,
        staffJson('complaint_1'),
      ),
    });
    final r = ComplaintsRepositoryImpl(c, FixedCampus(res.ok(1)), cached);
    await r.fetchComplaints(userId: 7);
    expect((await r.cachedComplaints(userId: 7))!.complaints.single.id, 1);
    await r.fetchComplaint(1, userId: 7);
    expect(await r.cachedComplaint(1, userId: 7), isNotNull);
    expect((await r.options(userId: 7)).valueOrNull!.employees, hasLength(6));
    await r.file(
      const ComplaintDraft(
        complainant: 132,
        subjects: {141: 'A'},
        description: 'd',
      ),
      userId: 7,
    );
    expect(a.requests.last.data, {
      'campus': 1,
      'complainant': 132,
      'subjects': [141],
      'category': 'other',
      'description': 'd',
    });
  });
}
