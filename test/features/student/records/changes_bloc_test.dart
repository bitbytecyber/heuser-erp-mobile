import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/change_form_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/changes_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:mocktail/mocktail.dart';

import '../records_fixtures.dart';

class _Repo extends Mock implements SubjectChangeRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  late _Student student;
  const offline = Failure.noConnection();
  final page = changesFixture();
  final after = changesFixture('changes_after');
  final withdrawn = changeFixture('change_withdrawn');
  setUpAll(() => registerFallbackValue(const ChangeDraft()));
  setUp(() {
    repo = _Repo();
    student = _Student();
  });
  ChangesBloc build() => ChangesBloc(repo, student, userId: 1);

  blocTest<ChangesBloc, ChangesState>(
    'cache, then fresh',
    setUp: () {
      when(() => repo.cached(userId: 1)).thenAnswer((_) async => page);
      when(() => repo.fetch(userId: 1)).thenAnswer((_) async => res.ok(after));
    },
    build: build,
    act: (b) => b.add(const ChangesEvent.started()),
    expect: () => [
      ChangesState.ready(changes: page, refreshing: true),
      ChangesState.ready(changes: after),
    ],
  );

  blocTest<ChangesBloc, ChangesState>(
    'withdraw: the row at once, the window open again, then re-read',
    setUp: () {
      when(() => repo.withdraw(31)).thenAnswer((_) async => res.ok(withdrawn));
      when(() => repo.fetch(userId: 1)).thenAnswer((_) async => res.ok(after));
    },
    build: build,
    seed: () => ChangesState.ready(changes: page),
    act: (b) => b.add(const ChangesEvent.withdrawRequested(31)),
    expect: () => [
      ChangesState.ready(changes: page, busyId: 31),
      isA<ChangesReady>()
          .having((s) => s.changes.requests.first.stage, 'stage', 'withdrawn')
          .having((s) => s.changes.options.openRequest, 'open', isNull)
          .having((s) => s.notice, 'notice', const ChangesNotice.withdrawn()),
      isA<ChangesReady>().having((s) => s.refreshing, 'refreshing', true),
      isA<ChangesReady>().having((s) => s.changes, 'changes', after),
    ],
  );

  blocTest<ChangesBloc, ChangesState>(
    'appeal refused: a notice, then a re-read',
    setUp: () {
      when(() => repo.appeal(31, 'Please')).thenAnswer(
        (_) async => res.fail(
          const Failure.validation(
            code: 'not_refused',
            message: 'Only a refusal can be appealed.',
          ),
        ),
      );
      when(() => repo.fetch(userId: 1)).thenAnswer((_) async => res.ok(page));
    },
    build: build,
    seed: () => ChangesState.ready(changes: page),
    act: (b) => b.add(const ChangesEvent.appealRequested(31, 'Please')),
    skip: 1,
    expect: () => [
      isA<ChangesReady>().having(
        (s) => s.notice,
        'notice',
        isA<ChangesNoticeFailed>(),
      ),
      isA<ChangesReady>().having((s) => s.refreshing, 'refreshing', true),
      isA<ChangesReady>().having((s) => s.refreshing, 'refreshing', false),
    ],
  );

  blocTest<ChangesBloc, ChangesState>(
    'appeal sent: a notice',
    setUp: () {
      final refused = changesFixture('changes_refused');
      when(() => repo.appeal(refused.requests.first.id, 'Reconsider'))
          .thenAnswer((_) async => res.ok(refused.requests.first));
      when(() => repo.fetch(userId: 1))
          .thenAnswer((_) async => res.ok(refused));
    },
    build: build,
    seed: () => ChangesState.ready(changes: changesFixture('changes_refused')),
    act: (b) => b.add(
      ChangesEvent.appealRequested(
        changesFixture('changes_refused').requests.first.id,
        'Reconsider',
      ),
    ),
    skip: 1,
    expect: () => [
      isA<ChangesReady>().having(
        (s) => s.notice,
        'notice',
        const ChangesNotice.appealed(),
      ),
      isA<ChangesReady>(),
      isA<ChangesReady>(),
    ],
  );

  blocTest<ChangesBloc, ChangesState>(
    'restricted, then failure without a Restriction',
    setUp: () {
      when(() => repo.cached(userId: 1)).thenAnswer((_) async => null);
      when(() => repo.fetch(userId: 1))
          .thenAnswer((_) async => res.fail(const Failure.forbidden()));
      when(() => student.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok(
          StudentHome.fromJson(
            recordsJson('home_suspended')! as Map<String, dynamic>,
          ),
        ),
      );
    },
    build: build,
    act: (b) async {
      b.add(const ChangesEvent.started());
      await b.stream.firstWhere((s) => s is ChangesRestricted);
      when(() => repo.fetch(userId: 1))
          .thenAnswer((_) async => res.fail(offline));
      b.add(const ChangesEvent.refreshed());
    },
    expect: () => [
      isA<ChangesRestricted>(),
      const ChangesState.loading(),
      const ChangesState.failure(offline),
    ],
  );

  group('ChangeFormCubit', () {
    blocTest<ChangeFormCubit, ChangeFormState>(
      'incomplete: says so, sends nothing',
      build: () => ChangeFormCubit(repo),
      act: (c) => c.submit(),
      expect: () => [const ChangeFormState(incomplete: true)],
      verify: (_) => verifyNever(() => repo.submit(any())),
    );

    blocTest<ChangeFormCubit, ChangeFormState>(
      'a teacher change: subject, section, reason, sent',
      setUp: () =>
          when(() => repo.submit(any()))
              .thenAnswer((_) async => res.ok(changeFixture('change_created'))),
      build: () => ChangeFormCubit(repo),
      act: (c) async {
        c
          ..categoryChanged(ChangeCategory.teacher)
          ..teacherSubjectChanged(4)
          ..sectionChanged(17)
          ..teacherSubjectChanged(4)
          ..sectionChanged(17)
          ..reasonChanged('Thursdays');
        await c.submit();
      },
      skip: 6,
      expect: () => [
        isA<ChangeFormState>().having((s) => s.sending, 'sending', true),
        isA<ChangeFormState>().having((s) => s.sent?.id, 'sent', 32),
      ],
      verify: (_) => verify(
        () => repo.submit(
          const ChangeDraft(
            category: ChangeCategory.teacher,
            teacherSubject: 4,
            toGroup: 17,
            reason: 'Thursdays',
          ),
        ),
      ).called(1),
    );

    blocTest<ChangeFormCubit, ChangeFormState>(
      'add then second choice equal to it is cleared; a refusal keeps the form',
      setUp: () => when(() => repo.submit(any())).thenAnswer(
        (_) async => res.fail(
          const Failure.validation(
            code: 'already_open',
            message: 'There is already a request in progress.',
          ),
        ),
      ),
      build: () => ChangeFormCubit(repo),
      act: (c) async {
        c
          ..categoryChanged(ChangeCategory.transition)
          ..dropChanged(13)
          ..secondChanged(15)
          ..addChanged(15);
        expect(c.state.draft.addCourse2, isNull);
        await c.submit();
      },
      skip: 4,
      expect: () => [
        isA<ChangeFormState>().having((s) => s.sending, 'sending', true),
        isA<ChangeFormState>()
            .having((s) => s.sending, 'sending', false)
            .having((s) => s.failure, 'failure', isA<Validation>())
            .having((s) => s.sent, 'sent', isNull),
      ],
    );
  });
}
