import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/ask_question_cubit.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:mocktail/mocktail.dart';

import '../../homework_fixtures.dart';

class _Repo extends Mock implements HomeworkRepository;

void main() {
  late _Repo repo;
  final created = questionFixture('question_created');
  setUp(() => repo = _Repo());
  setUpAll(() => registerFallbackValue(QuestionCategory.other));

  blocTest<AskQuestionCubit, AskQuestionState>(
    'checks the form first; typing clears that field',
    build: () => AskQuestionCubit(repo, 'hw'),
    act: (c) async {
      await c.submit();
      c.subjectChanged('Stuck on question 5');
    },
    expect: () => [
      const AskQuestionState(
        problems: {
          'subject': AskProblem.subjectRequired,
          'message': AskProblem.messageRequired,
        },
      ),
      const AskQuestionState(
        subject: 'Stuck on question 5',
        problems: {'message': AskProblem.messageRequired},
      ),
    ],
  );

  blocTest<AskQuestionCubit, AskQuestionState>(
    'sends category, trimmed text and visibility; closes with the question',
    setUp: () => when(
      () => repo.ask(
        homework: 'hw',
        category: QuestionCategory.tooDifficult,
        subject: 'Stuck on question 5',
        message: 'The merge step in question 5.',
        private: true,
      ),
    ).thenAnswer((_) async => res.ok(created)),
    build: () => AskQuestionCubit(repo, 'hw'),
    act: (c) async {
      c
        ..categoryChanged(QuestionCategory.tooDifficult)
        ..subjectChanged(' Stuck on question 5 ')
        ..messageChanged('The merge step in question 5.')
        ..privateChanged(private: true);
      await c.submit();
    },
    skip: 4,
    expect: () => [
      const AskQuestionState(
        category: QuestionCategory.tooDifficult,
        subject: ' Stuck on question 5 ',
        message: 'The merge step in question 5.',
        private: true,
        sending: true,
      ),
      AskQuestionState(
        category: QuestionCategory.tooDifficult,
        subject: ' Stuck on question 5 ',
        message: 'The merge step in question 5.',
        private: true,
        sent: created,
      ),
    ],
  );

  blocTest<AskQuestionCubit, AskQuestionState>(
    'a refusal is kept for the page',
    setUp: () => when(
      () => repo.ask(
        homework: any(named: 'homework'),
        category: any(named: 'category'),
        subject: any(named: 'subject'),
        message: any(named: 'message'),
        private: any(named: 'private'),
      ),
    ).thenAnswer((_) async => res.fail(const Failure.noConnection())),
    build: () => AskQuestionCubit(repo, 'hw'),
    seed: () => const AskQuestionState(
      subject: 'Stuck on question 5',
      message: 'The merge step in question 5.',
    ),
    act: (c) => c.submit(),
    skip: 1,
    expect: () => [
      const AskQuestionState(
        subject: 'Stuck on question 5',
        message: 'The merge step in question 5.',
        failure: Failure.noConnection(),
      ),
    ],
  );
}
