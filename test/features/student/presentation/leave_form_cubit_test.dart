import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/leave/leave_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

class _Files extends Mock implements FilePickService;

void main() {
  late _Repo repo;
  late _Files files;
  final now = DateTime(2026, 11, 29, 15);
  final day = DateTime(2026, 12, 21);
  const doc = PickedFile(path: '/tmp/note.jpg', name: 'note.jpg');

  setUp(() {
    repo = _Repo();
    files = _Files();
  });

  LeaveFormCubit build({int size = 1000}) =>
      LeaveFormCubit(repo, files, clock: () => now, sizeOf: (_) => size);

  void submits(res.Result<LeaveRow> r) => when(
    () => repo.submitLeave(
      start: any(named: 'start'),
      end: any(named: 'end'),
      reason: any(named: 'reason'),
      filePath: any(named: 'filePath'),
      fileName: any(named: 'fileName'),
    ),
  ).thenAnswer((_) async => r);

  setUpAll(() => registerFallbackValue(DateTime(2026)));

  test('a start date after the end moves the end; edits clear errors', () {
    final c = build()
      ..endChanged(DateTime(2026, 12, 2))
      ..startChanged(DateTime(2026, 12, 3));
    expect(c.state.end, DateTime(2026, 12, 3));
    c.startChanged(DateTime(2026, 12, 2));
    expect(c.state.end, DateTime(2026, 12, 3));
    addTearDown(c.close);
  });

  blocTest<LeaveFormCubit, LeaveFormState>(
    'the form checks itself before sending',
    build: build,
    act: (c) => c.submit(),
    expect: () => [
      const LeaveFormState(
        problems: {
          'start_date': LeaveFormProblem.pickDates,
          'reason': LeaveFormProblem.reasonRequired,
        },
      ),
    ],
    verify: (_) => verifyNever(
      () => repo.submitLeave(
        start: any(named: 'start'),
        end: any(named: 'end'),
        reason: any(named: 'reason'),
      ),
    ),
  );

  blocTest<LeaveFormCubit, LeaveFormState>(
    'a document over 5 MB is refused before sending',
    setUp: () =>
        when(() => files.pick(FileSource.gallery)).thenAnswer((_) async => doc),
    build: () => build(size: leaveDocumentMaxBytes + 1),
    act: (c) async {
      c
        ..startChanged(day)
        ..reasonChanged('Passport');
      await c.pickDocument(FileSource.gallery);
      await c.submit();
    },
    skip: 3,
    expect: () => [
      isA<LeaveFormState>().having((s) => s.problems, 'problems', {
        'document': LeaveFormProblem.documentTooLarge,
      }),
    ],
  );

  blocTest<LeaveFormCubit, LeaveFormState>(
    'sends with the document and closes with the row',
    setUp: () {
      when(() => files.pick(FileSource.camera)).thenAnswer((_) async => doc);
      submits(res.ok(leaveRowFixture('leave_created')));
    },
    build: build,
    act: (c) async {
      c
        ..startChanged(day)
        ..reasonChanged(' Passport office appointment. ');
      await c.pickDocument(FileSource.camera);
      await c.submit();
    },
    skip: 3,
    expect: () => [
      isA<LeaveFormState>().having((s) => s.sending, 'sending', isTrue),
      isA<LeaveFormState>()
          .having((s) => s.sending, 'sending', isFalse)
          .having((s) => s.sent?.id, 'sent', 11),
    ],
    verify: (_) => verify(
      () => repo.submitLeave(
        start: day,
        end: day,
        reason: 'Passport office appointment.',
        filePath: '/tmp/note.jpg',
        fileName: 'note.jpg',
      ),
    ).called(1),
  );

  blocTest<LeaveFormCubit, LeaveFormState>(
    'a refusal with a field lands on that field',
    setUp: () => submits(
      res.fail(
        const Failure.validation(
          code: 'past_date',
          message: 'Tomorrow at the earliest.',
          details: {'field': 'start_date'},
        ),
      ),
    ),
    build: build,
    act: (c) async {
      c
        ..startChanged(day)
        ..reasonChanged('x');
      await c.submit();
    },
    skip: 3,
    expect: () => [
      isA<LeaveFormState>()
          .having((s) => s.serverErrors, 'errors', {
            'start_date': 'Tomorrow at the earliest.',
          })
          .having((s) => s.failure, 'failure', isNull),
    ],
  );

  blocTest<LeaveFormCubit, LeaveFormState>(
    'a failure with no field is kept for the page',
    setUp: () => submits(res.fail(const Failure.noConnection())),
    build: build,
    act: (c) async {
      c
        ..startChanged(day)
        ..reasonChanged('x');
      await c.submit();
    },
    skip: 3,
    expect: () => [
      isA<LeaveFormState>().having(
        (s) => s.failure,
        'failure',
        const Failure.noConnection(),
      ),
    ],
  );

  blocTest<LeaveFormCubit, LeaveFormState>(
    'a cancelled pick changes nothing; remove drops the document',
    setUp: () {
      when(() => files.pick(FileSource.document)).thenAnswer((_) async => null);
      when(() => files.pick(FileSource.gallery)).thenAnswer((_) async => doc);
    },
    build: build,
    act: (c) async {
      await c.pickDocument(FileSource.document);
      await c.pickDocument(FileSource.gallery);
      c.removeDocument();
    },
    expect: () => [const LeaveFormState(document: doc), const LeaveFormState()],
  );
}
