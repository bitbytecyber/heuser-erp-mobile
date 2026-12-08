import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/guided_study_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../homework_fixtures.dart';
import '../../student_fixtures.dart';

class _Repo extends Mock implements HomeworkRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  late _Student student;
  final full = guidedFixture('guided_study');
  final empty = guidedFixture('guided_study_empty');
  const offline = Failure.noConnection();
  setUp(() {
    repo = _Repo();
    student = _Student();
  });
  GuidedStudyBloc build() => GuidedStudyBloc(repo, student, userId: 1);

  blocTest<GuidedStudyBloc, GuidedStudyState>(
    'cache, then fresh; a failed refresh keeps it',
    setUp: () {
      when(() => repo.cachedGuidedStudy(userId: 1))
          .thenAnswer((_) async => empty);
      when(() => repo.fetchGuidedStudy(userId: 1))
          .thenAnswer((_) async => res.ok(full));
    },
    build: build,
    act: (b) async {
      b.add(const GuidedStudyEvent.started());
      await Future<void>.delayed(Duration.zero);
      when(() => repo.fetchGuidedStudy(userId: 1))
          .thenAnswer((_) async => res.fail(offline));
      b.add(const GuidedStudyEvent.refreshed());
    },
    expect: () => [
      GuidedStudyState.ready(study: empty, refreshing: true),
      GuidedStudyState.ready(study: full),
      GuidedStudyState.ready(study: full, refreshing: true),
      GuidedStudyState.ready(study: full, failure: offline),
    ],
  );

  blocTest<GuidedStudyBloc, GuidedStudyState>(
    'no cache: failure, then retry; a Restriction shows as such',
    setUp: () {
      when(() => repo.cachedGuidedStudy(userId: 1))
          .thenAnswer((_) async => null);
      when(() => repo.fetchGuidedStudy(userId: 1))
          .thenAnswer((_) async => res.fail(offline));
    },
    build: build,
    act: (b) async {
      b.add(const GuidedStudyEvent.started());
      await Future<void>.delayed(Duration.zero);
      when(() => repo.fetchGuidedStudy(userId: 1))
          .thenAnswer((_) async => res.fail(const Failure.forbidden()));
      when(() => student.fetchHome(userId: 1))
          .thenAnswer((_) async => res.ok(homeFixture('home_restricted')));
      b.add(const GuidedStudyEvent.refreshed());
    },
    expect: () => [
      const GuidedStudyState.failure(offline),
      const GuidedStudyState.loading(),
      GuidedStudyState.restricted(homeFixture('home_restricted').restriction!),
    ],
  );
}
