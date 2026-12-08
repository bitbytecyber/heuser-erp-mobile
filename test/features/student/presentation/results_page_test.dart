import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/results/results_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/results/results_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';

class _Repo extends Fake implements StudentRepository {
  _Repo(this.records, {this.pdf});
  final StudentRecords records;
  final res.Result<Uint8List>? pdf;
  final pdfs = <String>[];

  @override
  Future<StudentRecords?> cachedRecords({required int userId}) async => null;

  @override
  Future<res.Result<StudentRecords>> fetchRecords({
    required int userId,
  }) async => res.ok(records);

  @override
  Future<res.Result<Uint8List>> reportPdf(int id) async {
    pdfs.add('report:$id');
    return pdf ?? res.ok(Uint8List(1));
  }

  @override
  Future<res.Result<Uint8List>> transcriptPdf() async {
    pdfs.add('transcript');
    return pdf ?? res.ok(Uint8List(1));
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
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3
      ..padding = const FakeViewPadding(top: 186, bottom: 102);
    addTearDown(tester.view.reset);
    final opener = _Opener();
    await pumpPage(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                ResultsBloc(repo, userId: 1)..add(const ResultsEvent.started()),
          ),
          BlocProvider(create: (_) => StudentPdfCubit(repo, opener)),
        ],
        child: const ResultsPage(),
      ),
      textScale: textScale,
    );
    return (repo, opener);
  }

  testWidgets('coming up, marks and reports (captured)', (tester) async {
    await pump(tester, _Repo(recordsFixture()));
    expect(find.text('Coming up'), findsOneWidget);
    expect(find.text('Business Studies'), findsOneWidget);
    expect(find.text('4 Dec'), findsOneWidget);
    expect(find.text('Monthly Assessment'), findsOneWidget);
    expect(find.text('47 / 50'), findsNWidgets(3));
    expect(find.text('94%'), findsNWidgets(3));
    await tester.scrollUntilVisible(find.text('Transcript'), 200);
    expect(find.text('Cycle 1 report'), findsOneWidget);
    expect(find.text('Monthly statement'), findsOneWidget);
  });

  testWidgets('a report row opens its PDF', (tester) async {
    final (repo, opener) = await pump(tester, _Repo(recordsFixture()));
    await tester.scrollUntilVisible(find.text('Transcript'), 200);
    await tester.tap(find.text('Cycle 1 report'));
    await tester.pumpAndSettle();
    expect(repo.pdfs, ['report:2593']);
    expect(opener.opened, ['report-2593.pdf']);
  });

  testWidgets('finance lock: the official text once; PDF rows disabled', (
    tester,
  ) async {
    final (repo, _) = await pump(tester, _Repo(recordsFixture(locked: true)));
    await tester.scrollUntilVisible(find.text('Transcript'), 200);
    expect(find.text(financeLockMessage), findsOneWidget);
    await tester.tap(find.text('Transcript'));
    await tester.tap(find.text('Cycle 1 report'));
    await tester.pumpAndSettle();
    expect(repo.pdfs, isEmpty);
    // The results stay visible.
    expect(find.text('47 / 50'), findsWidgets);
  });

  testWidgets("a 403 on the PDF shows the server's text", (tester) async {
    await pump(
      tester,
      _Repo(
        recordsFixture(),
        pdf: res.fail(const Failure.forbidden(message: financeLockMessage)),
      ),
    );
    await tester.scrollUntilVisible(find.text('Transcript'), 200);
    await tester.tap(find.text('Transcript'));
    await tester.pump();
    expect(find.text(financeLockMessage), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('lays out at 200% text without overflow', (tester) async {
    await pump(tester, _Repo(recordsFixture()), textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
