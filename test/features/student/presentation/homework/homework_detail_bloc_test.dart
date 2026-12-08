import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_detail_bloc.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:mocktail/mocktail.dart';

import '../../homework_fixtures.dart';
import '../../student_fixtures.dart';

class _Repo extends Mock implements HomeworkRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  late _Student student;
  final item = homeworkFixture('homework_pending_files');
  final sent = homeworkFixture('homework_submitted');
  final qs = questionsFixture('questions');
  const offline = Failure.noConnection();

  setUp(() {
    repo = _Repo();
    student = _Student();
  });
  HomeworkDetailBloc build() =>
      HomeworkDetailBloc(repo, student, 'hw', userId: 1);
  void cache(HomeworkItem? i) =>
      when(() => repo.cachedDetail('hw', userId: 1)).thenAnswer((_) async => i);
  void network(res.Result<HomeworkItem> r) =>
      when(() => repo.fetchDetail('hw', userId: 1)).thenAnswer((_) async => r);
  void questions(res.Result<QuestionPage> r) =>
      when(() => repo.questions('hw')).thenAnswer((_) async => r);

  blocTest<HomeworkDetailBloc, HomeworkDetailState>(
    'cache first, then the piece and its questions',
    setUp: () {
      cache(item);
      network(res.ok(item));
      questions(res.ok(qs));
    },
    build: build,
    act: (b) => b.add(const HomeworkDetailEvent.started()),
    expect: () => [
      HomeworkDetailState.ready(item: item, refreshing: true),
      HomeworkDetailState.ready(item: item, questions: qs.results),
    ],
  );

  blocTest<HomeworkDetailBloc, HomeworkDetailState>(
    'questions failing do not fail the page; they retry on their own',
    setUp: () {
      cache(null);
      network(res.ok(item));
      questions(res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const HomeworkDetailEvent.started());
      await Future<void>.delayed(Duration.zero);
      questions(res.ok(qs));
      b.add(const HomeworkDetailEvent.questionsRefreshed());
    },
    expect: () => [
      HomeworkDetailState.ready(item: item, questionsFailure: offline),
      HomeworkDetailState.ready(item: item, questions: qs.results),
    ],
  );

  blocTest<HomeworkDetailBloc, HomeworkDetailState>(
    'not theirs (404): failure; a 403 with a Restriction: restricted',
    setUp: () {
      cache(null);
      network(res.fail(const Failure.notFound()));
      questions(res.ok(qs));
    },
    build: build,
    act: (b) async {
      b.add(const HomeworkDetailEvent.started());
      await Future<void>.delayed(Duration.zero);
      network(res.fail(const Failure.forbidden()));
      when(() => student.fetchHome(userId: 1))
          .thenAnswer((_) async => res.ok(homeFixture('home_restricted')));
      b.add(const HomeworkDetailEvent.refreshed());
    },
    expect: () => [
      const HomeworkDetailState.failure(Failure.notFound()),
      const HomeworkDetailState.loading(),
      HomeworkDetailState.restricted(
        homeFixture('home_restricted').restriction!,
      ),
    ],
  );

  blocTest<HomeworkDetailBloc, HomeworkDetailState>(
    'a failed refresh keeps the copy; a hand-in replaces the piece',
    setUp: () {
      network(res.fail(offline));
      questions(res.ok(qs));
    },
    seed: () => HomeworkDetailState.ready(item: item, questions: qs.results),
    build: build,
    act: (b) async {
      b.add(const HomeworkDetailEvent.refreshed());
      await Future<void>.delayed(Duration.zero);
      b.add(HomeworkDetailEvent.handedIn(sent));
    },
    expect: () => [
      HomeworkDetailState.ready(
        item: item,
        refreshing: true,
        questions: qs.results,
      ),
      HomeworkDetailState.ready(
        item: item,
        failure: offline,
        questions: qs.results,
      ),
      HomeworkDetailState.ready(
        item: sent,
        failure: offline,
        questions: qs.results,
      ),
    ],
  );
}
