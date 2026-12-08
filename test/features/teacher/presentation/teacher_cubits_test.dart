import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/homework_form_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/grade_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/homework/homework_form_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/queries/query_thread_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/students/student_search_bloc.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:mocktail/mocktail.dart';

import '../teacher_fixtures.dart';
import 'teacher_fakes.dart';

class _Files extends Mock implements FilePickService;

void main() {
  setUpAll(() {
    registerTeacherFallbacks();
    registerFallbackValue(FileSource.document);
  });

  const graded = GradeResult(id: 's1', marksObtained: 17, feedback: 'Good');

  group('GradeCubit', () {
    late MockHomeworkRepository repo;
    setUp(() => repo = MockHomeworkRepository());

    blocTest<GradeCubit, GradeState>(
      'saving, then done',
      setUp: () =>
          when(() => repo.grade('s1', marks: 17, feedback: 'Good'))
              .thenAnswer((_) async => res.ok(graded)),
      build: () => GradeCubit(repo),
      act: (c) => c.save('s1', marks: 17, feedback: 'Good'),
      expect: () => const [GradeState.saving(), GradeState.done(graded)],
    );

    blocTest<GradeCubit, GradeState>(
      'a refusal fails and a second tap while saving is ignored',
      setUp: () =>
          when(
            () => repo.grade(
              any(),
              marks: any(named: 'marks'),
              feedback: any(named: 'feedback'),
            ),
          ).thenAnswer(
            (_) async =>
                res.fail(const Failure.validation(code: 'MARKS_EXCEED_MAX')),
          ),
      build: () => GradeCubit(repo),
      act: (c) => Future.wait([
        c.save('s1', marks: 30, feedback: ''),
        c.save('s1', marks: 30, feedback: ''),
      ]),
      expect: () => [const GradeState.saving(), isA<GradeFailed>()],
      verify: (_) => verify(
        () => repo.grade(
          any(),
          marks: any(named: 'marks'),
          feedback: any(named: 'feedback'),
        ),
      ).called(1),
    );
  });

  group('HomeworkFormCubit', () {
    late MockHomeworkRepository repo;
    late _Files files;
    setUp(() {
      repo = MockHomeworkRepository();
      files = _Files();
    });

    test('problems show only after Set, then follow edits', () async {
      final c = HomeworkFormCubit(repo, files);
      await c.submit();
      expect(c.state.problems, contains(HomeworkFormProblem.title));
      c.edit((s) => s.copyWith(title: 'Worksheet', group: 3));
      expect(c.state.problems, isEmpty);
      verifyNever(() => repo.create(any()));
      await c.close();
    });

    test('sets the homework with its files', () async {
      final created = fixtureBoard().homework.first;
      when(() => repo.create(any())).thenAnswer((_) async => res.ok(created));
      when(() => files.pick(any(), types: any(named: 'types'))).thenAnswer(
        (_) async => const PickedFile(path: '/tmp/a.pdf', name: 'a.pdf'),
      );
      final c = HomeworkFormCubit(repo, files, group: 398)
        ..edit((s) => s.copyWith(title: ' Worksheet ', maxMarks: '20'));
      await c.pick(FileSource.document);
      await c.pick(FileSource.gallery);
      expect(c.state.files.last.name, 'photo-1.jpg');
      c.remove(1);
      await c.submit();
      expect(c.state.created, created);
      final sent =
          verify(() => repo.create(captureAny())).captured.single
              as NewHomework;
      expect(sent.group, 398);
      expect(sent.title, 'Worksheet');
      expect(sent.maxMarks, 20);
      expect(sent.files.single.name, 'a.pdf');
      await c.close();
    });

    test('a failure keeps the form', () async {
      when(() => repo.create(any()))
          .thenAnswer((_) async => res.fail(const Failure.noConnection()));
      when(() => files.pick(any(), types: any(named: 'types')))
          .thenAnswer((_) async => null);
      final c = HomeworkFormCubit(repo, files, group: 1)
        ..edit((s) => s.copyWith(title: 'T'));
      await c.pick(FileSource.camera);
      await c.submit();
      expect(c.state.failure, isA<NoConnection>());
      expect(c.state.sending, isFalse);
      expect(c.state.title, 'T');
      expect(c.state.files, isEmpty);
      await c.close();
    });
  });

  group('QueryThreadCubit', () {
    late MockHomeworkRepository repo;
    setUp(() => repo = MockHomeworkRepository());
    const q = HomeworkQuestion(
      id: 'q1',
      subject: 'Can I hand in late?',
      unread: true,
    );
    const read = HomeworkQuestion(id: 'q1', subject: 'Can I hand in late?');
    const replied = HomeworkQuestion(
      id: 'q1',
      subject: 'Can I hand in late?',
      status: QuestionStatus.answered,
    );

    blocTest<QueryThreadCubit, QueryThreadState>(
      'reads the thread and marks it read',
      setUp: () {
        when(() => repo.fetchQuestion('q1')).thenAnswer((_) async => res.ok(q));
        when(() => repo.markRead('q1')).thenAnswer((_) async => res.ok(read));
      },
      build: () => QueryThreadCubit(repo, 'q1'),
      act: (c) => c.start(),
      expect: () => const [
        QueryThreadState.ready(q),
        QueryThreadState.ready(read),
      ],
    );

    blocTest<QueryThreadCubit, QueryThreadState>(
      'a failed read',
      setUp: () =>
          when(() => repo.fetchQuestion('q1'))
              .thenAnswer((_) async => res.fail(const Failure.notFound())),
      build: () => QueryThreadCubit(repo, 'q1'),
      act: (c) => c.start(),
      expect: () => const [QueryThreadState.failed(Failure.notFound())],
    );

    blocTest<QueryThreadCubit, QueryThreadState>(
      'reply, resolve; a failure keeps the thread; blank replies do nothing',
      setUp: () {
        when(() => repo.reply('q1', 'Yes, Friday.'))
            .thenAnswer((_) async => res.ok(replied));
        when(() => repo.resolve('q1', on: true))
            .thenAnswer((_) async => res.fail(const Failure.noConnection()));
      },
      build: () => QueryThreadCubit(repo, 'q1'),
      seed: () => const QueryThreadState.ready(read),
      act: (c) async {
        await c.reply('   ');
        await c.reply(' Yes, Friday. ');
        await c.resolve(on: true);
      },
      expect: () => const [
        QueryThreadState.ready(read, busy: true),
        QueryThreadState.ready(replied, sent: 1),
        QueryThreadState.ready(replied, busy: true, sent: 1),
        QueryThreadState.ready(
          replied,
          failure: Failure.noConnection(),
          sent: 1,
        ),
      ],
    );
  });

  group('StudentSearchBloc', () {
    late MockStudentsRepository repo;
    setUp(() => repo = MockStudentsRepository());

    blocTest<StudentSearchBloc, StudentSearchState>(
      'lists, then searches the latest query',
      setUp: () =>
          when(() => repo.search(any(), userId: 1))
              .thenAnswer((_) async => res.ok(fixtureHits())),
      build: () => StudentSearchBloc(repo, userId: 1, debounce: Duration.zero),
      act: (b) => b
        ..add(const StudentSearchEvent.started())
        ..add(const StudentSearchEvent.queryChanged('ali')),
      expect: () => [
        const StudentSearchState.loading(),
        StudentSearchState.results('', fixtureHits()),
        const StudentSearchState.loading(),
        StudentSearchState.results('ali', fixtureHits()),
      ],
    );

    blocTest<StudentSearchBloc, StudentSearchState>(
      'a failure',
      setUp: () =>
          when(() => repo.search(any(), userId: 1))
              .thenAnswer((_) async => res.fail(const Failure.noConnection())),
      build: () => StudentSearchBloc(repo, userId: 1, debounce: Duration.zero),
      act: (b) => b.add(const StudentSearchEvent.queryChanged('x')),
      expect: () => const [
        StudentSearchState.loading(),
        StudentSearchState.failed('x', Failure.noConnection()),
      ],
    );

    test('typing waits for the pause', () async {
      when(() => repo.search(any(), userId: 1))
          .thenAnswer((_) async => res.ok(const []));
      final b =
          StudentSearchBloc(
              repo,
              userId: 1,
              debounce: const Duration(milliseconds: 1),
            )
            ..add(const StudentSearchEvent.queryChanged('a'))
            ..add(const StudentSearchEvent.queryChanged('al'));
      await b.stream.firstWhere((s) => s is StudentSearchResults);
      verify(() => repo.search('al', userId: 1)).called(1);
      verifyNever(() => repo.search('a', userId: 1));
      await b.close();
    });
  });

  test('the board fixture is the homework shape', () {
    expect(fixtureBoard().homework.first, isA<TeacherHomework>());
  });
}
