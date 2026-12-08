import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/question_thread_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../homework_fixtures.dart';

class _Repo extends Mock implements HomeworkRepository;

void main() {
  late _Repo repo;
  final mine = questionFixture('question_mine');
  final peer = questionFixture('question_peer');
  const offline = Failure.noConnection();

  setUp(() => repo = _Repo());
  QuestionThreadBloc build() => QuestionThreadBloc(repo, 'q');

  blocTest<QuestionThreadBloc, QuestionThreadState>(
    'loads; an unread one is marked read',
    setUp: () {
      when(() => repo.question('q'))
          .thenAnswer((_) async => res.ok(mine.copyWith(unread: true)));
      when(() => repo.markRead('q')).thenAnswer((_) async => res.ok(mine));
    },
    build: build,
    act: (b) => b.add(const QuestionThreadEvent.started()),
    expect: () => [
      QuestionThreadState.ready(question: mine.copyWith(unread: true)),
      QuestionThreadState.ready(question: mine),
    ],
  );

  blocTest<QuestionThreadBloc, QuestionThreadState>(
    'a failed first load, then a refresh',
    setUp: () =>
        when(() => repo.question('q'))
            .thenAnswer((_) async => res.fail(offline)),
    build: build,
    act: (b) async {
      b.add(const QuestionThreadEvent.started());
      await Future<void>.delayed(Duration.zero);
      when(() => repo.question('q')).thenAnswer((_) async => res.ok(peer));
      b.add(const QuestionThreadEvent.refreshed());
    },
    expect: () => [
      const QuestionThreadState.failure(offline),
      const QuestionThreadState.loading(),
      QuestionThreadState.ready(question: peer),
    ],
  );

  blocTest<QuestionThreadBloc, QuestionThreadState>(
    'replying and resolving bring the server copy and a notice',
    setUp: () {
      when(() => repo.reply('q', 'Thanks'))
          .thenAnswer((_) async => res.ok(questionFixture('question_replied')));
      when(
        () => repo.resolve('q', on: true),
      ).thenAnswer((_) async => res.ok(questionFixture('question_resolved')));
    },
    seed: () => QuestionThreadState.ready(question: mine),
    build: build,
    act: (b) async {
      b.add(const QuestionThreadEvent.replied(' Thanks '));
      await Future<void>.delayed(Duration.zero);
      b.add(const QuestionThreadEvent.resolveToggled(on: true));
    },
    expect: () => [
      QuestionThreadState.ready(question: mine, busy: true),
      QuestionThreadState.ready(
        question: questionFixture('question_replied'),
        notice: QuestionNotice.replied,
        seq: 1,
      ),
      QuestionThreadState.ready(
        question: questionFixture('question_replied'),
        busy: true,
        notice: QuestionNotice.replied,
        seq: 1,
      ),
      QuestionThreadState.ready(
        question: questionFixture('question_resolved'),
        notice: QuestionNotice.resolved,
        seq: 2,
      ),
    ],
  );

  blocTest<QuestionThreadBloc, QuestionThreadState>(
    'follow is optimistic and rolls back when refused',
    setUp: () =>
        when(() => repo.follow('q', on: true))
            .thenAnswer((_) async => res.fail(offline)),
    seed: () => QuestionThreadState.ready(question: peer),
    build: build,
    act: (b) => b.add(const QuestionThreadEvent.followToggled()),
    expect: () => [
      QuestionThreadState.ready(question: toggledFollow(peer), busy: true),
      QuestionThreadState.ready(question: peer, failure: offline, seq: 1),
    ],
  );

  blocTest<QuestionThreadBloc, QuestionThreadState>(
    'follow confirmed takes the server copy; the asker cannot follow',
    setUp: () => when(() => repo.follow('q', on: true))
        .thenAnswer((_) async => res.ok(questionFixture('question_followed'))),
    seed: () => QuestionThreadState.ready(question: peer),
    build: build,
    act: (b) async {
      b.add(const QuestionThreadEvent.followToggled());
      await Future<void>.delayed(Duration.zero);
    },
    expect: () => [
      QuestionThreadState.ready(question: toggledFollow(peer), busy: true),
      QuestionThreadState.ready(question: questionFixture('question_followed')),
    ],
  );

  blocTest<QuestionThreadBloc, QuestionThreadState>(
    'writes before the thread loaded, or following your own, do nothing',
    build: build,
    act: (b) => b
      ..add(const QuestionThreadEvent.replied('x'))
      ..add(const QuestionThreadEvent.followToggled()),
    expect: () => <QuestionThreadState>[],
  );
}
