import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../homework_fixtures.dart';
import '../../student_fixtures.dart';

class _Repo extends Mock implements HomeworkRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  late _Student student;
  final list = homeworkListFixture();
  final older = list.copyWith(items: list.items.take(3).toList());
  const offline = Failure.noConnection();

  late StreamController<HomeworkItem> handed;
  setUp(() {
    repo = _Repo();
    student = _Student();
    handed = StreamController<HomeworkItem>.broadcast();
    when(() => repo.handedIn).thenAnswer((_) => handed.stream);
  });
  tearDown(() => handed.close());
  HomeworkBloc build() => HomeworkBloc(repo, student, userId: 1);
  void cache(HomeworkList? l) =>
      when(() => repo.cachedList(userId: 1)).thenAnswer((_) async => l);
  void network(res.Result<HomeworkList> r) =>
      when(() => repo.fetchList(userId: 1)).thenAnswer((_) async => r);

  blocTest<HomeworkBloc, HomeworkState>(
    'cache first, then fresh',
    setUp: () {
      cache(older);
      network(res.ok(list));
    },
    build: build,
    act: (b) => b.add(const HomeworkEvent.started()),
    expect: () => [
      HomeworkState.ready(list: older, refreshing: true),
      HomeworkState.ready(list: list),
    ],
  );

  blocTest<HomeworkBloc, HomeworkState>(
    'no cache and offline: failure; retry loads',
    setUp: () {
      cache(null);
      network(res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const HomeworkEvent.started());
      await Future<void>.delayed(Duration.zero);
      network(res.ok(list));
      b.add(const HomeworkEvent.refreshed());
    },
    expect: () => [
      const HomeworkState.failure(offline),
      const HomeworkState.loading(),
      HomeworkState.ready(list: list),
    ],
  );

  blocTest<HomeworkBloc, HomeworkState>(
    'a failed refresh keeps the cached list and says so',
    setUp: () {
      cache(list);
      network(res.fail(offline));
    },
    build: build,
    act: (b) => b.add(const HomeworkEvent.started()),
    expect: () => [
      HomeworkState.ready(list: list, refreshing: true),
      HomeworkState.ready(list: list, failure: offline),
    ],
  );

  blocTest<HomeworkBloc, HomeworkState>(
    'a 403 behind which a Restriction stands: restricted',
    setUp: () {
      cache(null);
      network(res.fail(const Failure.forbidden()));
      when(() => student.fetchHome(userId: 1))
          .thenAnswer((_) async => res.ok(homeFixture('home_restricted')));
    },
    build: build,
    act: (b) => b.add(const HomeworkEvent.started()),
    expect: () => [
      HomeworkState.restricted(homeFixture('home_restricted').restriction!),
    ],
  );

  final late = homeworkFixture('homework_submitted');
  final patched = list.copyWith(
    items: [
      for (final i in list.items)
        if (i.id == late.id)
          i.copyWith(status: late.status, submittedAt: late.submittedAt)
        else
          i,
    ],
  );

  blocTest<HomeworkBloc, HomeworkState>(
    'tabs and subjects filter; a hand-in anywhere updates its row',
    seed: () => HomeworkState.ready(list: list),
    build: build,
    act: (b) async {
      b
        ..add(const HomeworkEvent.tabChanged(HomeworkFilter.marked))
        ..add(const HomeworkEvent.subjectChanged(4))
        ..add(const HomeworkEvent.subjectChanged(null));
      await Future<void>.delayed(Duration.zero);
      handed.add(late);
    },
    expect: () => [
      HomeworkState.ready(list: list, tab: HomeworkFilter.marked),
      HomeworkState.ready(list: list, tab: HomeworkFilter.marked, course: 4),
      HomeworkState.ready(list: list, tab: HomeworkFilter.marked),
      HomeworkState.ready(list: patched, tab: HomeworkFilter.marked),
    ],
  );

  blocTest<HomeworkBloc, HomeworkState>(
    'filters before anything loaded are ignored',
    build: build,
    act: (b) => b.add(const HomeworkEvent.tabChanged(HomeworkFilter.marked)),
    expect: () => <HomeworkState>[],
  );
}
