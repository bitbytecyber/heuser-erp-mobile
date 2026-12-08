import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Repo extends Fake implements StudentRepository {
  _Repo(this.fees, {this.challan});
  final StudentFees fees;
  final res.Result<Uint8List>? challan;
  final asked = <int>[];

  @override
  Future<StudentFees?> cachedFees({required int userId}) async => null;

  @override
  Future<res.Result<StudentFees>> fetchFees({required int userId}) async =>
      res.ok(fees);

  @override
  Future<res.Result<Uint8List>> challanPdf(int invoiceId) async {
    asked.add(invoiceId);
    return challan ?? res.ok(Uint8List(1));
  }
}

class _Opener extends Fake implements DocumentOpener {
  final opened = <String>[];
  @override
  Future<bool> open(Uint8List bytes, String fileName) async {
    opened.add(fileName);
    return true;
  }
}

void main() {
  Future<(_Repo, _Opener)> pump(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
  }) async {
    iPhone(tester);
    final opener = _Opener();
    await pumpPage(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                FeesBloc(repo, userId: 1)..add(const FeesEvent.started()),
          ),
          BlocProvider(create: (_) => StudentPdfCubit(repo, opener)),
        ],
        child: const FeesPage(),
      ),
      textScale: textScale,
    );
    return (repo, opener);
  }

  testWidgets('the captured bill: summary, lines and the challan', (
    tester,
  ) async {
    final (repo, opener) = await pump(tester, _Repo(feesFixture('fees')));
    expect(find.text('Outstanding'), findsWidgets);
    expect(find.text('Rs 6,000'), findsWidgets);
    expect(find.text('Rs 0'), findsNWidgets(2)); // paid: band and bill
    expect(find.text('INV-2026-000001'), findsOneWidget);
    expect(find.text('Issued 29 Nov 2026 · Due 6 Dec 2026'), findsOneWidget);
    expect(find.text('Career Readiness Program'), findsOneWidget);
    expect(find.text('Overdue'), findsNothing);
    await tester.scrollUntilVisible(find.text('Bank challan (PDF)'), 200);
    await tester.tap(find.text('Bank challan (PDF)'));
    await tester.pumpAndSettle();
    expect(repo.asked, [1]);
    expect(opener.opened, ['challan-INV-2026-000001.pdf']);
  });

  testWidgets('overdue: the amount and the bill say so', (tester) async {
    final f = feesFixture('fees');
    final bill = f.children.single.invoices.single.copyWith(isOverdue: true);
    final overdue = f.copyWith(
      household: f.household.copyWith(overdue: '6000.00'),
      children: [
        f.children.single.copyWith(invoices: [bill]),
      ],
    );
    await pump(tester, _Repo(overdue));
    expect(find.text('Overdue Rs 6,000'), findsOneWidget);
    expect(find.text('Overdue'), findsOneWidget);
  });

  testWidgets('a settled bill has no challan; payments are listed', (
    tester,
  ) async {
    final f = feesFixture('fees');
    final bill = f.children.single.invoices.single.copyWith(
      status: 'paid',
      paidAmount: '6000.00',
      outstandingAmount: '0.00',
      payments: const [
        FeePayment(
          receiptNumber: 'RCT-9',
          method: 'Bank',
          amount: '6000.00',
          receivedDate: '2026-12-01',
        ),
      ],
    );
    await pump(
      tester,
      _Repo(
        f.copyWith(
          children: [
            f.children.single.copyWith(invoices: [bill]),
          ],
        ),
      ),
    );
    await tester.scrollUntilVisible(find.text('Payments'), 200);
    expect(find.text('1 Dec 2026 · Bank · Receipt RCT-9'), findsOneWidget);
    expect(find.text('Bank challan (PDF)'), findsNothing);
  });

  testWidgets('a refused challan shows the server detail verbatim', (
    tester,
  ) async {
    await pump(
      tester,
      _Repo(
        feesFixture('fees'),
        challan: res.fail(const Failure.notFound(message: 'No such bill.')),
      ),
    );
    await tester.scrollUntilVisible(find.text('Bank challan (PDF)'), 200);
    await tester.tap(find.text('Bank challan (PDF)'));
    await tester.pump();
    expect(find.text('No such bill.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('no bills yet', (tester) async {
    await pump(tester, _Repo(feesFixture('fees_empty')));
    expect(find.text('No bills yet.'), findsOneWidget);
    expect(find.text('Rs 0'), findsWidgets);
  });

  testWidgets('switched off: a plain note, no figures', (tester) async {
    await pump(tester, _Repo(StudentFees.fromJson(feesDisabledJson)));
    expect(
      find.text("Fee details aren't available in the app"),
      findsOneWidget,
    );
    expect(
      find.text('Please contact the accounts office for your fee details.'),
      findsOneWidget,
    );
    expect(find.text('Outstanding'), findsNothing);
  });

  testWidgets('lays out at 200% text without overflow', (tester) async {
    await pump(tester, _Repo(feesFixture('fees')), textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
