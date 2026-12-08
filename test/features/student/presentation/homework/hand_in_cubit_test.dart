import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/hand_in_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../homework_fixtures.dart';

class _Repo extends Mock implements HomeworkRepository;

class _Files extends Mock implements FilePickService;

void main() {
  late _Repo repo;
  late _Files files;
  final sent = homeworkFixture('homework_submitted');
  const photo = PickedFile(
    path: '/tmp/image_picker_ABC.jpg',
    name: 'image_picker_ABC.jpg',
  );
  const doc = PickedFile(path: '/tmp/essay.docx', name: 'essay.docx');

  setUp(() {
    repo = _Repo();
    files = _Files();
  });
  HandInCubit build({int size = 1000}) =>
      HandInCubit(repo, files, 'hw', userId: 1, sizeOf: (_) => size);
  void picks(FileSource s, PickedFile? f) =>
      when(() => files.pick(s, types: FilePickService.workTypes))
          .thenAnswer((_) async => f);

  test('seeding fills the box only until the student types', () {
    final c = build()..seed('before');
    expect(c.state.text, 'before');
    c
      ..textChanged('mine')
      ..seed('server');
    expect(c.state.text, 'mine');
    addTearDown(c.close);
  });

  test(
    'photos are renamed, documents keep their name; a cancel adds nothing',
    () async {
      picks(FileSource.camera, photo);
      picks(FileSource.gallery, photo);
      picks(FileSource.document, doc);
      final c = build();
      await c.pick(FileSource.camera);
      await c.pick(FileSource.gallery);
      await c.pick(FileSource.document);
      expect(c.state.files.map((f) => f.name), [
        'photo-1.jpg',
        'photo-2.jpg',
        'essay.docx',
      ]);
      picks(FileSource.document, null);
      await c.pick(FileSource.document);
      expect(c.state.files, hasLength(3));
      c.remove(0);
      expect(c.state.files.map((f) => f.name), ['photo-2.jpg', 'essay.docx']);
      await c.close();
    },
  );

  blocTest<HandInCubit, HandInState>(
    'nothing to send: the form says so and sends nothing',
    build: build,
    act: (c) => c.submit(),
    expect: () => [const HandInState(problem: HandInProblem.empty)],
    verify: (_) => verifyNever(
      () => repo.handIn(
        any(),
        userId: any(named: 'userId'),
        text: any(named: 'text'),
        files: any(named: 'files'),
      ),
    ),
  );

  blocTest<HandInCubit, HandInState>(
    'a file over 10 MB is refused before sending',
    setUp: () => picks(FileSource.document, doc),
    build: () => build(size: handInMaxBytes + 1),
    act: (c) async {
      await c.pick(FileSource.document);
      await c.submit();
    },
    skip: 1,
    expect: () => [
      const HandInState(files: [doc], problem: HandInProblem.fileTooLarge),
    ],
  );

  blocTest<HandInCubit, HandInState>(
    'sends trimmed text and files; the answer resets the form',
    setUp: () {
      picks(FileSource.document, doc);
      when(
        () => repo.handIn(
          'hw',
          userId: 1,
          text: 'Answers',
          files: [(path: doc.path, name: doc.name)],
        ),
      ).thenAnswer((_) async => res.ok(sent));
    },
    build: build,
    act: (c) async {
      c.textChanged(' Answers ');
      await c.pick(FileSource.document);
      await c.submit();
    },
    skip: 2,
    expect: () => [
      const HandInState(
        text: ' Answers ',
        edited: true,
        files: [doc],
        sending: true,
      ),
      HandInState(text: sent.submission!.text, sent: sent, sentSeq: 1),
    ],
  );

  blocTest<HandInCubit, HandInState>(
    'a refusal keeps the form and carries the failure',
    setUp: () =>
        when(
          () => repo.handIn(
            any(),
            userId: any(named: 'userId'),
            text: any(named: 'text'),
            files: any(named: 'files'),
          ),
        ).thenAnswer(
          (_) async => res.fail(
            const Failure.validation(
              code: 'ALREADY_GRADED',
              message: 'Graded.',
            ),
          ),
        ),
    build: build,
    act: (c) async {
      c.textChanged('again');
      await c.submit();
      await c.submit();
    },
    skip: 1,
    expect: () => [
      const HandInState(text: 'again', edited: true, sending: true),
      const HandInState(
        text: 'again',
        edited: true,
        failure: Failure.validation(code: 'ALREADY_GRADED', message: 'Graded.'),
      ),
      const HandInState(text: 'again', edited: true, sending: true),
      const HandInState(
        text: 'again',
        edited: true,
        failure: Failure.validation(code: 'ALREADY_GRADED', message: 'Graded.'),
      ),
    ],
  );
}
