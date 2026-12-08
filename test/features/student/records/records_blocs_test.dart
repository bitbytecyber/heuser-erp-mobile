import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/overview_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:mocktail/mocktail.dart';

import '../records_fixtures.dart';

class _Overview extends Mock implements OverviewRepository;

class _Appeals extends Mock implements AppealsRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  const offline = Failure.noConnection();
  final bundle = bundleFixture();
  final suspended = bundleFixture('overview_suspended');

  group('OverviewBloc', () {
    late _Overview repo;
    setUp(() => repo = _Overview());
    OverviewBloc build() => OverviewBloc(repo, userId: 1);

    blocTest<OverviewBloc, OverviewState>(
      'cache, then fresh (a suspension stays readable)',
      setUp: () {
        when(() => repo.cached(userId: 1)).thenAnswer((_) async => bundle);
        when(() => repo.fetch(userId: 1))
            .thenAnswer((_) async => res.ok(suspended));
      },
      build: build,
      act: (b) => b.add(const OverviewEvent.started()),
      expect: () => [
        OverviewState.ready(bundle: bundle, refreshing: true),
        OverviewState.ready(bundle: suspended),
      ],
    );

    blocTest<OverviewBloc, OverviewState>(
      'nothing cached and offline: failure; retry loads',
      setUp: () {
        when(() => repo.cached(userId: 1)).thenAnswer((_) async => null);
        when(() => repo.fetch(userId: 1))
            .thenAnswer((_) async => res.fail(offline));
      },
      build: build,
      act: (b) async {
        b.add(const OverviewEvent.started());
        await b.stream.firstWhere((s) => s is OverviewFailed);
        when(() => repo.fetch(userId: 1))
            .thenAnswer((_) async => res.ok(bundle));
        b.add(const OverviewEvent.refreshed());
      },
      expect: () => [
        const OverviewState.failure(offline),
        const OverviewState.loading(),
        OverviewState.ready(bundle: bundle),
      ],
    );

    blocTest<OverviewBloc, OverviewState>(
      'a failed refresh keeps the content with the failure',
      setUp: () =>
          when(() => repo.fetch(userId: 1))
              .thenAnswer((_) async => res.fail(offline)),
      build: build,
      seed: () => OverviewState.ready(bundle: bundle),
      act: (b) => b.add(const OverviewEvent.refreshed()),
      expect: () => [
        OverviewState.ready(bundle: bundle, refreshing: true),
        OverviewState.ready(bundle: bundle, failure: offline),
      ],
    );
  });

  group('AppealsBloc', () {
    late _Appeals repo;
    late _Student student;
    final page = appealsFixture();
    final filed = appealFixture();
    final flag = page.appealable.single;
    setUp(() {
      repo = _Appeals();
      student = _Student();
    });
    AppealsBloc build() => AppealsBloc(repo, student, userId: 1);

    blocTest<AppealsBloc, AppealsState>(
      'no cache: content',
      setUp: () {
        when(() => repo.cached(userId: 1)).thenAnswer((_) async => null);
        when(() => repo.fetch(userId: 1)).thenAnswer((_) async => res.ok(page));
      },
      build: build,
      act: (b) => b.add(const AppealsEvent.started()),
      expect: () => [AppealsState.ready(appeals: page)],
    );

    blocTest<AppealsBloc, AppealsState>(
      'filing moves it to "yours" at once, then re-reads',
      setUp: () {
        when(() => repo.file(kind: 'flag', id: 827, grounds: 'At the final.'))
            .thenAnswer((_) async => res.ok(filed));
        when(() => repo.fetch(userId: 1)).thenAnswer((_) async => res.ok(page));
      },
      build: build,
      seed: () => AppealsState.ready(appeals: page),
      act: (b) => b.add(AppealsEvent.fileRequested(flag, 'At the final.')),
      expect: () => [
        AppealsState.ready(appeals: page, busyKey: 'flag:827'),
        AppealsState.ready(
          appeals: page.copyWith(
            appealable: const [],
            appeals: [filed, ...page.appeals],
          ),
          notice: AppealsNotice.filed(filed),
          noticeSeq: 1,
        ),
        isA<AppealsReady>().having((s) => s.refreshing, 'refreshing', true),
        isA<AppealsReady>().having((s) => s.appeals, 'appeals', page),
      ],
    );

    blocTest<AppealsBloc, AppealsState>(
      'a refusal is a notice; the list stays',
      setUp: () =>
          when(
            () => repo.file(kind: 'flag', id: 827, grounds: 'Again.'),
          ).thenAnswer(
            (_) async => res.fail(
              const Failure.validation(
                code: 'already_appealed',
                message: 'An appeal against this decision is already on file.',
              ),
            ),
          ),
      build: build,
      seed: () => AppealsState.ready(appeals: page),
      act: (b) => b.add(AppealsEvent.fileRequested(flag, 'Again.')),
      skip: 1,
      expect: () => [
        isA<AppealsReady>()
            .having((s) => s.busyKey, 'busy', isNull)
            .having((s) => s.notice, 'notice', isA<AppealsNoticeFailed>()),
      ],
    );

    blocTest<AppealsBloc, AppealsState>(
      'a 403 under another Restriction: restricted',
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
      act: (b) => b.add(const AppealsEvent.started()),
      expect: () => [isA<AppealsRestricted>()],
    );

    blocTest<AppealsBloc, AppealsState>(
      'a plain failure with nothing shown: failure',
      setUp: () {
        when(() => repo.cached(userId: 1)).thenAnswer((_) async => null);
        when(() => repo.fetch(userId: 1))
            .thenAnswer((_) async => res.fail(offline));
      },
      build: build,
      act: (b) => b.add(const AppealsEvent.started()),
      expect: () => [const AppealsState.failure(offline)],
    );
  });
}
