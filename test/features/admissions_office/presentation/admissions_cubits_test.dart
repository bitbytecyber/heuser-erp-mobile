import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/application_actions_cubit.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/applications_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../admissions_fixtures.dart';

void main() {
  final page = ApplicationRowsPage.fromJson(admissionsMap('list'));
  final q = ApplicationRowsPage.fromJson(admissionsMap('list_q'));
  final app = StaffApplication.fromJson(admissionsMap('detail_110'));
  late MockAdmissionsRepository repo;
  setUp(() => repo = MockAdmissionsRepository());

  group('ApplicationsCubit', () {
    test('reads, searches, filters; a newer read wins', () async {
      when(() => repo.fetchApplications()).thenAnswer((_) async => ok(page));
      when(() => repo.fetchApplications(query: 'S4B'))
          .thenAnswer((_) async => ok(q));
      when(() => repo.fetchApplications(query: 'S4B', status: 'under_review'))
          .thenAnswer(
            (_) async => ok(q.copyWith(count: 1, results: [q.results.last])),
          );
      final c = ApplicationsCubit(repo);
      await c.start();
      expect((c.state.read as ReadReady<ApplicationRowsPage>).value.count, 46);
      await c.search(' S4B ');
      expect((c.state.read as ReadReady<ApplicationRowsPage>).value.count, 2);
      await c.search('S4B'); // the same search reads nothing
      await c.filter('under_review');
      expect(
        (c.state.read as ReadReady<ApplicationRowsPage>)
            .value
            .results
            .single
            .reference,
        'S4B-TEST-2',
      );
      await c.filter('under_review');
      verify(() => repo.fetchApplications(query: 'S4B')).called(1);
      verify(() => repo.fetchApplications(query: 'S4B', status: 'under_review'))
          .called(1);
    });

    test(
      'a failed first read fails; a failed refresh keeps the list',
      () async {
        when(() => repo.fetchApplications())
            .thenAnswer((_) async => fail(const Failure.noConnection()));
        final c = ApplicationsCubit(repo);
        await c.start();
        expect(c.state.read, isA<ReadFailed<ApplicationRowsPage>>());
        when(() => repo.fetchApplications()).thenAnswer((_) async => ok(page));
        await c.refresh();
        when(() => repo.fetchApplications())
            .thenAnswer((_) async => fail(const Failure.timeout()));
        await c.refresh();
        expect(
          (c.state.read as ReadReady<ApplicationRowsPage>).failure,
          const Failure.timeout(),
        );
      },
    );

    test('more appends the next page; a failure is kept apart', () async {
      when(() => repo.fetchApplications()).thenAnswer((_) async => ok(page));
      when(() => repo.fetchApplications(offset: 25))
          .thenAnswer((_) async => fail(const Failure.server(status: 502)));
      final c = ApplicationsCubit(repo);
      await c.start();
      await c.loadMore();
      expect(c.state.moreFailure, const Failure.server(status: 502));
      when(() => repo.fetchApplications(offset: 25)).thenAnswer(
        (_) async => ok(
          page.copyWith(next: null, results: page.results.take(21).toList()),
        ),
      );
      await c.loadMore();
      final v = (c.state.read as ReadReady<ApplicationRowsPage>).value;
      expect(v.results, hasLength(46));
      expect(v.next, isNull);
      await c.loadMore();
      verify(() => repo.fetchApplications(offset: 25)).called(2);
    });
  });

  group('ApplicationActionsCubit', () {
    test('an interview mark returns nothing; a refusal is a failure', () async {
      when(() => repo.setInterviewState(13, 'no_show'))
          .thenAnswer((_) async => ok(null));
      when(() => repo.setInterviewState(13, 'held')).thenAnswer(
        (_) async => fail(
          const Failure.validation(
            code: 'locked',
            message: 'This interview is completed.',
          ),
        ),
      );
      final c = ApplicationActionsCubit(repo);
      expect(await c.moveInterview(13, InterviewMove.noShow), isTrue);
      expect(c.state.done, 1);
      expect(c.state.result, isNull);
      expect(await c.moveInterview(13, InterviewMove.held), isFalse);
      expect(c.state.failure, isA<Validation>());
      expect(c.state.busy, isFalse);
    });

    test(
      'a rejection decision returns the application; a failure keeps it',
      () async {
        when(() => repo.decideRejection(110, confirm: false, note: 'ok'))
            .thenAnswer((_) async => ok(app));
        when(() => repo.decideRejection(110, confirm: true, note: ''))
            .thenAnswer((_) async => fail(const Failure.forbidden()));
        final c = ApplicationActionsCubit(repo);
        expect(
          await c.decideRejection(110, confirm: false, note: 'ok'),
          isTrue,
        );
        expect(c.state.result, app);
        expect(await c.decideRejection(110, confirm: true, note: ''), isFalse);
        expect(c.state.failure, const Failure.forbidden());
      },
    );
  });
}
