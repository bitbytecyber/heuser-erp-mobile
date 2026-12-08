import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

void main() {
  late _Repo repo;
  final cached = feesFixture('fees_empty');
  final fresh = feesFixture('fees');
  const offline = Failure.noConnection();
  var now = DateTime(2026, 11, 29, 9);

  setUp(() {
    repo = _Repo();
    now = DateTime(2026, 11, 29, 9);
  });

  void cache(StudentFees? f) =>
      when(() => repo.cachedFees(userId: 1)).thenAnswer((_) async => f);
  void network(res.Result<StudentFees> r) =>
      when(() => repo.fetchFees(userId: 1)).thenAnswer((_) async => r);
  FeesBloc build() => FeesBloc(repo, userId: 1, clock: () => now);

  group('FeesBloc', () {
    blocTest<FeesBloc, FeesState>(
      'cache, then fresh',
      setUp: () {
        cache(cached);
        network(res.ok(fresh));
      },
      build: build,
      act: (b) => b.add(const FeesEvent.started()),
      expect: () => [
        FeesState.ready(fees: cached, refreshing: true),
        FeesState.ready(fees: fresh),
      ],
    );

    blocTest<FeesBloc, FeesState>(
      'no cache and a failure: failure',
      setUp: () {
        cache(null);
        network(res.fail(offline));
      },
      build: build,
      act: (b) => b.add(const FeesEvent.started()),
      expect: () => [const FeesState.failure(offline)],
    );

    blocTest<FeesBloc, FeesState>(
      'a failed refresh keeps the cache with the failure',
      setUp: () {
        cache(cached);
        network(res.fail(offline));
      },
      build: build,
      act: (b) => b.add(const FeesEvent.started()),
      expect: () => [
        FeesState.ready(fees: cached, refreshing: true),
        FeesState.ready(fees: cached, failure: offline),
      ],
    );

    blocTest<FeesBloc, FeesState>(
      'retry after a failure: loading, then content',
      setUp: () => network(res.ok(fresh)),
      build: build,
      seed: () => const FeesState.failure(offline),
      act: (b) => b.add(const FeesEvent.refreshed(force: true)),
      expect: () => [const FeesState.loading(), FeesState.ready(fees: fresh)],
    );

    blocTest<FeesBloc, FeesState>(
      'a non-forced refresh right after a load is skipped',
      setUp: () {
        cache(null);
        network(res.ok(fresh));
      },
      build: build,
      act: (b) async {
        b.add(const FeesEvent.started());
        await b.stream.firstWhere((s) => s is FeesReady);
        b.add(const FeesEvent.refreshed());
      },
      expect: () => [FeesState.ready(fees: fresh)],
      verify: (_) => verify(() => repo.fetchFees(userId: 1)).called(1),
    );
  });

  group('IdCardBloc', () {
    final card = idCardFixture();
    void idCache(IdCardBundle? b) =>
        when(() => repo.cachedIdCard(userId: 1)).thenAnswer((_) async => b);
    void idNetwork(res.Result<IdCardBundle> r) =>
        when(() => repo.fetchIdCard(userId: 1)).thenAnswer((_) async => r);

    blocTest<IdCardBloc, IdCardState>(
      'offline at the gate: the cached card stays, with the failure',
      setUp: () {
        idCache(card);
        idNetwork(res.fail(offline));
      },
      build: () => IdCardBloc(repo, userId: 1),
      act: (b) => b.add(const IdCardEvent.started()),
      expect: () => [
        IdCardState.ready(card: card),
        IdCardState.ready(card: card, failure: offline),
      ],
    );

    blocTest<IdCardBloc, IdCardState>(
      'no cache: loading, then the card; a failure without cache fails',
      setUp: () {
        idCache(null);
        idNetwork(res.ok(card));
      },
      build: () => IdCardBloc(repo, userId: 1),
      act: (b) async {
        b.add(const IdCardEvent.started());
        await b.stream.firstWhere((s) => s is IdCardReady);
        idNetwork(res.ok(idCardFixture(withBarcode: false)));
        b.add(const IdCardEvent.refreshed());
      },
      expect: () => [
        IdCardState.ready(card: card),
        IdCardState.ready(card: idCardFixture(withBarcode: false)),
      ],
    );

    blocTest<IdCardBloc, IdCardState>(
      'first load fails with nothing cached',
      setUp: () {
        idCache(null);
        idNetwork(res.fail(offline));
      },
      build: () => IdCardBloc(repo, userId: 1),
      act: (b) => b.add(const IdCardEvent.started()),
      expect: () => [const IdCardState.failure(offline)],
    );
  });
}
