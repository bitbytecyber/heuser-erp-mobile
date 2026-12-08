import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/staff_self/staff_self.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../staff_fixtures.dart';
import 'staff_fakes.dart';

/// An opener that says whether the file opened, without a platform.
class FakeOpener extends DocumentOpener {
  FakeOpener({this.opens = true})
    : super(tempDir: () async => Directory.systemTemp);
  final bool opens;
  final opened = <String>[];
  @override
  Future<bool> open(Uint8List bytes, String fileName) async {
    opened.add(fileName);
    return opens;
  }
}

void main() {
  setUpAll(registerStaffFallbacks);
  final pending = fixtureLeave().requests.single;
  final withdrawn = fixtureLeave(withdrawn: true).requests.single;

  test('LeaveActions: withdrawn, or the refusal', () async {
    final repo = MockStaffLeaveRepository();
    when(() => repo.withdraw('a')).thenAnswer((_) async => res.ok(withdrawn));
    when(() => repo.withdraw('b')).thenAnswer(
      (_) async => res.fail(
        const Failure.validation(
          code: 'NOT_PENDING',
          message: 'Only a pending request can be cancelled',
        ),
      ),
    );
    final a = LeaveActions(repo);
    expect(await a.withdraw('a'), isTrue);
    expect(a.state.result!.status, 'cancelled');
    expect(await a.withdraw('b'), isFalse);
    expect(a.state.failure, isA<Validation>());
  });

  test(
    'StaffLeaveFormCubit: today for one day; problems first; sends once',
    () async {
      final repo = MockStaffLeaveRepository();
      when(() => repo.apply(any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.ok(pending));
      final c = StaffLeaveFormCubit(
        repo,
        userId: 7,
        today: DateTime(2026, 12, 2),
      );
      expect(
        (c.state.draft.from, c.state.draft.span),
        (DateTime(2026, 12, 2), 1),
      );
      await c.submit();
      expect(c.state.checked, isTrue);
      verifyNever(() => repo.apply(any(), userId: any(named: 'userId')));
      c.edit((d) => d.copyWith(reason: 'Family'));
      await c.submit();
      expect(c.state.done, pending);
    },
  );

  test('ComplaintFormCubit: a refusal keeps the draft', () async {
    final repo = MockComplaintsRepository();
    when(() => repo.file(any(), userId: any(named: 'userId'))).thenAnswer(
      (_) async => res.fail(
        const Failure.forbidden(
          message: 'Missing required capability: hr_complaint.manage',
        ),
      ),
    );
    final c =
        ComplaintFormCubit(
          repo,
          userId: 7,
          clock: () => DateTime(2026, 12, 2),
        )..edit(
          (d) =>
              d.copyWith(complainant: 1, subjects: {2: 'B'}, description: 'd'),
        );
    await c.submit();
    expect(c.state.failure, isA<Forbidden>());
    expect(c.state.draft.description, 'd');
  });

  group('PayslipPdfCubit', () {
    test(
      'downloads and opens; a failed download or open is reported once',
      () async {
        final opener = FakeOpener();
        final c = PayslipPdfCubit(
          (id) async => res.ok(Uint8List.fromList([37, 80])),
          opener,
        );
        await c.open('x', fileName: 'payslip.pdf');
        expect(opener.opened, ['payslip.pdf']);
        expect((c.state.failure, c.state.busy), (null, false));
        final d = PayslipPdfCubit(
          (id) async => res.fail(const Failure.server(status: 503)),
          opener,
        );
        await d.open('x', fileName: 'p.pdf');
        expect(
          (d.state.failure, d.state.seq),
          (const Failure.server(status: 503), 1),
        );
        final e = PayslipPdfCubit(
          (id) async => res.ok(Uint8List(1)),
          FakeOpener(opens: false),
        );
        await e.open('x', fileName: 'p.pdf');
        expect(e.state.failure, isA<Unknown>());
      },
    );

    test('a second tap while downloading is ignored', () async {
      final gate = Completer<res.Result<Uint8List>>();
      var calls = 0;
      final c = PayslipPdfCubit((id) {
        calls++;
        return gate.future;
      }, FakeOpener());
      final first = c.open('x', fileName: 'p.pdf');
      await c.open('x', fileName: 'p.pdf');
      gate.complete(res.ok(Uint8List(1)));
      await first;
      expect(calls, 1);
    });
  });

  group('GateMonthCubit', () {
    late MockStaffHrRepository repo;
    setUp(() => repo = MockStaffHrRepository());

    test('this month: cache then network; earlier months by month', () async {
      when(() => repo.cachedHr(userId: 7, month: any(named: 'month')))
          .thenAnswer((_) async => fixtureHr());
      when(() => repo.fetchHr(userId: 7))
          .thenAnswer((_) async => res.ok(fixtureHr()));
      when(() => repo.fetchHr(userId: 7, month: '2026-11'))
          .thenAnswer((_) async => res.ok(fixtureHr(november: true)));
      final c = GateMonthCubit(repo, userId: 7, today: DateTime(2026, 12, 2));
      await c.start();
      expect((c.state.month, c.state.canNext), ('2026-12', false));
      expect(c.state.read, isA<ReadReady<MyHr>>());
      await c.shift(1);
      expect(c.state.month, '2026-12');
      await c.shift(-1);
      expect((c.state.month, c.state.canNext), ('2026-11', true));
      expect(
        (c.state.read as ReadReady<MyHr>).value.days.length,
        greaterThan(10),
      );
    });

    test(
      'a failure with nothing shown; a failed refresh keeps the month',
      () async {
        when(() => repo.cachedHr(userId: 7, month: any(named: 'month')))
            .thenAnswer((_) async => null);
        when(() => repo.fetchHr(userId: 7))
            .thenAnswer((_) async => res.fail(const Failure.noConnection()));
        final c = GateMonthCubit(repo, userId: 7, today: DateTime(2026, 12, 2));
        await c.start();
        expect(c.state.read, isA<ReadFailed<MyHr>>());
        when(() => repo.fetchHr(userId: 7))
            .thenAnswer((_) async => res.ok(fixtureHr()));
        await c.refresh();
        when(() => repo.fetchHr(userId: 7))
            .thenAnswer((_) async => res.fail(const Failure.noConnection()));
        await c.refresh();
        final r = c.state.read as ReadReady<MyHr>;
        expect(
          (r.value.missingCheckouts, r.failure),
          (1, const Failure.noConnection()),
        );
      },
    );
  });
}
