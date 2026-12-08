import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../features/student/student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

class _Opener extends Mock implements DocumentOpener;

void main() {
  late _Repo repo;
  late _Opener opener;
  final bytes = Uint8List.fromList([37, 80, 68, 70]);
  const lock = Failure.forbidden(message: financeLockMessage);

  setUpAll(() => registerFallbackValue(Uint8List(0)));
  setUp(() {
    repo = _Repo();
    opener = _Opener();
  });

  blocTest<StudentPdfCubit, StudentPdfState>(
    'a report downloads, then opens',
    setUp: () {
      when(() => repo.reportPdf(7)).thenAnswer((_) async => res.ok(bytes));
      when(() => opener.open(bytes, 'report-7.pdf'))
          .thenAnswer((_) async => true);
    },
    build: () => StudentPdfCubit(repo, opener),
    act: (c) => c.openReport(7, fileName: 'report-7.pdf'),
    expect: () => [
      const StudentPdfState(busy: {'report:7'}),
      const StudentPdfState(),
    ],
  );

  blocTest<StudentPdfCubit, StudentPdfState>(
    'a probation letter downloads, then opens',
    setUp: () {
      when(() => repo.probationLetterPdf(7))
          .thenAnswer((_) async => res.ok(bytes));
      when(() => opener.open(bytes, 'probation-letter.pdf'))
          .thenAnswer((_) async => true);
    },
    build: () => StudentPdfCubit(repo, opener),
    act: (c) => c.openProbationLetter(7, fileName: 'probation-letter.pdf'),
    expect: () => [
      const StudentPdfState(busy: {'letter:7'}),
      const StudentPdfState(),
    ],
  );

  blocTest<StudentPdfCubit, StudentPdfState>(
    'the finance lock: a failure with the official text, once',
    setUp: () =>
        when(() => repo.transcriptPdf())
            .thenAnswer((_) async => res.fail(lock)),
    build: () => StudentPdfCubit(repo, opener),
    act: (c) => c.openTranscript(fileName: 'transcript.pdf'),
    expect: () => [
      const StudentPdfState(busy: {'transcript'}),
      const StudentPdfState(failure: lock, seq: 1),
    ],
    verify: (_) => verifyNever(() => opener.open(any(), any())),
  );

  blocTest<StudentPdfCubit, StudentPdfState>(
    'nothing could open the file: a failure',
    setUp: () {
      when(() => repo.reportPdf(7)).thenAnswer((_) async => res.ok(bytes));
      when(() => opener.open(any(), any())).thenAnswer((_) async => false);
    },
    build: () => StudentPdfCubit(repo, opener),
    act: (c) => c.openReport(7, fileName: 'r.pdf'),
    expect: () => [
      const StudentPdfState(busy: {'report:7'}),
      const StudentPdfState(failure: Failure.unknown(), seq: 1),
    ],
  );

  blocTest<StudentPdfCubit, StudentPdfState>(
    'a second tap while busy is ignored',
    setUp: () {
      when(() => repo.reportPdf(7)).thenAnswer((_) async => res.ok(bytes));
      when(() => opener.open(any(), any())).thenAnswer((_) async => true);
    },
    build: () => StudentPdfCubit(repo, opener),
    act: (c) => Future.wait([
      c.openReport(7, fileName: 'r.pdf'),
      c.openReport(7, fileName: 'r.pdf'),
    ]),
    verify: (_) => verify(() => repo.reportPdf(7)).called(1),
  );

  blocTest<StudentPdfCubit, StudentPdfState>(
    'a bank challan downloads and opens; a refusal keeps its detail',
    setUp: () {
      when(() => repo.challanPdf(1)).thenAnswer((_) async => res.ok(bytes));
      when(() => repo.challanPdf(2)).thenAnswer(
        (_) async => res.fail(const Failure.notFound(message: 'No such bill.')),
      );
      when(() => opener.open(any(), any())).thenAnswer((_) async => true);
    },
    build: () => StudentPdfCubit(repo, opener),
    act: (c) async {
      await c.openChallan(1, fileName: 'challan.pdf');
      await c.openChallan(2, fileName: 'challan.pdf');
    },
    expect: () => [
      const StudentPdfState(busy: {'challan:1'}),
      const StudentPdfState(),
      const StudentPdfState(busy: {'challan:2'}),
      const StudentPdfState(
        failure: Failure.notFound(message: 'No such bill.'),
        seq: 1,
      ),
    ],
  );
}
